"""Generate the LUT-objective arm of the ablation.

The ablation ladder the evaluation needs is

    A  external LUT-optimal ILP                    (ilp)
    B  our tile library, LUT objective, free P&R   (sfl)
    C  our tile library, slice objective, free P&R (sfd_norloc)
    D  C with the modelled packing emitted         (sfd)

B and C differ only in the ILP objective, so the difference between them is
the contribution of the cost abstraction alone.  We also emit B with the
packing (sfl_rpm) to complete the 2x2 of objective x realisation.
"""

import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TL = {4: 60, 8: 240, 12: 600, 16: 900, 20: 5400, 24: 5400}


def strip_rloc(src, mod_from, mod_to, dst):
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    s = open(src).read()
    s = re.sub(r'\(\* RLOC = "[^"]*", U_SET = "[^"]*" \*\) ', '', s)
    s = s.replace('module ' + mod_from, 'module ' + mod_to)
    open(dst, 'w').write(s)


def main(widths):
    out = {}
    for W in widths:
        mod = 'sfl_rpm_mult_%dx%d' % (W, W)
        rec, nl, sol = synthesize(W, W, S=3, time_limit=TL[W],
                                  outdir=os.path.join(SF, 'rtl', 'sfl_rpm'),
                                  module=mod, chain_mode='dense',
                                  objective='lut', rloc=True)
        strip_rloc(rec['verilog'], mod, 'sfl_mult_%dx%d' % (W, W),
                   os.path.join(SF, 'rtl', 'sfl',
                                'sfl_mult_%dx%d.v' % (W, W)))
        out[W] = {k: rec[k] for k in ('slices', 'packed_slices',
                                      'netlist_sites', 'netlist_carry4',
                                      'verified', 'mipgap', 'runtime_s',
                                      'objval')}
        print(W, out[W], flush=True)
    with open(os.path.join(SF, 'results', 'ablation_model.json'), 'w') as fh:
        json.dump(out, fh, indent=2, default=str)
    print('DONE')


if __name__ == '__main__':
    ws = [int(x) for x in sys.argv[1:]] or [4, 8, 12, 16]
    main(ws)
