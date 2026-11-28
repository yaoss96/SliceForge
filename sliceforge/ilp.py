"""SliceForge: slice-granular multiplier synthesis as a single ILP.

The model decides, in one shot,

  (i)  how the Wa x Wb partial-product array is torn into rectangular
       sub-product tiles (or left as raw product pairs),
  (ii) how the resulting bit heap is compressed by column compressors and
       ternary carry chains, and
  (iii) how all of that packs into 7-series SLICEs,

with the number of occupied SLICEs -- not the number of LUTs -- as the
objective.  Slice accounting follows tiles.py: a carry chain owns whole
slices (one CARRY4 each) and donates its unused LUT sites back to the pool
that the remaining combinational sites are packed into, four per slice.
"""

import time

from .tiles import (RectTile, rect_tiles, comp_tiles, chain_sites,
                    chain_slices, chain_budget, CHAIN_MAX_PER_COL, DEVICES)


def chain_lengths(N, lmax=None, P=4, mode='dense'):
    """Candidate chain spans: every short chain, then slice-aligned ones.

    A chain over L columns needs L+1 LUT sites, so L = 3 (mod 4) fills its
    slices exactly; other lengths are still allowed but rarely pay off.
    With eight sites per slice the fast tile, which spends one more site on
    its carry-out, is also offered the spans that fill its last slice.
    """
    lmax = lmax or N
    ls = set(range(1, min(9, lmax + 1)))
    L = 3
    while L <= lmax:
        ls.add(L)
        L += 4
    if P != 4 and mode == 'fast':
        ls.update(L for L in range(P - 2, lmax + 1, P))
    ls.update(l for l in (lmax, lmax - 1) if l >= 1)
    return sorted(ls)


class SliceForgeModel(object):
    def __init__(self, Wa, Wb=None, S=3, tiles=None, comps=None,
                 max_chain=None, allow_rect=True, chain_mode='dense',
                 device='7series'):
        self.Wa = Wa
        self.Wb = Wb if Wb is not None else Wa
        self.N = self.Wa + self.Wb
        self.S = S
        self.rects = tiles if tiles is not None else [
            t for t in rect_tiles() if t.cells > 1 or True]
        if not allow_rect:
            self.rects = []
        self.comps = comps if comps is not None else comp_tiles()
        self.max_chain = max_chain or (self.N - 2)
        assert chain_mode in ('dense', 'fast')
        self.chain_mode = chain_mode
        self.device = device
        self.P = DEVICES[device]['P']        # LUT sites / carry stages per slice

    # ------------------------------------------------------------------ ILP
    def solve(self, time_limit=600, mip_gap=1e-4, threads=8, verbose=True,
              warm=None, objective='slice'):
        import gurobipy as gp
        from gurobipy import GRB

        Wa, Wb, N, S = self.Wa, self.Wb, self.N, self.S
        m = gp.Model('sliceforge_%dx%d' % (Wa, Wb))
        m.setParam('OutputFlag', 1 if verbose else 0)
        m.setParam('TimeLimit', time_limit)
        m.setParam('MIPGap', mip_gap)
        m.setParam('Threads', threads)
        m.setParam('MIPFocus', 1)

        # ---- (i) partial-product array tiling ---------------------------
        placements = []                       # (tile, i, j)
        for t in self.rects:
            for i in range(Wa - t.r + 1):
                for j in range(Wb - t.s + 1):
                    placements.append((t, i, j))
        x = m.addVars(len(placements), vtype=GRB.BINARY, name='x')
        raw = m.addVars(Wa, Wb, vtype=GRB.BINARY, name='raw')

        cover = {}
        for p, (t, i, j) in enumerate(placements):
            for di in range(t.r):
                for dj in range(t.s):
                    cover.setdefault((i + di, j + dj), []).append(p)
        for i in range(Wa):
            for j in range(Wb):
                m.addConstr(gp.quicksum(x[p] for p in cover.get((i, j), []))
                            + raw[i, j] == 1, name='cover_%d_%d' % (i, j))

        # ---- heap state --------------------------------------------------
        O = m.addVars(S + 1, N, vtype=GRB.INTEGER, lb=0, name='O')
        G = m.addVars(S + 1, N, vtype=GRB.INTEGER, lb=0, name='G')

        for j in range(N):
            m.addConstr(O[0, j] == gp.quicksum(
                raw[i, j - i] for i in range(Wa)
                if 0 <= j - i < Wb), name='O0_%d' % j)
            terms = []
            for p, (t, i, j0) in enumerate(placements):
                k = j - (i + j0)
                if 0 <= k < t.nout:
                    terms.append(x[p])
            m.addConstr(G[0, j] == gp.quicksum(terms), name='G0_%d' % j)

        # ---- (ii) compressors and carry chains --------------------------
        nc = m.addVars(len(self.comps), S, N, vtype=GRB.INTEGER, lb=0,
                       name='nc')
        Ls = chain_lengths(N, self.max_chain, self.P, self.chain_mode)
        # A chain absorbs at columns c..c+L-1 and closes at c+L; when its
        # carry-out still lands inside the result one more site spills it.
        chains = [(c, L) for L in Ls for c in range(N) if c + L <= N - 1]
        self.chain_list = chains
        z = m.addVars(len(chains), S, vtype=GRB.INTEGER, lb=0, name='z')
        ta = m.addVars(S, N, vtype=GRB.INTEGER, lb=0, name='ta')
        tao = m.addVars(S, N, vtype=GRB.INTEGER, lb=0, name='tao')

        # Alternating three- and two-pin columns (see tiles.CHAIN_BUDGET).
        budget = {}
        for q, (c, L) in enumerate(chains):
            for k in range(L):
                budget.setdefault(c + k, []).append(
                    (q, chain_budget(k, self.chain_mode)))
        for s in range(S):
            for j in range(N):
                cap = gp.quicksum(w * z[q, s] for q, w in budget.get(j, []))
                nsite = gp.quicksum(z[q, s] for q, _ in budget.get(j, []))
                m.addConstr(ta[s, j] + 2 * tao[s, j] <= cap,
                            name='chainpin_%d_%d' % (s, j))
                m.addConstr(ta[s, j] + tao[s, j] <= CHAIN_MAX_PER_COL * nsite,
                            name='chaincap_%d_%d' % (s, j))

        chain_out = {}                        # column -> chains producing there
        for q, (c, L) in enumerate(chains):
            for j in range(c, min(c + L + 2, N)):
                chain_out.setdefault(j, []).append(q)
        mode = self.chain_mode

        for k, cmp_ in enumerate(self.comps):
            for s in range(S):
                for j in range(N):
                    if j + cmp_.nout - 1 > N - 1:
                        m.addConstr(nc[k, s, j] == 0,
                                    name='overflow_%d_%d_%d' % (k, s, j))

        for s in range(S):
            for j in range(N):
                oip_used = gp.quicksum(self.comps[k].noip * nc[k, s, j]
                                       for k in range(len(self.comps)))
                igp_used = gp.quicksum(self.comps[k].nigp * nc[k, s, j]
                                       for k in range(len(self.comps)))
                m.addConstr(oip_used + tao[s, j] <= O[s, j],
                            name='oipavail_%d_%d' % (s, j))
                m.addConstr(igp_used + ta[s, j] <= G[s, j],
                            name='igpavail_%d_%d' % (s, j))

                gen = gp.LinExpr()
                for k, cmp_ in enumerate(self.comps):
                    for b in range(cmp_.nout):
                        if j - b >= 0:
                            gen += nc[k, s, j - b]
                gen += gp.quicksum(z[q, s] for q in chain_out.get(j, []))

                m.addConstr(O[s + 1, j] == O[s, j] - oip_used - tao[s, j],
                            name='Otr_%d_%d' % (s, j))
                m.addConstr(G[s + 1, j] == G[s, j] - igp_used - ta[s, j] + gen,
                            name='Gtr_%d_%d' % (s, j))

        for j in range(N):
            m.addConstr(O[S, j] == 0, name='termO_%d' % j)
            m.addConstr(G[S, j] <= 1, name='termG_%d' % j)

        # ---- (iii) slice accounting -------------------------------------
        n_chain_slice = m.addVar(vtype=GRB.INTEGER, lb=0, name='chain_slices')
        n_extra_slice = m.addVar(vtype=GRB.INTEGER, lb=0, name='extra_slices')

        def _exports(q):
            c, L = chains[q]
            return c + L + 1 <= N - 1

        chain_slice_expr = gp.quicksum(
            z[q, s] * chain_slices(chains[q][1], mode, _exports(q), self.P)
            for q in range(len(chains)) for s in range(S))
        chain_site_expr = gp.quicksum(
            z[q, s] * chain_sites(chains[q][1], mode, _exports(q))
            for q in range(len(chains)) for s in range(S))
        m.addConstr(n_chain_slice == chain_slice_expr, name='chain_slice_def')

        comb_sites = (gp.quicksum(placements[p][0].sites * x[p]
                                  for p in range(len(placements)))
                      + gp.quicksum(self.comps[k].sites * nc[k, s, j]
                                    for k in range(len(self.comps))
                                    for s in range(S) for j in range(N)))
        # sites left over inside chain slices absorb combinational logic first
        P = self.P
        m.addConstr(P * n_extra_slice >=
                    comb_sites - (P * n_chain_slice - chain_site_expr),
                    name='pack')

        if objective == 'lut':
            # ablation: the classical area proxy, counting LUT sites only.
            # The slice count rides along with a negligible weight so that the
            # reported packing is the best one consistent with the LUT optimum.
            m.setObjective(comb_sites + chain_site_expr
                           + 1e-4 * (n_chain_slice + n_extra_slice),
                           gp.GRB.MINIMIZE)
        else:
            # slices first, LUT sites as a tie-break: a solution that wastes
            # sites at equal slice count is strictly worse on the device
            m.setObjective(n_chain_slice + n_extra_slice
                           + 1e-4 * (comb_sites + chain_site_expr),
                           gp.GRB.MINIMIZE)

        if warm:
            self._apply_warm(m, warm, x, placements, raw)

        t0 = time.time()
        m.optimize()
        wall = time.time() - t0
        if m.SolCount == 0:
            raise RuntimeError('SliceForge ILP found no solution for %dx%d'
                               % (Wa, Wb))

        return self._harvest(m, x, raw, placements, nc, z, chains, ta, tao,
                             O, G, n_chain_slice, n_extra_slice, wall)

    # -------------------------------------------------------------- warm --
    def _apply_warm(self, m, warm, x, placements, raw):
        idx = {(t.name, i, j): p for p, (t, i, j) in enumerate(placements)}
        for v in x.values():
            v.Start = 0
        for key in warm:
            if key in idx:
                x[idx[key]].Start = 1

    # ----------------------------------------------------------- harvest --
    def _harvest(self, m, x, raw, placements, nc, z, chains, ta, tao, O, G,
                 n_chain_slice, n_extra_slice, wall):
        Wa, Wb, N, S = self.Wa, self.Wb, self.N, self.S
        sol_tiles = [(placements[p][0], placements[p][1], placements[p][2])
                     for p in range(len(placements)) if x[p].X > 0.5]
        sol_raw = [(i, j) for i in range(Wa) for j in range(Wb)
                   if raw[i, j].X > 0.5]
        sol_comp = []
        for k in range(len(self.comps)):
            for s in range(S):
                for j in range(N):
                    n = int(round(nc[k, s, j].X))
                    for _ in range(n):
                        sol_comp.append((self.comps[k], s, j))
        sol_chain = []
        for q, (c, L) in enumerate(chains):
            for s in range(S):
                n = int(round(z[q, s].X))
                for _ in range(n):
                    sol_chain.append((s, c, L))
        absorb = {(s, j): int(round(ta[s, j].X))
                  for s in range(S) for j in range(N)
                  if ta[s, j].X > 0.5}
        absorb_oip = {(s, j): int(round(tao[s, j].X))
                      for s in range(S) for j in range(N)
                      if tao[s, j].X > 0.5}

        n_sites = (sum(t.sites for t, _, _ in sol_tiles)
                   + sum(c.sites for c, _, _ in sol_comp)
                   + sum(chain_sites(L, self.chain_mode, c + L + 1 <= N - 1)
                         for _, c, L in sol_chain))
        return {
            'Wa': Wa, 'Wb': Wb, 'S': S, 'N': N,
            'chain_mode': self.chain_mode,
            'device': self.device, 'P': self.P,
            'tiles': sol_tiles, 'raw': sol_raw,
            'comps': sol_comp, 'chains': sol_chain,
            'absorb': absorb, 'absorb_oip': absorb_oip,
            'O': [[int(round(O[s, j].X)) for j in range(N)]
                  for s in range(S + 1)],
            'G': [[int(round(G[s, j].X)) for j in range(N)]
                  for s in range(S + 1)],
            'slices': int(round(n_chain_slice.X + n_extra_slice.X)),
            'objval': m.ObjVal,
            'chain_slices': int(round(n_chain_slice.X)),
            'extra_slices': int(round(n_extra_slice.X)),
            'lut_sites': n_sites,
            'carry4': sum(chain_slices(L, self.chain_mode, c + L + 1 <= N - 1,
                                       self.P)
                          for _, c, L in sol_chain),
            'mipgap': m.MIPGap,
            'status': m.Status,
            'runtime_s': wall,
        }


def solve(Wa, Wb=None, S=3, **kw):
    return SliceForgeModel(Wa, Wb, S).solve(**kw)
