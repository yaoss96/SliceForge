"""SliceTile library for Xilinx 7-series SLICEs.

Physical facts encoded here (UG474):

  * A SLICE offers four LUT sites (A/B/C/D), one CARRY4 and four bypass
    inputs AX/BX/CX/DX.
  * A LUT site is a 6-input LUT built from two 5-input halves.  It therefore
    implements EITHER one arbitrary 6-input function on O6, OR two arbitrary
    functions of a common set of at most five inputs (O6 from the upper half
    with I5 tied high, O5 from the lower half).  Two independent 6-input
    functions never share a site.
  * CARRY4 stage k takes its propagate input S[k] from the O6 output of LUT
    site k of the same slice.  A used carry stage therefore *consumes* a LUT
    site; conversely the sites of an unused stage stay free for other logic.
  * CARRY4 DI[k] is selected from O5 of site k or from the bypass input, so a
    carry stage can be fed by a signal computed outside its own site.
  * CO[3] reaches the CI of the slice immediately above, so a chain longer
    than four stages spans vertically adjacent slices at no extra cost.

Everything below is derived from those rules: the number of LUT sites a tile
needs is computed, not assumed, by pairing its output functions.
"""

from itertools import combinations


# ---------------------------------------------------------------- packing --
def _pair_outputs(supports):
    """Minimum number of LUT sites for outputs with the given input supports.

    Two outputs share a site iff the union of their supports has at most five
    signals (the site then ties I5 high and uses both LUT halves).  Otherwise
    an output owns a site.  Sizes here are tiny, so an exhaustive maximum
    matching is fine.
    """
    n = len(supports)
    best = {'size': 0, 'pairs': None}

    def rec(used, pairs):
        if len(pairs) > best['size']:
            best['size'] = len(pairs)
            best['pairs'] = list(pairs)
        for a in range(n):
            if a in used:
                continue
            for b in range(a + 1, n):
                if b in used:
                    continue
                if len(supports[a] | supports[b]) <= 5:
                    pairs.append((a, b))
                    rec(used | {a, b}, pairs)
                    pairs.pop()
            break                       # a is the lowest free index: fix it
        return

    rec(frozenset(), [])
    pairs = best['pairs'] or []
    paired = {i for p in pairs for i in p}
    groups = [list(p) for p in pairs] + [[i] for i in range(n) if i not in paired]
    return len(groups), groups


# ------------------------------------------------------- sub-product tiles --
class RectTile(object):
    """An r x s slice of the partial-product array folded into LUT sites.

    The tile reads r bits of a and s bits of b (r + s <= 6 LUT inputs) and
    emits the r x s sub-product as bit_length((2^r-1)(2^s-1)) heap entries on
    consecutive columns.  The AND array is absorbed into the same LUTs that
    produce the sub-product bits, so no partial-product bit is ever
    materialised on its own.
    """

    def __init__(self, r, s):
        assert r >= 1 and s >= 1 and r + s <= 6
        self.r, self.s = r, s
        self.cells = r * s
        self.nout = ((1 << r) - 1) * ((1 << s) - 1)
        self.nout = self.nout.bit_length()
        self.supports = [self._support(k) for k in range(self.nout)]
        self.sites, self.groups = _pair_outputs(self.supports)
        self.name = 'R%dx%d' % (r, s)

    def _support(self, k):
        """Input bits output k actually depends on (found by cofactor test)."""
        r, s = self.r, self.s
        names = ['a%d' % i for i in range(r)] + ['b%d' % j for j in range(s)]
        n = r + s
        supp = set()
        for v in range(n):
            dep = False
            for m in range(1 << n):
                if m & (1 << v):
                    continue
                if self._bit(m, k) != self._bit(m | (1 << v), k):
                    dep = True
                    break
            if dep:
                supp.add(names[v])
        return frozenset(supp)

    def _bit(self, m, k):
        a = m & ((1 << self.r) - 1)
        b = (m >> self.r) & ((1 << self.s) - 1)
        return (a * b >> k) & 1

    def truth(self, k, pins):
        """Truth table of output k over `pins` (list of input names)."""
        names = (['a%d' % i for i in range(self.r)] +
                 ['b%d' % j for j in range(self.s)])
        idx = {nm: i for i, nm in enumerate(names)}
        tt = 0
        for v in range(1 << len(pins)):
            m = 0
            for p, nm in enumerate(pins):
                if (v >> p) & 1:
                    m |= 1 << idx[nm]
            if self._bit(m, k):
                tt |= 1 << v
        return tt

    def __repr__(self):
        return '%s(cells=%d out=%d sites=%d)' % (
            self.name, self.cells, self.nout, self.sites)


def rect_tiles(max_pins=6):
    out = []
    for r in range(1, max_pins):
        for s in range(1, max_pins):
            if r + s <= max_pins:
                out.append(RectTile(r, s))
    return out


# ------------------------------------------------------ column compressors --
class CompTile(object):
    """Column compressor consuming `noip` raw product pairs and `nigp` heap
    bits of one column.  A raw pair costs two LUT inputs (its AND is folded
    into the compressor), a heap bit costs one."""

    def __init__(self, noip, nigp):
        self.noip, self.nigp = noip, nigp
        self.pins = 2 * noip + nigp
        assert self.pins <= 6
        self.nin = noip + nigp
        self.nout = self.nin.bit_length()
        supports = [frozenset(range(self.pins))] * self.nout
        self.sites, self.groups = _pair_outputs(supports)
        self.delta = self.nin - self.nout
        self.name = 'C%do%dg' % (noip, nigp)

    def truth(self, k, pins_are_oip):
        tt = 0
        for v in range(1 << self.pins):
            tot, p = 0, 0
            for is_oip in pins_are_oip:
                if is_oip:
                    tot += ((v >> p) & 1) & ((v >> (p + 1)) & 1)
                    p += 2
                else:
                    tot += (v >> p) & 1
                    p += 1
            if (tot >> k) & 1:
                tt |= 1 << v
        return tt

    def __repr__(self):
        return '%s(in=%d out=%d sites=%d d=%d)' % (
            self.name, self.nin, self.nout, self.sites, self.delta)


def comp_tiles():
    """Every legal column compressor.

    Domination cannot be decided on cost alone: a compressor that eats more
    raw pairs is not a substitute for one that eats fewer when fewer are
    left in the column, so the whole (noip, nigp) grid stays in the model and
    the ILP picks per column.  Compressors that grow the heap are dropped.
    """
    keep = []
    for noip in range(0, 4):
        for nigp in range(0, 7):
            if 2 * noip + nigp > 6 or noip + nigp < 2:
                continue
            keep.append(CompTile(noip, nigp))
    return keep


# ---------------------------------------------------------- carry-chain tile --
#
# A ternary carry chain absorbs up to three heap bits per column.  Column i
# holds x_i, y_i, z_i; the chain adds h + 2m with h_i = x_i ^ y_i ^ z_i and
# m_i = maj(x_i, y_i, z_i):
#
#     site i :  O6 = h_i ^ m_{i-1}   (<= 4 inputs)   -> CARRY4.S[i]
#               O5 = m_i             (<= 3 inputs)   -> routed to site i+1
#     CARRY4 :  DI[i] = m_{i-1}      (bypass input)
#
# Both LUT halves see the same four signals, so one site per column suffices.
# A chain over L columns needs L+1 sites: the extra site closes the chain with
# S = m_{L-1}, producing one more sum bit and the final carry-out.
#
CHAIN_MAX_PER_COL = 3
# A chain site keeps the outgoing majority on O5 and the stage's propagate bit
# on O6.  The two functions share the site's inputs, so R1 caps their common
# support at five: one input is the incoming majority that arrives on the
# bypass, leaving four for this column's addends.  A raw product pair costs
# two of them, a heap bit one.
CHAIN_MAX_PINS = 4


# Two legal chain tiles follow from the rules, and they trade area for delay.
#
#  DENSE: DI[i] takes m_{i-1} from the bypass input, so site i only reads its
#         own column and four pins are available there.  m_{i-1} is produced by
#         site i-1 on O5 and has to leave and re-enter the slice, which costs
#         one extra logic level per compression level.
#  FAST : DI[i] takes m_{i-1} from the site's own O5, so nothing but the sum
#         ever leaves the site, but the site must then read the addends of
#         columns i-1 and i, and R1 caps their combined support at five pins.
#         The budget therefore alternates three and two pins per column, and
#         one more site is needed to spill the carry-out.
CHAIN_MODES = ('dense', 'fast')
FAST_BUDGET = (3, 2)


def chain_budget(offset, mode='dense'):
    """Input pins available at the offset-th absorbing column of a chain."""
    if mode == 'fast':
        return FAST_BUDGET[offset % 2]
    return CHAIN_MAX_PINS


def chain_sites(L, mode='dense', exports_carry=True):
    """One site per absorbing column, one closing site, and for the fast tile
    one more site to carry the chain's carry-out into the heap."""
    return L + 1 + (1 if (mode == 'fast' and exports_carry) else 0)


def chain_slices(L, mode='dense', exports_carry=True, P=4):
    """Slices a chain reserves: P carry stages (and LUT sites) per slice."""
    return (chain_sites(L, mode, exports_carry) + P - 1) // P


# Device profiles.  R1-R3 hold unchanged on UltraScale+; only the number of
# LUT sites coupled to one carry primitive differs (CARRY8 instead of CARRY4).
DEVICES = {
    '7series': {'P': 4, 'carry': 'CARRY4'},
    'usplus': {'P': 8, 'carry': 'CARRY8'},
}


def chain_span(L, mode='dense'):
    """Number of result columns the chain writes to."""
    return L + 2


def chain_capacity(L, mode='dense'):
    return sum(min(CHAIN_MAX_PER_COL, chain_budget(k, mode))
               for k in range(L))


if __name__ == '__main__':
    print('=== rectangular sub-product tiles ===')
    for t in rect_tiles():
        print('  %-8s cells=%2d outputs=%d sites=%d  delta/site=%.2f'
              % (t.name, t.cells, t.nout, t.sites,
                 (t.cells - t.nout) / float(t.sites)))
    print('\n=== column compressors (Pareto set) ===')
    for c in comp_tiles():
        print('  %-8s in=%d(%do+%dg) out=%d sites=%d delta/site=%.2f'
              % (c.name, c.nin, c.noip, c.nigp, c.nout, c.sites,
                 c.delta / float(c.sites)))
    print('\n=== carry chains (heap bits only) ===')
    for L in (2, 3, 6, 10, 14, 18, 30):
        for top in (False, True):
            st = chain_sites(L, not top)
            absorbed = chain_capacity(L)
            produced = st
            print('  L=%2d %-8s sites=%2d slices=%2d absorb<=%2d produce=%2d '
                  'delta/site=%.2f delta/slice=%.2f'
                  % (L, 'at top' if top else 'interior', st,
                     chain_slices(L, not top), absorbed, produced,
                     (absorbed - produced) / float(st),
                     (absorbed - produced) / float(chain_slices(L, not top))))
