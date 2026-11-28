"""SliceForge command line: solve, build, verify, emit."""

import argparse
import json
import os
import random

from .ilp import SliceForgeModel
from .netlist import build
from .emit import emit_verilog
from .pack import pack
from .tiles import DEVICES


def verify(nl, Wa, Wb, samples=20000, seed=1):
    """Exhaustive for small operands, deterministic corners plus random else."""
    if Wa + Wb <= 16:
        for a in range(1 << Wa):
            for b in range(1 << Wb):
                if nl.simulate(a, b) != a * b:
                    return False, (a, b)
        return True, ('exhaustive', (1 << Wa) * (1 << Wb))
    rng = random.Random(seed)
    edge = [0, 1, 2, (1 << Wa) - 1, (1 << Wa) - 2, 1 << (Wa - 1)]
    edgeb = [0, 1, 2, (1 << Wb) - 1, (1 << Wb) - 2, 1 << (Wb - 1)]
    for a in edge:
        for b in edgeb:
            if nl.simulate(a, b) != a * b:
                return False, (a, b)
    for _ in range(samples):
        a = rng.getrandbits(Wa)
        b = rng.getrandbits(Wb)
        if nl.simulate(a, b) != a * b:
            return False, (a, b)
    return True, ('random', samples + len(edge) * len(edgeb))


def synthesize(Wa, Wb=None, S=3, time_limit=600, outdir='.', module=None,
               verbose=False, allow_rect=True, objective='slice', threads=8,
               rloc=True, chain_mode='dense', max_chain=None, warm=None,
               mip_gap=1e-4, device='7series'):
    Wb = Wb or Wa
    P = DEVICES[device]['P']
    mdl = SliceForgeModel(Wa, Wb, S=S, allow_rect=allow_rect,
                          chain_mode=chain_mode, max_chain=max_chain,
                          device=device)
    sol = mdl.solve(time_limit=time_limit, verbose=verbose,
                    objective=objective, threads=threads, warm=warm,
                    mip_gap=mip_gap)
    nl = build(sol)
    ok, info = verify(nl, Wa, Wb)
    module = module or ('sf_mult_%dx%d' % (Wa, Wb))
    os.makedirs(outdir, exist_ok=True)
    loc, slices = pack(nl, P=P)
    vpath = os.path.join(outdir, module + '.v')
    emit_verilog(nl, vpath, module, loc if rloc else None,
                 slices if rloc else None, uset=module, P=P)
    rec = {k: v for k, v in sol.items()
           if k not in ('tiles', 'comps', 'chains', 'absorb', 'absorb_oip',
                        'raw', 'O', 'G')}
    rec.update({'module': module, 'verilog': vpath, 'verified': ok,
                'verify_info': info, 'netlist_sites': nl.n_sites,
                'netlist_carry4': nl.n_carry, 'objective': objective,
                'device': device,
                'packed_slices': len(slices), 'rloc': rloc,
                'max_chain': max_chain,
                'plan': {
                    'tiles': [[t.name, t.r, t.s, i, j] for t, i, j in sol['tiles']],
                    'raw': sol['raw'],
                    'comps': [[c.name, c.noip, c.nigp, st, j]
                              for c, st, j in sol['comps']],
                    'chains': sol['chains'],
                    'absorb': {'%d,%d' % k: v for k, v in sol['absorb'].items()},
                    'absorb_oip': {'%d,%d' % k: v
                                   for k, v in sol['absorb_oip'].items()},
                    'G': sol['G'], 'O': sol['O']},
                'tile_hist': _hist(sol)})
    with open(os.path.join(outdir, module + '.json'), 'w') as fh:
        json.dump(rec, fh, indent=2, default=str)
    return rec, nl, sol


def _hist(sol):
    h = {}
    for t, _, _ in sol['tiles']:
        h[t.name] = h.get(t.name, 0) + 1
    for c, _, _ in sol['comps']:
        h[c.name] = h.get(c.name, 0) + 1
    for _, _, L in sol['chains']:
        h['chain%d' % L] = h.get('chain%d' % L, 0) + 1
    return h


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--W', type=int)
    ap.add_argument('--Wa', type=int)
    ap.add_argument('--Wb', type=int)
    ap.add_argument('--S', type=int, default=3)
    ap.add_argument('--time-limit', type=float, default=600)
    ap.add_argument('--out', default='rtl')
    ap.add_argument('--module')
    ap.add_argument('--objective', default='slice', choices=['slice', 'lut'])
    ap.add_argument('--no-rect', action='store_true')
    ap.add_argument('--no-rloc', action='store_true')
    ap.add_argument('--chain-mode', default='dense', choices=['dense','fast'])
    ap.add_argument('--device', default='7series', choices=sorted(DEVICES))
    ap.add_argument('--threads', type=int, default=8)
    ap.add_argument('--verbose', action='store_true')
    a = ap.parse_args()
    Wa = a.Wa or a.W
    Wb = a.Wb or a.W or Wa
    rec, nl, _ = synthesize(Wa, Wb, S=a.S, time_limit=a.time_limit,
                            outdir=a.out, module=a.module, verbose=a.verbose,
                            allow_rect=not a.no_rect, objective=a.objective,
                            rloc=not a.no_rloc, chain_mode=a.chain_mode,
                            device=a.device, threads=a.threads)
    print(json.dumps(rec, indent=2, default=str))


if __name__ == '__main__':
    main()
