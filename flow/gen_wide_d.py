"""Re-solve one dense-arm width with a tighter gap and a longer limit.

Same shape as gen_wide_f but without a warm start: the dense tile's uniform
four-pin budget reaches a first incumbent on its own.  One width per
invocation so a failure cannot take the others with it.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES = os.path.join(SF, 'results')


def main(W, time_limit, gap, S=3, threads=3):
    print('dense W=%d S=%d limit=%ds gap=%g' % (W, S, time_limit, gap),
          flush=True)
    mod = 'sfd_mult_%dx%d' % (W, W)
    rec, nl, sol = synthesize(W, W, S=S, time_limit=time_limit, mip_gap=gap,
                              outdir=os.path.join(SF, 'rtl', 'sfd'),
                              module=mod, chain_mode='dense', rloc=True,
                              threads=threads)
    out = {k: rec[k] for k in ('slices', 'packed_slices', 'netlist_sites',
                               'netlist_carry4', 'verified', 'mipgap',
                               'runtime_s')}
    out['S'] = S
    print('sfd', W, out, flush=True)
    with open(os.path.join(RES, 'wide_sfd_%d.json' % W), 'w') as fh:
        json.dump({str(W): out}, fh, indent=2, default=str)
    print('DONE sfd %d' % W)


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]),
         int(sys.argv[4]) if len(sys.argv) > 4 else 3,
         int(sys.argv[5]) if len(sys.argv) > 5 else 3)
