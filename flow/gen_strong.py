"""Extra operating points, aimed at the widths where the frontier is thin.

Two knobs beyond the chain tile choice:
  * more solver time / one more compression level, which simply buys a better
    incumbent;
  * a cap on chain span.  A long carry chain is area-optimal but its ripple is
    on the critical path, so capping the span trades a little area for delay
    and fills the middle of the area/frequency frontier.
"""

import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from sliceforge.run import synthesize                          # noqa: E402

SF = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def emit_free(rec, mod_from, mod_to):
    dst = os.path.join(SF, 'rtl', mod_to.rsplit('_mult', 1)[0],
                       mod_to + '.v')
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    s = open(rec['verilog']).read()
    s = re.sub(r'\(\* RLOC = "[^"]*", U_SET = "[^"]*" \*\) ', '', s)
    open(dst, 'w').write(s.replace('module ' + mod_from, 'module ' + mod_to))


JOBS = [
    # tag     W   S   mode     time  max_chain
    # A shallower schedule: fewer compression levels means fewer
    # LUT-plus-routing hops on the critical path, at some area cost.
    ('sfb', 16, 2, 'dense', 900, None),
    ('sfb', 12, 2, 'dense', 600, None),
    ('sfb', 8, 2, 'dense', 300, None),
]


def main(only=None):
    out = {}
    for tag, W, S, mode, tl, mc in JOBS:
        if only and tag not in only:
            continue
        mod = '%s_mult_%dx%d' % (tag, W, W)
        rec, nl, sol = synthesize(W, W, S=S, time_limit=tl,
                                  outdir=os.path.join(SF, 'rtl', tag),
                                  module=mod, chain_mode=mode, rloc=True,
                                  max_chain=mc)
        out['%s_%d' % (tag, W)] = {k: rec[k] for k in
                                   ('slices', 'netlist_sites',
                                    'netlist_carry4', 'verified', 'mipgap',
                                    'runtime_s')}
        print(tag, W, out['%s_%d' % (tag, W)], flush=True)
    with open(os.path.join(SF, 'results', 'strong_model.json'), 'w') as fh:
        json.dump(out, fh, indent=2, default=str)
    print('DONE')


if __name__ == '__main__':
    main(sys.argv[1:] or None)
