"""Solve the two SliceForge arms at the wide operand points.

The scaling table needs SliceForge-D and SliceForge-F alone, so this driver
skips the baseline bookkeeping of gen_sfd and just emits the RTL under the
usual rtl/<tag>/<tag>_mult_WxW.v name that experiments.py expects.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES = os.path.join(SF, 'results')

# Wider operands need a longer incumbent search; the gap is reported so the
# table can say where the numbers stop being provably optimal.
TL = {4: 60, 8: 300, 12: 600, 16: 900,
      20: 900, 24: 1200, 28: 1500, 32: 2100}


def main(tag, widths):
    mode = 'dense' if tag == 'sfd' else 'fast'
    path = os.path.join(RES, 'wide_%s.json' % tag)
    out = {}
    if os.path.exists(path):
        with open(path) as fh:
            out = json.load(fh)
    for W in widths:
        mod = '%s_mult_%dx%d' % (tag, W, W)
        rec, nl, sol = synthesize(W, W, S=3, time_limit=TL[W],
                                  outdir=os.path.join(SF, 'rtl', tag),
                                  module=mod, chain_mode=mode, rloc=True,
                                  threads=4)
        out[str(W)] = {k: rec[k] for k in ('slices', 'packed_slices',
                                           'netlist_sites', 'netlist_carry4',
                                           'verified', 'mipgap', 'runtime_s')}
        print(tag, W, out[str(W)], flush=True)
        with open(path, 'w') as fh:
            json.dump(out, fh, indent=2, default=str)
    print('DONE', tag)


if __name__ == '__main__':
    a = sys.argv[1:]
    main(a[0], [int(x) for x in a[1:]])
