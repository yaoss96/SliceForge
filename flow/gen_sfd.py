"""Re-solve the slice-objective arm with the lexicographic objective."""

import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TL = {4: 60, 8: 300, 12: 600, 16: 1800}


def main(widths, tag='sfd', mode='dense'):
    out = {}
    for W in widths:
        mod = '%s_mult_%dx%d' % (tag, W, W)
        rec, nl, sol = synthesize(W, W, S=3, time_limit=TL[W],
                                  outdir=os.path.join(SF, 'rtl', tag),
                                  module=mod, chain_mode=mode, rloc=True)
        if tag == 'sfd':
            dst = os.path.join(SF, 'rtl', 'sfd_norloc',
                               'sfd_norloc_mult_%dx%d.v' % (W, W))
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            s = open(rec['verilog']).read()
            s = re.sub(r'\(\* RLOC = "[^"]*", U_SET = "[^"]*" \*\) ', '', s)
            open(dst, 'w').write(s.replace('module ' + mod,
                                           'module sfd_norloc_mult_%dx%d'
                                           % (W, W)))
        out[W] = {k: rec[k] for k in ('slices', 'netlist_sites',
                                      'netlist_carry4', 'verified', 'mipgap',
                                      'runtime_s')}
        print(tag, W, out[W], flush=True)
    with open(os.path.join(SF, 'results', '%s_model.json' % tag), 'w') as fh:
        json.dump(out, fh, indent=2, default=str)
    print('DONE')


if __name__ == '__main__':
    args = sys.argv[1:]
    tag = 'sfd'
    mode = 'dense'
    if args and args[0] in ('sfd', 'sff'):
        tag = args.pop(0)
        mode = 'dense' if tag == 'sfd' else 'fast'
    main([int(x) for x in args] or [4, 8, 12, 16], tag, mode)
