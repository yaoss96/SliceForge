"""Generate the Vivado Multiplier LogiCORE instances used as vendor baselines.

Both optimisation goals, LUT-only construction, no pipeline stages, so the
cores drop into the same registered wrapper as every other design under test.
"""

import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
VIVADO = os.environ.get("VIVADO", "vivado")
TCL = os.path.join(HERE, 'gen_ip.tcl')
PART = 'xc7vx330tffg1157-3'
OUT = os.path.join(SF, 'rtl', 'ip')


def gen(W, goal):
    name = 'mult_ip_%s_%d' % (goal, W)
    xci = os.path.join(OUT, name, name + '.xci')
    if os.path.exists(xci):
        print('skip %s (exists)' % name, flush=True)
        return xci
    os.makedirs(OUT, exist_ok=True)
    cmd = [VIVADO, '-mode', 'batch', '-nojournal',
           '-log', os.path.join(OUT, 'gen_%s.log' % name),
           '-source', TCL, '-tclargs',
           OUT, PART, str(W), goal]
    r = subprocess.run(cmd, cwd=OUT, capture_output=True, text=True)
    if not os.path.exists(xci):
        raise RuntimeError('IP generation failed for %s\n%s'
                           % (name, (r.stdout or '')[-2500:]))
    print('made %s' % name, flush=True)
    return xci


if __name__ == '__main__':
    ws = [int(x) for x in sys.argv[1:]] or [4, 8, 12, 16]
    for W in ws:
        for goal in ('Area', 'Speed'):
            gen(W, goal)
    print('DONE')
