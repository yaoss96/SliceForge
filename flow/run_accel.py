"""Implement the accelerator once per multiplier library."""

import json
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import gen_accel                                                # noqa: E402

VIVADO = os.environ.get("VIVADO", "vivado")
TCL = os.path.join(HERE, 'vivado_accel.tcl')
PART = 'xc7vx330tffg1157-3'
RUNS = os.path.join(SF, 'runs')
RES = os.path.join(SF, 'results')


def one(method, period=8.0, tag=''):
    srcs = gen_accel.build(method)
    d = os.path.join(RUNS, 'accel_%s%s' % (method, tag))
    os.makedirs(d, exist_ok=True)
    cmd = [VIVADO, '-mode', 'batch', '-nojournal',
           '-log', os.path.join(d, 'vivado.log'),
           '-source', TCL, '-tclargs', d, PART, str(period)] + \
        [os.path.abspath(s) for s in srcs]
    t0 = time.time()
    res = subprocess.run(cmd, cwd=d, capture_output=True, text=True)
    p = os.path.join(d, 'metrics.json')
    if not os.path.exists(p):
        raise RuntimeError('%s failed\n%s' % (method, (res.stdout or '')[-3000:]))
    m = json.load(open(p))
    m.update({'method': method, 'impl_s': time.time() - t0, 'run_dir': d})
    return m


def main(methods, period=8.0):
    out = []
    outp = os.path.join(RES, 'accel.json')
    if os.path.exists(outp):
        out = [r for r in json.load(open(outp)) if r['method'] not in methods]
    for m in methods:
        try:
            r = one(m, period)
            print('OK  %-6s lut=%-6d carry=%-5d slice=%-6d cpd=%.2f dsp=%d'
                  % (m, r['lut'], r['carry4'], r['slice_logic'], r['cpd_ns'],
                     r['dsp']), flush=True)
        except Exception as exc:
            r = {'method': m, 'error': str(exc)[-400:]}
            print('ERR %s %s' % (m, r['error'][-200:]), flush=True)
        out.append(r)
        json.dump(out, open(outp, 'w'), indent=2)
    print('wrote', outp)


if __name__ == '__main__':
    args = sys.argv[1:]
    per = 8.0
    if args and args[0].replace('.', '').isdigit():
        per = float(args.pop(0))
    main(args or ['star', 'ilp', 'bw', 'sm', 'sff', 'sfd'], per)
