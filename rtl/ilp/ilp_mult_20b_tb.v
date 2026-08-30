// Testbench for ilp_mult_20b (auto-generated)
`timescale 1ns/1ps
module tb_ilp_mult_20b;
  reg  [19:0] a;
  reg  [19:0] b;
  wire [39:0] r;
  reg  [39:0] exp;
  integer errors = 0, total = 0, i, ai, bi;
  ilp_mult_20b dut(.a(a), .b(b), .r(r));
  initial begin
    for (i = 0; i < 20000; i = i + 1) begin
      a = $random; b = $random; #1; total = total + 1;
      exp = { {20{1'b0}}, a } * { {20{1'b0}}, b };
      if (r !== exp) begin
        errors = errors + 1;
        $display("FAIL a=%0d b=%0d r=%0d exp=%0d", a, b, r, exp);
      end end
    $display("TB DONE  Wa=20 Wb=20  total=%0d  errors=%0d", total, errors);
    $finish;
  end
endmodule
