// =====================================================
// ILP-Driven FPGA Multiplier  (auto-generated)
// Wa = 8 bits, Wb = 8 bits, S = 3 CT steps
// CT compressors used:
//   p1    :   4   (1; 1OIP+2IGP-3:2)
//   p2    :   7   (2; 2OIP+1IGP-3:2)
//   p3    :   9   (3; 3OIP-FA   (LUT4/5))
//   p4    :   5   (4; 2OIP-HA   (LUT8))
//   p11   :   2   (11; 3IGP_c+2IGP_n-7:3)
//   cI    :   1   (Table II Type I; LUT-Carry-I  (chain head; 4 IGP))
//   cII   :   4   (Table II Type II; LUT-Carry-II (chain body; 3 IGP))
//   cIII  :   1   (Table II Type III; LUT-Carry-III(chain tail; 3 IGP))
// =====================================================
module ilp_mult_8b (
  input  [7:0] a,
  input  [7:0] b,
  output [15:0] r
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
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s0_c4_n1_l0 (
    .O5(w_s0_c4_n1_l0_o5), .O6(w_s0_c4_n1_l0_o6),
    .I0(a[4]), .I1(b[0]), .I2(a[3]), .I3(b[1]),
    .I4(C0), .I5(1'b1));
  wire w_s0_c4_n2_l0_o5, w_s0_c4_n2_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c4_n2_l0 (
    .O5(w_s0_c4_n2_l0_o5), .O6(w_s0_c4_n2_l0_o6),
    .I0(a[2]), .I1(b[2]), .I2(a[1]), .I3(b[3]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c5_n3_l0_o5, w_s0_c5_n3_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c5_n3_l0 (
    .O5(w_s0_c5_n3_l0_o5), .O6(w_s0_c5_n3_l0_o6),
    .I0(a[5]), .I1(b[0]), .I2(a[4]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c5_n4_l0_o5, w_s0_c5_n4_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c5_n4_l0 (
    .O5(w_s0_c5_n4_l0_o5), .O6(w_s0_c5_n4_l0_o6),
    .I0(a[3]), .I1(b[2]), .I2(a[2]), .I3(b[3]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c6_n5_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c6_n5_l0 (
    .O(w_s0_c6_n5_l0),
    .I0(a[6]), .I1(b[0]), .I2(a[5]), .I3(b[1]),
    .I4(a[4]), .I5(b[2]));
  wire w_s0_c6_n5_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c6_n5_l1 (
    .O(w_s0_c6_n5_l1),
    .I0(a[6]), .I1(b[0]), .I2(a[5]), .I3(b[1]),
    .I4(a[4]), .I5(b[2]));
  wire w_s0_c6_n6_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c6_n6_l0 (
    .O(w_s0_c6_n6_l0),
    .I0(a[3]), .I1(b[3]), .I2(a[2]), .I3(b[4]),
    .I4(a[1]), .I5(b[5]));
  wire w_s0_c6_n6_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c6_n6_l1 (
    .O(w_s0_c6_n6_l1),
    .I0(a[3]), .I1(b[3]), .I2(a[2]), .I3(b[4]),
    .I4(a[1]), .I5(b[5]));
  wire w_s0_c7_n7_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c7_n7_l0 (
    .O(w_s0_c7_n7_l0),
    .I0(a[7]), .I1(b[0]), .I2(a[6]), .I3(b[1]),
    .I4(a[5]), .I5(b[2]));
  wire w_s0_c7_n7_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c7_n7_l1 (
    .O(w_s0_c7_n7_l1),
    .I0(a[7]), .I1(b[0]), .I2(a[6]), .I3(b[1]),
    .I4(a[5]), .I5(b[2]));
  wire w_s0_c7_n8_l0_o5, w_s0_c7_n8_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c7_n8_l0 (
    .O5(w_s0_c7_n8_l0_o5), .O6(w_s0_c7_n8_l0_o6),
    .I0(a[4]), .I1(b[3]), .I2(a[3]), .I3(b[4]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c8_n9_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c8_n9_l0 (
    .O(w_s0_c8_n9_l0),
    .I0(a[7]), .I1(b[1]), .I2(a[6]), .I3(b[2]),
    .I4(a[5]), .I5(b[3]));
  wire w_s0_c8_n9_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c8_n9_l1 (
    .O(w_s0_c8_n9_l1),
    .I0(a[7]), .I1(b[1]), .I2(a[6]), .I3(b[2]),
    .I4(a[5]), .I5(b[3]));
  wire w_s0_c8_n10_l0_o5, w_s0_c8_n10_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c8_n10_l0 (
    .O5(w_s0_c8_n10_l0_o5), .O6(w_s0_c8_n10_l0_o6),
    .I0(a[4]), .I1(b[4]), .I2(a[3]), .I3(b[5]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c9_n11_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c9_n11_l0 (
    .O(w_s0_c9_n11_l0),
    .I0(a[7]), .I1(b[2]), .I2(a[6]), .I3(b[3]),
    .I4(a[5]), .I5(b[4]));
  wire w_s0_c9_n11_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c9_n11_l1 (
    .O(w_s0_c9_n11_l1),
    .I0(a[7]), .I1(b[2]), .I2(a[6]), .I3(b[3]),
    .I4(a[5]), .I5(b[4]));
  wire w_s0_c9_n12_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c9_n12_l0 (
    .O(w_s0_c9_n12_l0),
    .I0(a[4]), .I1(b[5]), .I2(a[3]), .I3(b[6]),
    .I4(a[2]), .I5(b[7]));
  wire w_s0_c9_n12_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c9_n12_l1 (
    .O(w_s0_c9_n12_l1),
    .I0(a[4]), .I1(b[5]), .I2(a[3]), .I3(b[6]),
    .I4(a[2]), .I5(b[7]));
  wire w_s0_c10_n13_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c10_n13_l0 (
    .O(w_s0_c10_n13_l0),
    .I0(a[7]), .I1(b[3]), .I2(a[6]), .I3(b[4]),
    .I4(a[5]), .I5(b[5]));
  wire w_s0_c10_n13_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c10_n13_l1 (
    .O(w_s0_c10_n13_l1),
    .I0(a[7]), .I1(b[3]), .I2(a[6]), .I3(b[4]),
    .I4(a[5]), .I5(b[5]));
  wire w_s0_c11_n14_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c11_n14_l0 (
    .O(w_s0_c11_n14_l0),
    .I0(a[7]), .I1(b[4]), .I2(a[6]), .I3(b[5]),
    .I4(a[5]), .I5(b[6]));
  wire w_s0_c11_n14_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c11_n14_l1 (
    .O(w_s0_c11_n14_l1),
    .I0(a[7]), .I1(b[4]), .I2(a[6]), .I3(b[5]),
    .I4(a[5]), .I5(b[6]));
  wire w_s1_c4_n15_l0_o5, w_s1_c4_n15_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c4_n15_l0 (
    .O5(w_s1_c4_n15_l0_o5), .O6(w_s1_c4_n15_l0_o6),
    .I0(a[0]), .I1(b[4]), .I2(w_s0_c3_n0_l1), .I3(w_s0_c4_n1_l0_o5),
    .I4(1'b0), .I5(1'b1));
  wire w_lc_s1_c5_n0_c5_maj, w_lc_s1_c5_n0_c5_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c5_lut (
    .O5(w_lc_s1_c5_n0_c5_maj), .O6(w_lc_s1_c5_n0_c5_par),
    .I0(w_s0_c4_n2_l0_o6), .I1(w_s0_c5_n3_l0_o5), .I2(w_s0_c5_n4_l0_o5), .I3(w_s0_c4_n1_l0_o6),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s1_c5_n0_c6_maj, w_lc_s1_c5_n0_c6_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c6_lut (
    .O5(w_lc_s1_c5_n0_c6_maj), .O6(w_lc_s1_c5_n0_c6_par),
    .I0(w_s0_c5_n3_l0_o6), .I1(w_s0_c5_n4_l0_o6), .I2(w_s0_c6_n5_l0), .I3(w_lc_s1_c5_n0_c5_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s1_c5_n0_c7_maj, w_lc_s1_c5_n0_c7_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c7_lut (
    .O5(w_lc_s1_c5_n0_c7_maj), .O6(w_lc_s1_c5_n0_c7_par),
    .I0(w_s0_c6_n5_l1), .I1(w_s0_c6_n6_l1), .I2(w_s0_c7_n7_l0), .I3(w_lc_s1_c5_n0_c6_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s1_c5_n0_c8_maj, w_lc_s1_c5_n0_c8_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c8_lut (
    .O5(w_lc_s1_c5_n0_c8_maj), .O6(w_lc_s1_c5_n0_c8_par),
    .I0(w_s0_c7_n7_l1), .I1(w_s0_c7_n8_l0_o6), .I2(w_s0_c8_n9_l0), .I3(w_lc_s1_c5_n0_c7_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s1_c5_n0_c9_maj, w_lc_s1_c5_n0_c9_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c9_lut (
    .O5(w_lc_s1_c5_n0_c9_maj), .O6(w_lc_s1_c5_n0_c9_par),
    .I0(w_s0_c8_n9_l1), .I1(w_s0_c8_n10_l0_o6), .I2(w_s0_c9_n11_l0), .I3(w_lc_s1_c5_n0_c8_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s1_c5_n0_c10_maj, w_lc_s1_c5_n0_c10_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s1_c5_n0_c10_lut (
    .O5(w_lc_s1_c5_n0_c10_maj), .O6(w_lc_s1_c5_n0_c10_par),
    .I0(w_s0_c9_n11_l1), .I1(w_s0_c9_n12_l1), .I2(w_s0_c10_n13_l0), .I3(w_lc_s1_c5_n0_c9_maj),
    .I4(1'b1), .I5(1'b1));
  wire [3:0] cy_co_lc_s1_c5_n0_0, cy_o_lc_s1_c5_n0_0;
  CARRY4 u_lc_s1_c5_n0_cy_0 (
    .CO(cy_co_lc_s1_c5_n0_0), .O(cy_o_lc_s1_c5_n0_0),
    .CI(1'b0), .CYINIT(1'b0),
    .DI({ w_lc_s1_c5_n0_c7_maj, w_lc_s1_c5_n0_c6_maj, w_lc_s1_c5_n0_c5_maj, w_s0_c4_n1_l0_o6 }), .S({ w_lc_s1_c5_n0_c8_par, w_lc_s1_c5_n0_c7_par, w_lc_s1_c5_n0_c6_par, w_lc_s1_c5_n0_c5_par }));
  wire w_lc_s1_c5_n0_c5_sum;
  assign w_lc_s1_c5_n0_c5_sum = cy_o_lc_s1_c5_n0_0[0];
  wire w_lc_s1_c5_n0_c6_sum;
  assign w_lc_s1_c5_n0_c6_sum = cy_o_lc_s1_c5_n0_0[1];
  wire w_lc_s1_c5_n0_c7_sum;
  assign w_lc_s1_c5_n0_c7_sum = cy_o_lc_s1_c5_n0_0[2];
  wire w_lc_s1_c5_n0_c8_sum;
  assign w_lc_s1_c5_n0_c8_sum = cy_o_lc_s1_c5_n0_0[3];
  wire [3:0] cy_co_lc_s1_c5_n0_1, cy_o_lc_s1_c5_n0_1;
  CARRY4 u_lc_s1_c5_n0_cy_1 (
    .CO(cy_co_lc_s1_c5_n0_1), .O(cy_o_lc_s1_c5_n0_1),
    .CI(cy_co_lc_s1_c5_n0_0[3]), .CYINIT(1'b0),
    .DI({ 1'b0, 1'b0, w_lc_s1_c5_n0_c9_maj, w_lc_s1_c5_n0_c8_maj }), .S({ 1'b0, 1'b0, w_lc_s1_c5_n0_c10_par, w_lc_s1_c5_n0_c9_par }));
  wire w_lc_s1_c5_n0_c9_sum;
  assign w_lc_s1_c5_n0_c9_sum = cy_o_lc_s1_c5_n0_1[0];
  wire w_lc_s1_c5_n0_c10_sum;
  assign w_lc_s1_c5_n0_c10_sum = cy_o_lc_s1_c5_n0_1[1];
  wire w_s1_c7_n16_l0_o5, w_s1_c7_n16_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c7_n16_l0 (
    .O5(w_s1_c7_n16_l0_o5), .O6(w_s1_c7_n16_l0_o6),
    .I0(a[2]), .I1(b[5]), .I2(a[1]), .I3(b[6]),
    .I4(w_s0_c7_n8_l0_o5), .I5(1'b1));
  wire w_s1_c8_n17_l0_o5, w_s1_c8_n17_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c8_n17_l0 (
    .O5(w_s1_c8_n17_l0_o5), .O6(w_s1_c8_n17_l0_o6),
    .I0(a[2]), .I1(b[6]), .I2(a[1]), .I3(b[7]),
    .I4(w_s0_c8_n10_l0_o5), .I5(1'b1));
  wire w_s1_c11_n18_l0_o5, w_s1_c11_n18_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c11_n18_l0 (
    .O5(w_s1_c11_n18_l0_o5), .O6(w_s1_c11_n18_l0_o6),
    .I0(a[4]), .I1(b[7]), .I2(w_s0_c10_n13_l1), .I3(w_s0_c11_n14_l0),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c12_n19_l0_o5, w_s1_c12_n19_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c12_n19_l0 (
    .O5(w_s1_c12_n19_l0_o5), .O6(w_s1_c12_n19_l0_o6),
    .I0(a[7]), .I1(b[5]), .I2(a[6]), .I3(b[6]),
    .I4(w_s0_c11_n14_l1), .I5(1'b1));
  wire w_s2_c5_n20_l0_o5, w_s2_c5_n20_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s2_c5_n20_l0 (
    .O5(w_s2_c5_n20_l0_o5), .O6(w_s2_c5_n20_l0_o6),
    .I0(a[1]), .I1(b[4]), .I2(a[0]), .I3(b[5]),
    .I4(w_s1_c4_n15_l0_o6), .I5(1'b1));
  wire w_s2_c6_n21_l0_o5, w_s2_c6_n21_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s2_c6_n21_l0 (
    .O5(w_s2_c6_n21_l0_o5), .O6(w_s2_c6_n21_l0_o6),
    .I0(a[0]), .I1(b[6]), .I2(w_lc_s1_c5_n0_c6_sum), .I3(w_s0_c6_n6_l0),
    .I4(1'b0), .I5(1'b1));
  wire w_s2_c7_n22_l0_o5, w_s2_c7_n22_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s2_c7_n22_l0 (
    .O5(w_s2_c7_n22_l0_o5), .O6(w_s2_c7_n22_l0_o6),
    .I0(a[0]), .I1(b[7]), .I2(w_lc_s1_c5_n0_c7_sum), .I3(w_s1_c7_n16_l0_o5),
    .I4(1'b0), .I5(1'b1));
  wire w_s2_c8_n23_l0_o5, w_s2_c8_n23_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s2_c8_n23_l0 (
    .O5(w_s2_c8_n23_l0_o5), .O6(w_s2_c8_n23_l0_o6),
    .I0(w_lc_s1_c5_n0_c8_sum), .I1(w_s1_c7_n16_l0_o6), .I2(w_s1_c8_n17_l0_o5), .I3(w_lc_s1_c5_n0_c9_sum),
    .I4(w_s1_c8_n17_l0_o6), .I5(1'b1));
  wire w_s2_c8_n23_l1_o5, w_s2_c8_n23_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s2_c8_n23_l1 (
    .O5(w_s2_c8_n23_l1_o5), .O6(w_s2_c8_n23_l1_o6),
    .I0(w_lc_s1_c5_n0_c8_sum), .I1(w_s1_c7_n16_l0_o6), .I2(w_s1_c8_n17_l0_o5), .I3(w_lc_s1_c5_n0_c9_sum),
    .I4(w_s1_c8_n17_l0_o6), .I5(1'b1));
  wire w_s2_c10_n24_l0_o5, w_s2_c10_n24_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s2_c10_n24_l0 (
    .O5(w_s2_c10_n24_l0_o5), .O6(w_s2_c10_n24_l0_o6),
    .I0(a[4]), .I1(b[6]), .I2(a[3]), .I3(b[7]),
    .I4(w_lc_s1_c5_n0_c10_sum), .I5(1'b1));
  wire w_s2_c11_n25_l0_o5, w_s2_c11_n25_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s2_c11_n25_l0 (
    .O5(w_s2_c11_n25_l0_o5), .O6(w_s2_c11_n25_l0_o6),
    .I0(cy_co_lc_s1_c5_n0_1[1]), .I1(w_lc_s1_c5_n0_c10_maj), .I2(w_s1_c11_n18_l0_o5), .I3(w_s1_c11_n18_l0_o6),
    .I4(w_s1_c12_n19_l0_o5), .I5(1'b1));
  wire w_s2_c11_n25_l1_o5, w_s2_c11_n25_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s2_c11_n25_l1 (
    .O5(w_s2_c11_n25_l1_o5), .O6(w_s2_c11_n25_l1_o6),
    .I0(cy_co_lc_s1_c5_n0_1[1]), .I1(w_lc_s1_c5_n0_c10_maj), .I2(w_s1_c11_n18_l0_o5), .I3(w_s1_c11_n18_l0_o6),
    .I4(w_s1_c12_n19_l0_o5), .I5(1'b1));
  wire w_s2_c13_n26_l0_o5, w_s2_c13_n26_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s2_c13_n26_l0 (
    .O5(w_s2_c13_n26_l0_o5), .O6(w_s2_c13_n26_l0_o6),
    .I0(a[7]), .I1(b[6]), .I2(a[6]), .I3(b[7]),
    .I4(w_s1_c12_n19_l0_o6), .I5(1'b1));

  // ---- CLA : LUT6_2 (P/G) + CARRY4 chain ----
  wire [11:0] cla_p, cla_g;
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_0 (
    .O5(cla_g[0]), .O6(cla_p[0]),
    .I0(a[0]), .I1(b[3]), .I2(w_s0_c3_n0_l0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_1 (
    .O5(cla_g[1]), .O6(cla_p[1]),
    .I0(w_s1_c4_n15_l0_o5), .I1(w_s0_c4_n2_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_2 (
    .O5(cla_g[2]), .O6(cla_p[2]),
    .I0(w_s2_c5_n20_l0_o5), .I1(w_lc_s1_c5_n0_c5_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_3 (
    .O5(cla_g[3]), .O6(cla_p[3]),
    .I0(w_s2_c5_n20_l0_o6), .I1(w_s2_c6_n21_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_4 (
    .O5(cla_g[4]), .O6(cla_p[4]),
    .I0(w_s2_c6_n21_l0_o6), .I1(w_s2_c7_n22_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_5 (
    .O5(cla_g[5]), .O6(cla_p[5]),
    .I0(w_s2_c7_n22_l0_o6), .I1(w_s2_c8_n23_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_6 (
    .O5(cla_g[6]), .O6(cla_p[6]),
    .I0(w_s2_c8_n23_l0_o6), .I1(w_s0_c9_n12_l0), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_7 (
    .O5(cla_g[7]), .O6(cla_p[7]),
    .I0(w_s2_c8_n23_l1_o5), .I1(w_s2_c10_n24_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_8 (
    .O5(cla_g[8]), .O6(cla_p[8]),
    .I0(w_s2_c10_n24_l0_o6), .I1(w_s2_c11_n25_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_9 (
    .O5(cla_g[9]), .O6(cla_p[9]),
    .I0(a[5]), .I1(b[7]), .I2(w_s2_c11_n25_l0_o6), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_10 (
    .O5(cla_g[10]), .O6(cla_p[10]),
    .I0(w_s2_c11_n25_l1_o5), .I1(w_s2_c13_n26_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_11 (
    .O5(cla_g[11]), .O6(cla_p[11]),
    .I0(a[7]), .I1(b[7]), .I2(w_s2_c13_n26_l0_o6), .I3(1'b0),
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
  wire [3:0] cy_co_1, cy_o_1;
  CARRY4 u_cy_1 (
    .CO(cy_co_1), .O(cy_o_1),
    .CI(cy_co_0[3]), .CYINIT(1'b0),
    .DI(cla_g[7:4]), .S(cla_p[7:4]));
  assign r[7] = cy_o_1[0];
  assign r[8] = cy_o_1[1];
  assign r[9] = cy_o_1[2];
  assign r[10] = cy_o_1[3];
  wire [3:0] cy_co_2, cy_o_2;
  CARRY4 u_cy_2 (
    .CO(cy_co_2), .O(cy_o_2),
    .CI(cy_co_1[3]), .CYINIT(1'b0),
    .DI(cla_g[11:8]), .S(cla_p[11:8]));
  assign r[11] = cy_o_2[0];
  assign r[12] = cy_o_2[1];
  assign r[13] = cy_o_2[2];
  assign r[14] = cy_o_2[3];
  assign r[15] = cy_co_2[3];

endmodule
