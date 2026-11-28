"""Generate the Vivado Multiplier LogiCORE baselines for an arbitrary device.

    python flow/gen_ips_part.py <part> <W> [<W> ...]

Same configuration as gen_ips.py (LUT-only construction, no pipeline stages,
Area and Speed goals); the cores are written to rtl/ip_<part>/ so that every
device keeps its own IP build.
"""

import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from bench import VIVADO                                          # noqa: E402
TCL = os.path.join(HERE, 'gen_ip.tcl')


def ip_dir(part):
    return os.path.join(SF, 'rtl', 'ip_' + part)


def xci_path(part, W, goal):
    name = 'mult_ip_%s_%d' % (goal, W)
    return os.path.join(ip_dir(part), name, name + '.xci')


def gen(part, W, goal):
    out = ip_dir(part)
    name = 'mult_ip_%s_%d' % (goal, W)
    xci = xci_path(part, W, goal)
    if os.path.exists(xci):
        return xci
    os.makedirs(out, exist_ok=True)
    cmd = [VIVADO, '-mode', 'batch', '-nojournal',
           '-log', os.path.join(out, 'gen_%s.log' % name),
           '-source', TCL, '-tclargs', out, part, str(W), goal]
    r = subprocess.run(cmd, cwd=out, stdin=subprocess.DEVNULL,
                       capture_output=True, text=True, errors='replace')
    if not os.path.exists(xci):
        raise RuntimeError('IP generation failed for %s on %s\n%s'
                           % (name, part, (r.stdout or '')[-2500:]))
    return xci


if __name__ == '__main__':
    part = sys.argv[1]
    for W in [int(x) for x in sys.argv[2:]] or [4, 8, 12, 16]:
        for goal in ('Area', 'Speed'):
            print(gen(part, W, goal), flush=True)
    print('DONE')
