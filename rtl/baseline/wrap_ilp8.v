// auto-generated benchmark wrapper
module top (input wire clk,
  input  wire [7:0] a_i,
  input  wire [7:0] b_i,
  output reg  [15:0] p_o);
  wire [15:0] p_w [0:0];
  reg  [7:0] a_r [0:0];
  reg  [7:0] b_r [0:0];
  integer k;
  always @(posedge clk) begin
    a_r[0] <= a_i;
    b_r[0] <= b_i;
    p_o <= p_w[0];
  end
  ilp_mult_8b u_dut_0 (.a(a_r[0]), .b(b_r[0]), .r(p_w[0]));
endmodule
