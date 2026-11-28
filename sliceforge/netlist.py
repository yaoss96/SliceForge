"""Turn a SliceForge ILP solution into a 7-series primitive netlist.

The netlist is expressed in terms of LUT sites (each carrying one 6-input
function, or two functions of at most five common inputs) and CARRY4 cells,
which is exactly the granularity the ILP costed.  The same structure is used
for Verilog emission, for slice packing and for the bit-level simulator, so
what is measured is what was modelled.
"""

from .tiles import chain_sites, chain_budget, CHAIN_MAX_PER_COL


ZERO = "1'b0"
ONE = "1'b1"


class Site(object):
    """One LUT site: pins, an O6 function and an optional O5 function."""

    __slots__ = ('pins', 'o6', 'o5', 'out6', 'out5', 'tag', 'idx')

    def __init__(self, pins, o6, o5=None, out6=None, out5=None, tag=''):
        assert len(pins) <= 6
        if o5 is not None:
            assert len(pins) <= 5, 'two functions need <=5 shared inputs'
        self.pins = list(pins)
        self.o6 = o6
        self.o5 = o5
        self.out6 = out6
        self.out5 = out5
        self.tag = tag
        self.idx = None

    def eval(self, env):
        v = 0
        for p, s in enumerate(self.pins):
            if _val(s, env):
                v |= 1 << p
        return ((self.o6 >> v) & 1,
                None if self.o5 is None else (self.o5 >> v) & 1)


class Carry(object):
    """One carry primitive (CARRY4, or CARRY8 on UltraScale+): one stage per
    LUT site of its slice, each fed by that site's O6 and a DI signal."""

    __slots__ = ('stages', 'ci', 'name', 'group')

    def __init__(self, name):
        self.stages = []          # (site, di_signal, sum_out, co_out)
        self.ci = ZERO
        self.name = name
        self.group = name


def _val(sig, env):
    if sig == ZERO:
        return 0
    if sig == ONE:
        return 1
    return env[sig]


class Netlist(object):
    def __init__(self, Wa, Wb):
        self.Wa, self.Wb = Wa, Wb
        self.N = Wa + Wb
        self.sites = []
        self.carries = []
        self.order = []           # evaluation order: ('site', s) / ('carry', c)
        self.result = [ZERO] * self.N
        self._uid = 0

    def new_signal(self, base):
        self._uid += 1
        return 'n%d_%s' % (self._uid, base)

    def add_site(self, site):
        site.idx = len(self.sites)
        self.sites.append(site)
        self.order.append(('site', site))
        return site

    def add_carry(self, carry):
        self.carries.append(carry)
        self.order.append(('carry', carry))
        return carry

    # ------------------------------------------------------------ metrics --
    @property
    def n_sites(self):
        return len(self.sites)

    @property
    def n_carry(self):
        return len(self.carries)

    # ---------------------------------------------------------- simulate ---
    def simulate(self, a, b):
        env = {}
        for i in range(self.Wa):
            env['a[%d]' % i] = (a >> i) & 1
        for j in range(self.Wb):
            env['b[%d]' % j] = (b >> j) & 1
        for kind, obj in self.order:
            if kind == 'site':
                o6, o5 = obj.eval(env)
                if obj.out6:
                    env[obj.out6] = o6
                if obj.out5:
                    env[obj.out5] = o5
            else:
                ci = _val(obj.ci, env)
                for (site, di, sout, cout) in obj.stages:
                    s = _val(site.out6, env) if site.out6 else 0
                    d = _val(di, env)
                    o = s ^ ci
                    ci = ci if s else d
                    if sout:
                        env[sout] = o
                    if cout:
                        env[cout] = ci
        p = 0
        for j, sig in enumerate(self.result):
            if _val(sig, env):
                p |= 1 << j
        return p


# --------------------------------------------------------------- builders --
def _decode(v, kinds, base):
    vals, p = [], base
    for k in kinds:
        if k == 'o':
            vals.append(((v >> p) & 1) & ((v >> (p + 1)) & 1))
            p += 2
        else:
            vals.append((v >> p) & 1)
            p += 1
    return vals, p


def _wide_site_tt(kinds, npins, with_prev):
    """Truth tables of a chain site.

    `kinds` lists this column's addends -- 'o' for a raw product pair (two
    pins), 'g' for a heap bit (one pin) -- and the incoming majority, when
    there is one, occupies the pin after them.  O6 is the stage's propagate
    bit, O5 the majority this column hands to the next stage.
    """
    o6 = o5 = 0
    for v in range(1 << npins):
        vals, p = _decode(v, kinds, 0)
        prev = ((v >> p) & 1) if with_prev else 0
        h = 0
        for xv in vals:
            h ^= xv
        if h ^ prev:
            o6 |= 1 << v
        if sum(vals) >= 2:
            o5 |= 1 << v
    return o6, o5


def _fast_site_tt(prev_kinds, cur_kinds, npins):
    """Truth tables of a fast-tile chain site, which sees columns i-1 and i.

    O5 is the majority of the previous column -- the value this site's own
    carry stage needs on DI -- and O6 is that majority xored with the parity
    of this column.
    """
    o6 = o5 = 0
    for v in range(1 << npins):
        pvals, p = _decode(v, prev_kinds, 0)
        cvals, _ = _decode(v, cur_kinds, p)
        maj = 1 if sum(pvals) >= 2 else 0
        h = 0
        for xv in cvals:
            h ^= xv
        if h ^ maj:
            o6 |= 1 << v
        if maj:
            o5 |= 1 << v
    return o6, o5


class Builder(object):
    def __init__(self, sol):
        self.sol = sol
        self.Wa, self.Wb, self.N, self.S = (sol['Wa'], sol['Wb'],
                                            sol['N'], sol['S'])
        self.mode = sol.get('chain_mode', 'dense')
        self.P = sol.get('P', 4)
        self.nl = Netlist(self.Wa, self.Wb)
        # per-column pools
        self.oip = {j: [] for j in range(self.N)}
        self.igp = {(s, j): [] for s in range(self.S + 1)
                    for j in range(self.N)}

    def build(self):
        sol, nl = self.sol, self.nl
        for (i, j) in sol['raw']:
            self.oip[i + j].append(('a[%d]' % i, 'b[%d]' % j))
        for (t, i, j) in sol['tiles']:
            self._emit_rect(t, i, j)
        for s in range(self.S):
            self._emit_level(s)
        for j in range(self.N):
            pool = self.igp[(self.S, j)]
            assert len(pool) <= 1, 'column %d ends with %d bits' % (j, len(pool))
            nl.result[j] = pool[0] if pool else ZERO
        return nl

    # ------------------------------------------------------------- level 0 --
    def _emit_rect(self, t, i, j):
        names = (['a%d' % k for k in range(t.r)] +
                 ['b%d' % k for k in range(t.s)])
        real = (['a[%d]' % (i + k) for k in range(t.r)] +
                ['b[%d]' % (j + k) for k in range(t.s)])
        sig = {nm: real[k] for k, nm in enumerate(names)}
        outs = {}
        for grp in t.groups:
            pins = sorted(set().union(*[t.supports[k] for k in grp]),
                          key=lambda nm: names.index(nm))
            if len(pins) == 0:
                pins = [names[0]]
            o6 = t.truth(grp[0], pins)
            w6 = self.nl.new_signal('%s_%d' % (t.name, grp[0]))
            o5 = w5 = None
            if len(grp) == 2:
                o5 = t.truth(grp[1], pins)
                w5 = self.nl.new_signal('%s_%d' % (t.name, grp[1]))
            self.nl.add_site(Site([sig[p] for p in pins], o6, o5, w6, w5,
                                  tag='%s@%d,%d' % (t.name, i, j)))
            outs[grp[0]] = w6
            if len(grp) == 2:
                outs[grp[1]] = w5
        for k in range(t.nout):
            self.igp[(0, i + j + k)].append(outs[k])

    # -------------------------------------------------------------- levels --
    def _emit_level(self, s):
        chains = [(c, L) for (ss, c, L) in self.sol['chains'] if ss == s]
        comps = [(cmp_, j) for (cmp_, ss, j) in self.sol['comps'] if ss == s]
        plan = self._plan_chain_inputs(s, chains)
        for idx, (c, L) in enumerate(chains):
            self._emit_chain(s, c, L, plan[idx])
        for cmp_, j in comps:
            self._emit_comp(s, cmp_, j)
        # anything untouched at this level survives to the next one
        for j in range(self.N):
            self.igp[(s + 1, j)] = self.igp[(s, j)] + self.igp[(s + 1, j)]
            self.igp[(s, j)] = []

    def _plan_chain_inputs(self, s, chains):
        """Split each column's chain quota over the chains that cover it."""
        want_g = dict(self.sol['absorb'])
        want_o = dict(self.sol['absorb_oip'])
        plan = [dict() for _ in chains]
        for j in range(self.N):
            need_o = want_o.get((s, j), 0)
            need_g = want_g.get((s, j), 0)
            here = [(idx, chain_budget(j - c, self.mode))
                    for idx, (c, L) in enumerate(chains) if c <= j < c + L]
            take = {idx: [0, 0] for idx, _ in here}
            pins = {idx: cap for idx, cap in here}

            def room(idx, cost):
                return (pins[idx] >= cost
                        and take[idx][0] + take[idx][1] < CHAIN_MAX_PER_COL)

            # Spread the load: always feed the chain with the most room left,
            # otherwise an early chain eats the pins a later one needs.
            for _ in range(need_o):
                cand = [i for i, _ in here if room(i, 2)]
                if not cand:
                    raise AssertionError(
                        'chain quota at level %d column %d not placeable'
                        % (s, j))
                pick = max(cand, key=lambda i: pins[i])
                take[pick][0] += 1
                pins[pick] -= 2
            for _ in range(need_g):
                cand = [i for i, _ in here if room(i, 1)]
                if not cand:
                    raise AssertionError(
                        'chain quota at level %d column %d not placeable'
                        % (s, j))
                pick = max(cand, key=lambda i: pins[i])
                take[pick][1] += 1
                pins[pick] -= 1
            for idx, (o, g) in take.items():
                if o or g:
                    plan[idx][j] = (o, g)
        return plan

    def _emit_chain(self, s, c, L, per_col):
        if self.mode == 'fast':
            return self._emit_chain_fast(s, c, L, per_col)
        return self._emit_chain_dense(s, c, L, per_col)

    def _read_col(self, s, col, take_o, take_g):
        kinds, pins = [], []
        for _ in range(take_o):
            pa, pb = self.oip[col].pop(0)
            kinds.append('o')
            pins += [pa, pb]
        for _ in range(take_g):
            kinds.append('g')
            pins.append(self.igp[(s, col)].pop(0))
        return kinds, pins

    def _emit_chain_fast(self, s, c, L, per_col):
        """Fast tile: DI comes from the site's own O5, so the site reads the
        addends of the previous column as well, and an extra site spills the
        carry-out."""
        nl = self.nl
        cols = [self._read_col(s, c + k, *per_col.get(c + k, (0, 0)))
                for k in range(L)]
        exports = (c + L + 1 <= self.N - 1)
        sites = []
        for k in range(L + 1 + (1 if exports else 0)):
            col = c + k
            prev = cols[k - 1] if 0 < k <= L else ([], [])
            cur = cols[k] if k < L else ([], [])
            pins = prev[1] + cur[1]
            w6 = nl.new_signal('ch%d_%d_p' % (s, col))
            w5 = nl.new_signal('ch%d_%d_m' % (s, col))
            if not pins:                          # carry-spill site: S = DI = 0
                site = nl.add_site(Site([ZERO], 0, 0, w6, w5,
                                        tag='chainF%d@%d' % (s, c)))
            else:
                o6, o5 = _fast_site_tt(prev[0], cur[0], len(pins))
                site = nl.add_site(Site(pins, o6, o5, w6, w5,
                                        tag='chainF%d@%d' % (s, c)))
            sites.append((site, site.out5, col))
        self._wire_carries(s, c, L, sites, spill=False)

    def _wire_carries(self, s, c, L, sites, spill):
        nl = self.nl
        ci = ZERO
        cy = None
        P = self.P
        for base in range(0, len(sites), P):
            cy = Carry('cy_%d_%d_%d_%d' % (s, c, L, base))
            cy.group = 'cy_%d_%d_%d' % (s, c, L)
            cy.ci = ci
            for (site, di, col) in sites[base:base + P]:
                sout = nl.new_signal('sum%d_%d' % (s, col))
                cout = nl.new_signal('co%d_%d' % (s, col))
                cy.stages.append((site, di, sout, cout))
                self.igp[(s + 1, col)].append(sout)
            nl.add_carry(cy)
            ci = cy.stages[-1][3]
        if spill and c + L + 1 < self.N:
            self.igp[(s + 1, c + L + 1)].append(cy.stages[-1][3])

    def _emit_chain_dense(self, s, c, L, per_col):
        """One LUT site per absorbing column plus one closing site.

        Site i keeps the outgoing majority m_i on O5 and the stage's propagate
        bit h_i ^ m_{i-1} on O6; m_{i-1} arrives on the bypass input that feeds
        DI[i].  The stage's sum leaves on the site's direct output, so both
        multiplexed outputs of the site stay available.
        """
        nl = self.nl
        sites, prev_m = [], ZERO
        for k in range(L + 1):
            col = c + k
            if k < L:
                kinds, pins = self._read_col(s, col, *per_col.get(col, (0, 0)))
            else:                                    # closing site: h = 0
                kinds, pins = [], []
            with_prev = prev_m != ZERO
            npins = len(pins) + (1 if with_prev else 0)
            allpins = pins + ([prev_m] if with_prev else [])
            if npins == 0:
                kinds, allpins, npins, with_prev = ['g'], [ZERO], 1, False
            o6, o5 = _wide_site_tt(kinds, npins, with_prev)
            w6 = nl.new_signal('ch%d_%d_p' % (s, col))
            w5 = nl.new_signal('ch%d_%d_m' % (s, col)) if k < L else None
            site = nl.add_site(Site(allpins, o6, o5 if w5 else None, w6, w5,
                                    tag='chain%d@%d' % (s, c)))
            sites.append((site, prev_m, col))
            if w5:
                prev_m = w5

        self._wire_carries(s, c, L, sites, spill=True)

    def _emit_comp(self, s, cmp_, j):
        nl = self.nl
        pins, kinds = [], []
        for _ in range(cmp_.noip):
            pa, pb = self.oip[j].pop(0)
            pins += [pa, pb]
            kinds.append(True)
        for _ in range(cmp_.nigp):
            pins.append(self.igp[(s, j)].pop(0))
            kinds.append(False)
        outs = {}
        for grp in cmp_.groups:
            o6 = cmp_.truth(grp[0], kinds)
            w6 = nl.new_signal('%s_%d' % (cmp_.name, grp[0]))
            o5 = w5 = None
            if len(grp) == 2:
                o5 = cmp_.truth(grp[1], kinds)
                w5 = nl.new_signal('%s_%d' % (cmp_.name, grp[1]))
            nl.add_site(Site(pins, o6, o5, w6, w5,
                             tag='%s@%d' % (cmp_.name, j)))
            outs[grp[0]] = w6
            if len(grp) == 2:
                outs[grp[1]] = w5
        for k in range(cmp_.nout):
            if j + k < self.N:
                self.igp[(s + 1, j + k)].append(outs[k])


def build(sol):
    return Builder(sol).build()
