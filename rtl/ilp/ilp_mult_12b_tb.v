// Testbench for ilp_mult_12b (auto-generated)
`timescale 1ns/1ps
module tb_ilp_mult_12b;
  reg  [11:0] a;
  reg  [11:0] b;
  wire [23:0] r;
  reg  [23:0] exp;
  integer errors = 0, total = 0, i, ai, bi;
  ilp_mult_12b dut(.a(a), .b(b), .r(r));
  initial begin
    for (i = 0; i < 20000; i = i + 1) begin
      a = $random; b = $random; #1; total = total + 1;
      exp = { {12{1'b0}}, a } * { {12{1'b0}}, b };
      if (r !== exp) begin
        errors = errors + 1;
        $display("FAIL a=%0d b=%0d r=%0d exp=%0d", a, b, r, exp);
      end end
    $display("TB DONE  Wa=12 Wb=12  total=%0d  errors=%0d", total, errors);
    $finish;
  end
endmodule
