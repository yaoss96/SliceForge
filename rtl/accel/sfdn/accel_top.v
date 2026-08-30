// Benchmark wrapper for the DNNWeaver2 systolic array.
// Operands and control come from a long shift register so that no two PEs see
// the same data and nothing is optimised away; the wide output is folded into
// a signature register to keep the pin count sane.
`timescale 1ns/1ps
module accel_top #(
  parameter integer ARRAY_N = 8,
  parameter integer ARRAY_M = 8,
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
