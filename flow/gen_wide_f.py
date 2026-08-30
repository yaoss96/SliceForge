"""Solve the fast-chain arm at one wide width, warm-started from the dense arm.

The fast tile alternates a three- and a two-pin column budget, which makes a
first incumbent much harder to reach than the dense tile's uniform budget: at
W=24 the solver returned nothing at all inside 1200s.  The sub-product tiling
is independent of which chain tile the library offers, so the dense solution at
the same width is a legal starting tiling and gives the search somewhere to
begin.  One width per invocation so a failure cannot take the others with it.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES = os.path.join(SF, 'results')


def warm_from_dense(W):
    p = os.path.join(SF, 'rtl', 'sfd', 'sfd_mult_%dx%d.json' % (W, W))
    if not os.path.exists(p):
        return None
    with open(p) as fh:
        plan = json.load(fh)['plan']
    return [(name, i, j) for name, _r, _s, i, j in plan['tiles']]


def main(W, time_limit, gap, S=3, threads=3):
    warm = warm_from_dense(W)
    print('W=%d S=%d warm start: %s tiles'
          % (W, S, len(warm) if warm else 'none'), flush=True)
    mod = 'sff_mult_%dx%d' % (W, W)
    rec, nl, sol = synthesize(W, W, S=S, time_limit=time_limit, mip_gap=gap,
                              outdir=os.path.join(SF, 'rtl', 'sff'),
                              module=mod, chain_mode='fast', rloc=True,
                              threads=threads, warm=warm)
    out = {k: rec[k] for k in ('slices', 'packed_slices', 'netlist_sites',
                               'netlist_carry4', 'verified', 'mipgap',
                               'runtime_s')}
    out['S'] = S
    print('sff', W, out, flush=True)
    with open(os.path.join(RES, 'wide_sff_%d.json' % W), 'w') as fh:
        json.dump({str(W): out}, fh, indent=2, default=str)
    print('DONE sff %d' % W)


if __name__ == '__main__':
    main(int(sys.argv[1]),
         int(sys.argv[2]) if len(sys.argv) > 2 else 3600,
         float(sys.argv[3]) if len(sys.argv) > 3 else 0.02,
         int(sys.argv[4]) if len(sys.argv) > 4 else 3,
         int(sys.argv[5]) if len(sys.argv) > 5 else 3)
