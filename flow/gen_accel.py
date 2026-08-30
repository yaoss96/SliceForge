"""Drop each multiplier library into an open-source CNN accelerator.

The host design is the systolic array of DNNWeaver2 (Sharma et al., MICRO
2016), whose PE reads `assign mult_out = _a * _b`.  We keep the array, the
PE's accumulator and the forwarding network exactly as published and replace
only that one line with an instantiation of the multiplier under test, which
makes the comparison a drop-in substitution rather than a re-implementation.

The array is configured for unsigned 8-bit operands -- the quantised-inference
case every library under comparison supports.
"""

import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SF = os.path.dirname(HERE)
DNNW = os.environ.get('DNNW',
                       os.path.join(SF, 'third_party', 'dnnweaver2'))
SRC = os.path.join(DNNW, 'hardware', 'rtl')
OUT = os.path.join(SF, 'rtl', 'accel')

BASE_FILES = ['systolic_array.v', 'register_sync.v', 'signed_adder.v']

# method -> (module, port names, extra sources)
MULTS = {
    'star': (None, None, []),                       # Vivado's own inference
    'ilp': ('ilp_mult_8b', ('a', 'b', 'r'), ['rtl/ilp/ilp_mult_8b.v']),
    'bw': ('goal', ('a', 'b', 'prod'), ['rtl/bw/bw_goal_8.vhd']),
    'sm': ('sm_mult_8', ('a', 'b', 'prod'),
           ['rtl/baseline/sm_mult_8.vhd', 'rtl/baseline/mult_accurate.vhd',
            'rtl/baseline/adder_acc.vhd']),
    'sfd': ('sfd_mult_8x8', ('a', 'b', 'r'), ['rtl/sfd/sfd_mult_8x8.v']),
    'sff': ('sff_mult_8x8', ('a', 'b', 'r'), ['rtl/sff/sff_mult_8x8.v']),
    'sfdn': ('sfd_norloc_mult_8x8', ('a', 'b', 'r'),
             ['rtl/sfd_norloc/sfd_norloc_mult_8x8.v']),
    'sffn': ('sff_norloc_mult_8x8', ('a', 'b', 'r'),
             ['rtl/sff_norloc/sff_norloc_mult_8x8.v']),
}

PE_ORIG = 'assign mult_out = _a * _b;'


def make_pe(method, path):
    """Emit the PE with its multiply replaced (or left to the tool)."""
    src = open(os.path.join(SRC, 'pe.v')).read()
    assert PE_ORIG in src, 'DNNWeaver PE multiply line not found'
    mod, ports, _ = MULTS[method]
    if mod is None:
        rep = ('assign mult_out = a * b;   // unsigned, tool-inferred')
    else:
        pa, pb, pr = ports
        rep = ('wire [MULT_OUT_WIDTH-1:0] _mo;\n'
               '  %s u_mult (.%s(a), .%s(b), .%s(_mo));\n'
               '  assign mult_out = _mo;' % (mod, pa, pb, pr))
    src = src.replace(PE_ORIG, rep, 1)
    src = src.replace('module pe #(', 'module pe #(   // multiplier swapped\n')
    open(path, 'w').write(src)


TOP = r"""// Benchmark wrapper for the DNNWeaver2 systolic array.
// Operands and control come from a long shift register so that no two PEs see
// the same data and nothing is optimised away; the wide output is folded into
// a signature register to keep the pin count sane.
`timescale 1ns/1ps
module accel_top #(
  parameter integer ARRAY_N = %(N)d,
  parameter integer ARRAY_M = %(M)d,
  parameter integer ACT_WIDTH = 8,
  parameter integer WGT_WIDTH = 8,
  parameter integer BIAS_WIDTH = 32,
  parameter integer ACC_WIDTH = 48,
  parameter integer OBUF_ADDR_WIDTH = 16,
  parameter integer BBUF_ADDR_WIDTH = 16
) (
  input  wire        clk,
  input  wire        reset,
  input  wire        seed,
  output reg  [31:0] sig
);
  localparam integer IBUF_W = ARRAY_N * ACT_WIDTH;
  localparam integer WBUF_W = ARRAY_N * ARRAY_M * WGT_WIDTH;
  localparam integer BBUF_W = ARRAY_M * BIAS_WIDTH;
  localparam integer OUT_W  = ARRAY_M * ACC_WIDTH;
  localparam integer SRW    = IBUF_W + WBUF_W;

  reg [SRW-1:0] sr;
  always @(posedge clk) begin
    if (reset) sr <= {SRW{1'b0}} | seed;
    else       sr <= {sr[SRW-2:0], sr[SRW-1] ^ sr[SRW-3] ^ sr[SRW-7] ^ seed};
  end

  reg [OBUF_ADDR_WIDTH-1:0] waddr, raddr;
  reg wreq, breq, aclr;
  always @(posedge clk) begin
    waddr <= waddr + 1'b1;
    raddr <= raddr + 1'b1;
    wreq  <= sr[0];
    breq  <= sr[1];
    aclr  <= sr[2];
  end

  wire [OUT_W-1:0] obuf_write_data;
  wire sys_bias_read_req, sys_obuf_read_req, sys_obuf_write_req;
  wire [BBUF_ADDR_WIDTH-1:0] sys_bias_read_addr;
  wire [OBUF_ADDR_WIDTH-1:0] sys_obuf_read_addr, sys_obuf_write_addr;

  systolic_array #(
    .ARRAY_N(ARRAY_N), .ARRAY_M(ARRAY_M),
    .ACT_WIDTH(ACT_WIDTH), .WGT_WIDTH(WGT_WIDTH),
    .BIAS_WIDTH(BIAS_WIDTH), .ACC_WIDTH(ACC_WIDTH),
    .OBUF_ADDR_WIDTH(OBUF_ADDR_WIDTH), .BBUF_ADDR_WIDTH(BBUF_ADDR_WIDTH)
  ) u_sys (
    .clk(clk), .reset(reset), .acc_clear(aclr),
    .ibuf_read_data(sr[IBUF_W-1:0]),
    .sys_bias_read_req(sys_bias_read_req),
    .sys_bias_read_addr(sys_bias_read_addr),
    .bias_read_req(breq), .bias_read_addr(raddr[BBUF_ADDR_WIDTH-1:0]),
    .bbuf_read_data({(BBUF_W/32){sr[31:0]}}),
    .bias_prev_sw(sr[3]),
    .wbuf_read_data(sr[SRW-1:IBUF_W]),
    .obuf_read_data({(OUT_W/32){sr[63:32]}}),
    .obuf_read_addr(raddr),
    .sys_obuf_read_req(sys_obuf_read_req),
    .sys_obuf_read_addr(sys_obuf_read_addr),
    .obuf_write_req(wreq),
    .obuf_write_data(obuf_write_data),
    .obuf_write_addr(waddr),
    .sys_obuf_write_req(sys_obuf_write_req),
    .sys_obuf_write_addr(sys_obuf_write_addr)
  );

  integer k;
  reg [31:0] fold;
  always @(*) begin
    fold = 32'd0;
    for (k = 0; k < OUT_W/32; k = k + 1)
      fold = fold ^ obuf_write_data[k*32 +: 32];
  end
  always @(posedge clk)
    sig <= fold ^ {sys_obuf_write_addr, sys_obuf_read_addr}
               ^ {14'd0, sys_bias_read_req, sys_obuf_read_req,
                  sys_bias_read_addr};
endmodule
"""


def build(method, N=8, M=8):
    d = os.path.join(OUT, method)
    os.makedirs(d, exist_ok=True)
    for f in BASE_FILES:
        shutil.copy(os.path.join(SRC, f), os.path.join(d, f))
    make_pe(method, os.path.join(d, 'pe.v'))
    open(os.path.join(d, 'accel_top.v'), 'w').write(TOP % dict(N=N, M=M))
    srcs = [os.path.join(d, f) for f in BASE_FILES + ['pe.v', 'accel_top.v']]
    srcs += [os.path.join(SF, p) for p in MULTS[method][2]]
    return srcs


if __name__ == '__main__':
    for m in (sys.argv[1:] or list(MULTS)):
        print(m, len(build(m)), 'sources')
