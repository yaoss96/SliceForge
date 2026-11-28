"""Run a list of experiment points in parallel Vivado processes.

    python flow/prun.py <matrix.json> <out.json> [workers]

Each matrix entry is the keyword set of experiments.run_point plus an
optional "part".  Results are appended to <out.json> as they finish.
"""

import json
import os
import sys
import time
import traceback
from concurrent.futures import ProcessPoolExecutor, as_completed

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bench                                                     # noqa: E402
import experiments                                               # noqa: E402
import gen_ips_part                                              # noqa: E402


def _one(pt):
    pt = dict(pt)
    part = pt.pop('part', None)
    t0 = time.time()
    try:
        m = run_point_part(part=part, **pt)
        m['part'] = part or bench.DEFAULT_PART
        return m
    except Exception as exc:                                     # noqa: BLE001
        out = dict(pt)
        out['part'] = part
        out['error'] = (str(exc) + '\n' + traceback.format_exc())[-1500:]
        out['impl_s'] = time.time() - t0
        return out


def run_point_part(method, W, part=None, chain=1, period=None, tag='',
                   runs=1, srcs=None, module=None, ports=None):
    """experiments.run_point with an explicit device."""
    part = part or bench.DEFAULT_PART
    if method in ('vivado_area', 'vivado_speed'):
        # the cores are device specific; gen_ips_part.py builds them up front
        goal = 'Area' if method == 'vivado_area' else 'Speed'
        mod = 'mult_ip_%s_%d' % (goal, W)
        srcs = [gen_ips_part.xci_path(part, W, goal)]
        ports = ('A', 'B', 'P')
        if not os.path.exists(srcs[0]):
            raise RuntimeError('missing IP %s' % srcs[0])
    elif srcs is None:
        mod, srcs, ports = experiments.design_sources(method, W)
    else:
        mod = module
        ports = tuple(ports)
    name = '%s_%d%s' % (method, W, tag)
    wdir = os.path.join(experiments.RUNS, name)
    os.makedirs(wdir, exist_ok=True)
    wrap = os.path.join(wdir, 'wrap.v')
    bench.make_wrapper(wrap, 'top', mod, W, W, ports, chain=chain)
    allsrc = list(srcs) + [os.path.abspath(wrap)]
    period = period or (12.0 if W <= 16 else 20.0)
    t0 = time.time()
    if runs > 1:
        m = bench.run_multi(wdir, 'top', allsrc, part=part,
                            start_period=period, runs=runs)
    else:
        m = bench.run_two_pass(wdir, 'top', allsrc, part=part,
                               start_period=period)
    m.update({'method': method, 'W': W, 'chain': chain, 'tag': tag,
              'impl_s': time.time() - t0, 'module': mod, 'runs': runs})
    return m


def main():
    with open(sys.argv[1]) as fh:
        matrix = json.load(fh)
    outpath = sys.argv[2]
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 6
    done = []
    if os.path.exists(outpath):
        with open(outpath) as fh:
            done = json.load(fh)
    with ProcessPoolExecutor(max_workers=workers) as ex:
        futs = {ex.submit(_one, pt): pt for pt in matrix}
        for f in as_completed(futs):
            m = f.result()
            if 'error' in m:
                print('ERR %s W=%s %s: %s' % (m.get('method'), m.get('W'),
                                              m.get('part'),
                                              m['error'][-300:]), flush=True)
            else:
                print('OK  %-12s W=%-3d %-22s lut=%-5d slice=%-5d cpd=%.2f'
                      % (m['method'] + m.get('tag', ''), m['W'], m['part'],
                         m['lut'], m['slice_logic'], 1000.0 / m['fmax_mhz']),
                      flush=True)
            done.append(m)
            with open(outpath, 'w') as fh:
                json.dump(done, fh, indent=2)
    print('wrote', outpath)


if __name__ == '__main__':
    main()
