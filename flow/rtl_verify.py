"""RTL-level verification of an emitted multiplier with Vivado's simulator.

The Python netlist simulator checks the model; this checks the Verilog that
was actually written, including the LUT INIT packing and the CARRY4/CARRY8
wiring.
"""

import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
XVLOG = os.environ.get('XVLOG', 'xvlog')
XELAB = os.environ.get('XELAB', 'xelab')
XSIM = os.environ.get('XSIM', 'xsim')
# the unisim primitives need Vivado's glbl module; $XILINX_VIVADO is set by
# Vivado's settings script
GLBL = os.environ.get('GLBL', os.path.join(os.environ.get('XILINX_VIVADO', ''),
                                           'data', 'verilog', 'src', 'glbl.v'))


TB = """
`timescale 1ns/1ps
module tb;
  localparam integer WA = %(WA)d, WB = %(WB)d;
  reg  [WA-1:0] a; reg [WB-1:0] b;
  wire [WA+WB-1:0] r;
  integer i, errors; reg [63:0] lfsr;
  %(MOD)s dut (.a(a), .b(b), .r(r));
  initial begin
    errors = 0; lfsr = 64'h1234_5678_9abc_def1;
    if (%(EXH)d) begin
      for (i = 0; i < (1<<(WA+WB)); i = i + 1) begin
        a = i[WA-1:0]; b = i[WA+WB-1:WA];
        #1;
        if (r !== a * b) begin
          errors = errors + 1;
          if (errors < 5) $display("MISMATCH a=%%0d b=%%0d got=%%0d want=%%0d",
                                   a, b, r, a * b);
        end
      end
    end else begin
      for (i = 0; i < %(NVEC)d; i = i + 1) begin
        lfsr = {lfsr[62:0], lfsr[63]^lfsr[62]^lfsr[60]^lfsr[59]};
        a = lfsr[WA-1:0]; b = lfsr[63-:WB];
        #1;
        if (r !== a * b) begin
          errors = errors + 1;
          if (errors < 5) $display("MISMATCH a=%%0d b=%%0d got=%%0d want=%%0d",
                                   a, b, r, a * b);
        end
      end
      a = 0; b = 0; #1; if (r !== 0) errors = errors + 1;
      a = {WA{1'b1}}; b = {WB{1'b1}}; #1;
      if (r !== a * b) errors = errors + 1;
    end
    $display("SF_VERIFY %%s errors=%%0d", "%(MOD)s", errors);
    $finish;
  end
endmodule
"""


def verify(src, module, Wa, Wb, nvec=200000, workdir=None):
    exhaustive = 1 if Wa + Wb <= 16 else 0
    workdir = workdir or os.path.join(SF, 'runs', 'sim_' + module)
    os.makedirs(workdir, exist_ok=True)
    tb = os.path.join(workdir, 'tb.v')
    with open(tb, 'w') as fh:
        fh.write(TB % dict(WA=Wa, WB=Wb, MOD=module, EXH=exhaustive,
                           NVEC=nvec))

    def run(cmd):
        return subprocess.run(cmd, cwd=workdir, stdin=subprocess.DEVNULL,
                              capture_output=True, text=True,
                              errors='replace', shell=False)

    r1 = run([XVLOG, os.path.abspath(src), tb, GLBL])
    if r1.returncode != 0:
        return False, r1.stdout[-1500:]
    # the emitted netlists carry no `timescale, the testbench does
    r2 = run([XELAB, '-debug', 'off', '--timescale', '1ns/1ps',
              '-L', 'unisims_ver', '-L', 'unisim',
              '--snapshot', 'tbsnap', 'tb', 'glbl'])
    if r2.returncode != 0:
        return False, r2.stdout[-1500:]
    r3 = run([XSIM, 'tbsnap', '-runall'])
    out = r3.stdout
    for line in out.splitlines():
        if line.startswith('SF_VERIFY'):
            return ('errors=0' in line), line
    return False, out[-1500:]


if __name__ == '__main__':
    src, module, Wa = sys.argv[1], sys.argv[2], int(sys.argv[3])
    Wb = int(sys.argv[4]) if len(sys.argv) > 4 else Wa
    ok, msg = verify(src, module, Wa, Wb)
    print('PASS' if ok else 'FAIL', msg)
