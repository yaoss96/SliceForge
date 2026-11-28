"""Vivado benchmarking harness: wrapper generation, batch invocation, metrics."""
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)                       # .../sliceforge
PROJ = os.path.dirname(ROOT)                       # .../SliceForge
VIVADO = os.environ.get("VIVADO", "vivado")
TCL = os.path.join(HERE, 'vivado_run.tcl')
DEFAULT_PART = 'xc7vx330tffg1157-3'


def make_wrapper(path, top, dut, wa, wb, ports, chain=1, wp=None):
    """Registered wrapper around `chain` cascaded copies of `dut`.

    ports: (a_name, b_name, p_name) of the DUT.
    Cascading avoids any output reduction logic: instance i+1 is fed from
    registered slices of instance i's product, so every copy sees distinct
    data, nothing is shared, and the harness costs only flip-flops.
    """
    pa, pb, pp = ports
    wp = wp or (wa + wb)
    L = []
    L.append('// auto-generated benchmark wrapper')
    L.append('module %s (input wire clk,' % top)
    L.append('  input  wire [%d:0] a_i,' % (wa - 1))
    L.append('  input  wire [%d:0] b_i,' % (wb - 1))
    L.append('  output reg  [%d:0] p_o);' % (wp - 1))
    L.append('  wire [%d:0] p_w [0:%d];' % (wp - 1, chain - 1))
    L.append('  reg  [%d:0] a_r [0:%d];' % (wa - 1, chain - 1))
    L.append('  reg  [%d:0] b_r [0:%d];' % (wb - 1, chain - 1))
    L.append('  integer k;')
    L.append('  always @(posedge clk) begin')
    L.append('    a_r[0] <= a_i;')
    L.append('    b_r[0] <= b_i;')
    for i in range(1, chain):
        # distinct, cheap re-seeding of each stage from the previous product
        L.append('    a_r[%d] <= p_w[%d][%d:0];' % (i, i - 1, wa - 1))
        L.append('    b_r[%d] <= p_w[%d][%d:%d];' % (i, i - 1, wp - 1, wp - wb))
    L.append('    p_o <= p_w[%d];' % (chain - 1))
    L.append('  end')
    for i in range(chain):
        L.append('  %s u_dut_%d (.%s(a_r[%d]), .%s(b_r[%d]), .%s(p_w[%d]));'
                 % (dut, i, pa, i, pb, i, pp, i))
    L.append('endmodule')
    with open(path, 'w') as fh:
        fh.write('\n'.join(L) + '\n')
    return path


def run_vivado(run_dir, top, srcs, period=6.0, part=DEFAULT_PART,
               log_name='vivado.log', run_idx=0):
    os.makedirs(run_dir, exist_ok=True)
    cmd = [VIVADO, '-mode', 'batch', '-nojournal',
           '-log', os.path.join(run_dir, log_name),
           '-source', TCL, '-tclargs', run_dir, top, part, str(period),
           str(run_idx)] + list(srcs)
    # Vivado dies after elaboration when it inherits a non-console stdin
    res = subprocess.run(cmd, cwd=run_dir, stdin=subprocess.DEVNULL,
                         capture_output=True, text=True, errors='replace')
    mpath = os.path.join(run_dir, 'metrics.json')
    if not os.path.exists(mpath):
        tail = (res.stdout or '')[-4000:]
        raise RuntimeError('Vivado failed for %s\n%s' % (top, tail))
    with open(mpath) as fh:
        return json.load(fh)


def median(v):
    v = sorted(v)
    n = len(v)
    return v[n // 2] if n % 2 else 0.5 * (v[n // 2 - 1] + v[n // 2])


def run_multi(run_dir, top, srcs, part=DEFAULT_PART, start_period=12.0,
              runs=3):
    """`runs` independent implementations of the same netlist.

    Area is reported as the median occupied-slice count over the runs and
    frequency as the median achieved F_max, so that neither number rests on a
    single lucky placement.  Every design sees the same directive sequence.
    """
    out = None
    slices, fmaxes, luts = [], [], []
    for i in range(runs):
        m = run_two_pass(run_dir + ('_r%d' % i), top, srcs, part=part,
                         start_period=start_period, run_idx=i)
        slices.append(m['slice_logic'])
        fmaxes.append(m['fmax_mhz'])
        luts.append(m['lut'])
        if out is None:
            out = dict(m)
    out['slice_logic'] = int(median(slices))
    out['fmax_mhz'] = median(fmaxes)
    out['lut'] = int(median(luts))
    out['runs'] = runs
    out['slice_runs'] = slices
    out['fmax_runs'] = [round(f, 1) for f in fmaxes]
    return out


def run_two_pass(run_dir, top, srcs, part=DEFAULT_PART, start_period=12.0,
                 run_idx=0):
    """Two implementations of the same netlist.

    The first runs with a deliberately loose period: with no timing pressure
    the placer packs as densely as it cares to, which is the honest reading of
    a design's area.  The second re-closes at the period the first achieved
    and supplies the frequency figure.
    """
    m1 = run_vivado(run_dir + '_relaxed', top, srcs, period=start_period,
                    part=part, run_idx=run_idx)
    t2 = max(0.6, round(1000.0 / m1['fmax_mhz'], 2))
    m2 = run_vivado(run_dir, top, srcs, period=t2, part=part, run_idx=run_idx)
    out = dict(m1)                                  # area from the loose pass
    out['fmax_mhz'] = max(m1['fmax_mhz'], m2['fmax_mhz'])
    out['fmax_relaxed_mhz'] = m1['fmax_mhz']
    out['fmax_tight_mhz'] = m2['fmax_mhz']
    out['tight_period_ns'] = t2
    out['logic_levels'] = m2['logic_levels']
    out['slice_logic_tight'] = m2['slice_logic']
    return out
