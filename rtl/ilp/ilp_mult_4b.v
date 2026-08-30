// =====================================================
// ILP-Driven FPGA Multiplier  (auto-generated)
// Wa = 4 bits, Wb = 4 bits, S = 2 CT steps
// CT compressors used:
//   p1    :   1   (1; 1OIP+2IGP-3:2)
//   p2    :   1   (2; 2OIP+1IGP-3:2)
//   p3    :   1   (3; 3OIP-FA   (LUT4/5))
//   p4    :   1   (4; 2OIP-HA   (LUT8))
// =====================================================
module ilp_mult_4b (
  input  [3:0] a,
  input  [3:0] b,
  output [7:0] r
);

  // ---- LOP : 4 LUT6_2 (paper Fig.4) ----
  wire C1, C0;
  LUT6_2 #(.INIT(64'h6AC06AC088888888)) u_lop_f0 (
    .O6(r[1]), .O5(r[0]),
    .I0(a[0]), .I1(b[0]), .I2(a[1]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h156AEA6ABFC040C0)) u_lop_f1 (
    .O6(r[2]), .O5(),
    .I0(a[0]), .I1(b[1]), .I2(a[1]), .I3(b[0]),
    .I4(a[2]), .I5(b[2]));
  LUT6_2 #(.INIT(64'h6A808080C0008000)) u_lop_f2 (
    .O6(C1), .O5(),
    .I0(a[0]), .I1(b[1]), .I2(a[1]), .I3(b[0]),
    .I4(a[2]), .I5(b[2]));
  LUT6_2 #(.INIT(64'h8000000000000000)) u_lop_f3 (
    .O6(C0), .O5(),
    .I0(a[0]), .I1(b[1]), .I2(a[1]), .I3(b[0]),
    .I4(a[2]), .I5(b[2]));

  // ---- CT : ILP-optimized compressor tree ----
  wire w_s0_c3_n0_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c3_n0_l0 (
    .O(w_s0_c3_n0_l0),
    .I0(a[3]), .I1(b[0]), .I2(a[2]), .I3(b[1]),
    .I4(a[1]), .I5(b[2]));
  wire w_s0_c3_n0_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c3_n0_l1 (
    .O(w_s0_c3_n0_l1),
    .I0(a[3]), .I1(b[0]), .I2(a[2]), .I3(b[1]),
    .I4(a[1]), .I5(b[2]));
  wire w_s0_c4_n1_l0_o5, w_s0_c4_n1_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c4_n1_l0 (
    .O5(w_s0_c4_n1_l0_o5), .O6(w_s0_c4_n1_l0_o6),
    .I0(a[3]), .I1(b[1]), .I2(a[2]), .I3(b[2]),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c4_n2_l0_o5, w_s1_c4_n2_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c4_n2_l0 (
    .O5(w_s1_c4_n2_l0_o5), .O6(w_s1_c4_n2_l0_o6),
    .I0(a[1]), .I1(b[3]), .I2(w_s0_c3_n0_l1), .I3(w_s0_c4_n1_l0_o5),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c5_n3_l0_o5, w_s1_c5_n3_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c5_n3_l0 (
    .O5(w_s1_c5_n3_l0_o5), .O6(w_s1_c5_n3_l0_o6),
    .I0(a[3]), .I1(b[2]), .I2(a[2]), .I3(b[3]),
    .I4(w_s0_c4_n1_l0_o6), .I5(1'b1));

  // ---- CLA : LUT6_2 (P/G) + CARRY4 chain ----
  wire [3:0] cla_p, cla_g;
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_0 (
    .O5(cla_g[0]), .O6(cla_p[0]),
    .I0(a[0]), .I1(b[3]), .I2(w_s0_c3_n0_l0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_1 (
    .O5(cla_g[1]), .O6(cla_p[1]),
    .I0(w_s1_c4_n2_l0_o5), .I1(C0), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_2 (
    .O5(cla_g[2]), .O6(cla_p[2]),
    .I0(w_s1_c4_n2_l0_o6), .I1(w_s1_c5_n3_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_3 (
    .O5(cla_g[3]), .O6(cla_p[3]),
    .I0(a[3]), .I1(b[3]), .I2(w_s1_c5_n3_l0_o6), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  wire [3:0] cy_co_0, cy_o_0;
  CARRY4 u_cy_0 (
    .CO(cy_co_0), .O(cy_o_0),
    .CI(1'b0), .CYINIT(C1),
    .DI(cla_g[3:0]), .S(cla_p[3:0]));
  assign r[3] = cy_o_0[0];
  assign r[4] = cy_o_0[1];
  assign r[5] = cy_o_0[2];
  assign r[6] = cy_o_0[3];
  assign r[7] = cy_co_0[3];

endmodule
