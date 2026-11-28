"""Assign every LUT site and CARRY4 of a netlist to a slice coordinate.

The ILP costs a design in slices under a specific packing: a carry chain owns
whole slices in a vertical run, and whatever LUT sites the chain leaves free
are handed to the rest of the combinational logic before any fresh slice is
opened.  Vivado's packer is free to ignore that and routinely does, so the
packing is written into the netlist as a relatively placed macro.  What the
ILP counted is then what the device holds.
"""


class SliceGrid(object):
    def __init__(self, height=8, P=4):
        self.height = height
        self.P = P                # LUT sites per slice
        self.cols = []            # list of lists of Slice

    class Slice(object):
        __slots__ = ('x', 'y', 'sites', 'carry')

        def __init__(self, x, y, P=4):
            self.x, self.y = x, y
            self.sites = [None] * P
            self.carry = None

        def free_positions(self):
            return [k for k in range(len(self.sites)) if self.sites[k] is None]

    def _column(self, need, want_new=False):
        """First column with `need` free rows at its top, else a new one."""
        if not want_new:
            for ci, col in enumerate(self.cols):
                if len(col) + need <= self.height:
                    return ci
        self.cols.append([])
        return len(self.cols) - 1

    def add_run(self, n_slices):
        ci = self._column(n_slices)
        col = self.cols[ci]
        out = []
        for _ in range(n_slices):
            s = SliceGrid.Slice(ci, len(col), self.P)
            col.append(s)
            out.append(s)
        return out

    def all_slices(self):
        return [s for col in self.cols for s in col]


def pack(nl, height=8, P=4):
    """Place chains first, then fill leftover sites, then open new slices."""
    grid = SliceGrid(height, P)
    chain_of = {}
    for c in nl.carries:
        for (site, _, _, _) in c.stages:
            chain_of[id(site)] = c

    # group carries into their chains, preserving order
    runs, seen = [], set()
    for c in nl.carries:
        if c.group in seen:
            continue
        seen.add(c.group)
        runs.append([d for d in nl.carries if d.group == c.group])

    for run in runs:
        slices = grid.add_run(len(run))
        for cy, sl in zip(run, slices):
            sl.carry = cy
            for k, (site, _, _, _) in enumerate(cy.stages):
                sl.sites[k] = site

    placed = {id(s) for sl in grid.all_slices() for s in sl.sites if s}
    free = [(sl, k) for sl in grid.all_slices() for k in sl.free_positions()]
    rest = [s for s in nl.sites if id(s) not in placed]
    fi = 0
    for site in rest:
        if fi >= len(free):
            sl = grid.add_run(1)[0]
            free += [(sl, k) for k in range(P)]
        sl, k = free[fi]
        sl.sites[k] = site
        fi += 1

    loc = {}
    for sl in grid.all_slices():
        for k, site in enumerate(sl.sites):
            if site is not None:
                loc[id(site)] = (sl.x, sl.y, k)
        if sl.carry is not None:
            loc[id(sl.carry)] = (sl.x, sl.y, None)
    return loc, grid.all_slices()
