"""Run the SliceForge experiment matrix and collect metrics."""

import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bench                                                     # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)                   # .../sliceforge
PROJ = os.path.dirname(SF)                   # .../SliceForge
BW = os.path.join(PROJ, 'BW[14]', 'repository', 'unsgined', 'accurate')
SM = os.path.join(PROJ, 'SMApproxLib[30]', 'Main', 'VHDL codes')
RTL = os.path.join(SF, 'rtl')
RUNS = os.path.join(SF, 'runs')
RES = os.path.join(SF, 'results')


def abspaths(*p):
    return [os.path.abspath(x) for x in p]


def design_sources(method, W):
    """(module, sources, dut ports) for one design point."""
    if method.startswith('sf'):
        mod = '%s_mult_%dx%d' % (method, W, W)
        return mod, abspaths(os.path.join(RTL, method, mod + '.v')),             ('a', 'b', 'r')
    if method in ('vivado_area', 'vivado_speed'):
        # Vivado Multiplier LogiCORE, LUT-only construction, combinational
        goal = 'Area' if method == 'vivado_area' else 'Speed'
        mod = 'mult_ip_%s_%d' % (goal, W)
        return (mod, abspaths(os.path.join(RTL, 'ip', mod, mod + '.xci')),
                ('A', 'B', 'P'))
    if method == 'ilp':
        mod = 'ilp_mult_%db' % W
        return mod, abspaths(os.path.join(RTL, 'ilp', mod + '.v')), ('a', 'b', 'r')
    if method == 'bw':
        path = os.path.join(RTL, 'bw', 'bw_goal_%d.vhd' % W)
        ent = 'goal'
        with open(path, errors='ignore') as fh:
            for line in fh:
                low = line.strip().lower()
                if low.startswith('entity '):
                    ent = low.split()[1]
                    break
        return ent, abspaths(path), ('a', 'b', 'prod')
    if method == 'sm':
        base = os.path.join(RTL, 'baseline')
        if W == 4:
            return ('mult_accurate',
                    abspaths(os.path.join(base, 'mult_accurate.vhd')),
                    ('a', 'b', 'prod'))
        # the 16-bit point is composed from the library's own 8x8 blocks
        files = ['sm_mult_%d.vhd' % W]
        if W > 8:
            files.append('sm_mult_8.vhd')
        files += ['mult_accurate.vhd', 'adder_acc.vhd']
        return ('sm_mult_%d' % W,
                abspaths(*[os.path.join(base, f) for f in files]),
                ('a', 'b', 'prod'))
    raise KeyError(method)


def run_point(method, W, chain=1, period=None, two_pass=True, tag='',
              runs=1):
    mod, srcs, ports = design_sources(method, W)
    name = '%s_%d%s' % (method, W, tag)
    wdir = os.path.join(RUNS, name)
    os.makedirs(wdir, exist_ok=True)
    wrap = os.path.join(wdir, 'wrap.v')
    bench.make_wrapper(wrap, 'top', mod, W, W, ports, chain=chain)
    allsrc = srcs + [os.path.abspath(wrap)]
    period = period or (12.0 if W <= 16 else 20.0)
    t0 = time.time()
    if runs > 1:
        m = bench.run_multi(wdir, 'top', allsrc, start_period=period, runs=runs)
    elif two_pass:
        m = bench.run_two_pass(wdir, 'top', allsrc, start_period=period)
    else:
        m = bench.run_vivado(wdir, 'top', allsrc, period=period)
    m.update({'method': method, 'W': W, 'chain': chain,
              'impl_s': time.time() - t0, 'module': mod, 'runs': runs})
    return m


def main():
    matrix = json.loads(sys.argv[1]) if len(sys.argv) > 1 else None
    if matrix is None:
        matrix = [{'method': m, 'W': w}
                  for w in (4, 8, 12, 16) for m in ('sf', 'ilp', 'bw', 'sm')]
    out = []
    outpath = os.path.join(RES, sys.argv[2] if len(sys.argv) > 2
                           else 'single.json')
    os.makedirs(RES, exist_ok=True)
    for pt in matrix:
        try:
            m = run_point(**pt)
            print('OK  %-10s W=%-3d lut=%-5d carry=%-4d slice=%-5d fmax=%.1f'
                  % (m['method'], m['W'], m['lut'], m['carry4'],
                     m['slice_logic'], m['fmax_mhz']), flush=True)
        except Exception as exc:
            m = dict(pt)
            m['error'] = str(exc)[-400:]
            print('ERR %s %s' % (pt, m['error']), flush=True)
        out.append(m)
        with open(outpath, 'w') as fh:
            json.dump(out, fh, indent=2)
    print('wrote', outpath)


if __name__ == '__main__':
    main()
