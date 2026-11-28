// =====================================================
// ILP-Driven FPGA Multiplier  (auto-generated)
// Wa = 16 bits, Wb = 16 bits, S = 4 CT steps
// CT compressors used:
//   p0    :   4   (0; 3IGP-FA)
//   p1    :  11   (1; 1OIP+2IGP-3:2)
//   p2    :  59   (2; 2OIP+1IGP-3:2)
//   p3    :  28   (3; 3OIP-FA   (LUT4/5))
//   p4    :  16   (4; 2OIP-HA   (LUT8))
//   p11   :   4   (11; 3IGP_c+2IGP_n-7:3)
//   cI    :   3   (Table II Type I; LUT-Carry-I  (chain head; 4 IGP))
//   cII   :  38   (Table II Type II; LUT-Carry-II (chain body; 3 IGP))
//   cIII  :   3   (Table II Type III; LUT-Carry-III(chain tail; 3 IGP))
// =====================================================
module ilp_mult_16b (
  input  [15:0] a,
  input  [15:0] b,
  output [31:0] r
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
  wire w_s0_c5_n3_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c5_n3_l0 (
    .O(w_s0_c5_n3_l0),
    .I0(a[5]), .I1(b[0]), .I2(a[4]), .I3(b[1]),
    .I4(a[3]), .I5(b[2]));
  wire w_s0_c5_n3_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c5_n3_l1 (
    .O(w_s0_c5_n3_l1),
    .I0(a[5]), .I1(b[0]), .I2(a[4]), .I3(b[1]),
    .I4(a[3]), .I5(b[2]));
  wire w_s0_c6_n4_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c6_n4_l0 (
    .O(w_s0_c6_n4_l0),
    .I0(a[6]), .I1(b[0]), .I2(a[5]), .I3(b[1]),
    .I4(a[4]), .I5(b[2]));
  wire w_s0_c6_n4_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c6_n4_l1 (
    .O(w_s0_c6_n4_l1),
    .I0(a[6]), .I1(b[0]), .I2(a[5]), .I3(b[1]),
    .I4(a[4]), .I5(b[2]));
  wire w_s0_c6_n5_l0_o5, w_s0_c6_n5_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c6_n5_l0 (
    .O5(w_s0_c6_n5_l0_o5), .O6(w_s0_c6_n5_l0_o6),
    .I0(a[3]), .I1(b[3]), .I2(a[2]), .I3(b[4]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c7_n6_l0_o5, w_s0_c7_n6_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c7_n6_l0 (
    .O5(w_s0_c7_n6_l0_o5), .O6(w_s0_c7_n6_l0_o6),
    .I0(a[7]), .I1(b[0]), .I2(a[6]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c8_n7_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c8_n7_l0 (
    .O(w_s0_c8_n7_l0),
    .I0(a[8]), .I1(b[0]), .I2(a[7]), .I3(b[1]),
    .I4(a[6]), .I5(b[2]));
  wire w_s0_c8_n7_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c8_n7_l1 (
    .O(w_s0_c8_n7_l1),
    .I0(a[8]), .I1(b[0]), .I2(a[7]), .I3(b[1]),
    .I4(a[6]), .I5(b[2]));
  wire w_s0_c8_n8_l0_o5, w_s0_c8_n8_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c8_n8_l0 (
    .O5(w_s0_c8_n8_l0_o5), .O6(w_s0_c8_n8_l0_o6),
    .I0(a[5]), .I1(b[3]), .I2(a[4]), .I3(b[4]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c8_n9_l0_o5, w_s0_c8_n9_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c8_n9_l0 (
    .O5(w_s0_c8_n9_l0_o5), .O6(w_s0_c8_n9_l0_o6),
    .I0(a[3]), .I1(b[5]), .I2(a[2]), .I3(b[6]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c9_n10_l0_o5, w_s0_c9_n10_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c9_n10_l0 (
    .O5(w_s0_c9_n10_l0_o5), .O6(w_s0_c9_n10_l0_o6),
    .I0(a[9]), .I1(b[0]), .I2(a[8]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c9_n11_l0_o5, w_s0_c9_n11_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c9_n11_l0 (
    .O5(w_s0_c9_n11_l0_o5), .O6(w_s0_c9_n11_l0_o6),
    .I0(a[7]), .I1(b[2]), .I2(a[6]), .I3(b[3]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c10_n12_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c10_n12_l0 (
    .O(w_s0_c10_n12_l0),
    .I0(a[10]), .I1(b[0]), .I2(a[9]), .I3(b[1]),
    .I4(a[8]), .I5(b[2]));
  wire w_s0_c10_n12_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c10_n12_l1 (
    .O(w_s0_c10_n12_l1),
    .I0(a[10]), .I1(b[0]), .I2(a[9]), .I3(b[1]),
    .I4(a[8]), .I5(b[2]));
  wire w_s0_c11_n13_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c11_n13_l0 (
    .O(w_s0_c11_n13_l0),
    .I0(a[11]), .I1(b[0]), .I2(a[10]), .I3(b[1]),
    .I4(a[9]), .I5(b[2]));
  wire w_s0_c11_n13_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c11_n13_l1 (
    .O(w_s0_c11_n13_l1),
    .I0(a[11]), .I1(b[0]), .I2(a[10]), .I3(b[1]),
    .I4(a[9]), .I5(b[2]));
  wire w_s0_c11_n14_l0_o5, w_s0_c11_n14_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c11_n14_l0 (
    .O5(w_s0_c11_n14_l0_o5), .O6(w_s0_c11_n14_l0_o6),
    .I0(a[8]), .I1(b[3]), .I2(a[7]), .I3(b[4]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c12_n15_l0_o5, w_s0_c12_n15_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c12_n15_l0 (
    .O5(w_s0_c12_n15_l0_o5), .O6(w_s0_c12_n15_l0_o6),
    .I0(a[12]), .I1(b[0]), .I2(a[11]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c12_n16_l0_o5, w_s0_c12_n16_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c12_n16_l0 (
    .O5(w_s0_c12_n16_l0_o5), .O6(w_s0_c12_n16_l0_o6),
    .I0(a[10]), .I1(b[2]), .I2(a[9]), .I3(b[3]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c12_n17_l0_o5, w_s0_c12_n17_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c12_n17_l0 (
    .O5(w_s0_c12_n17_l0_o5), .O6(w_s0_c12_n17_l0_o6),
    .I0(a[8]), .I1(b[4]), .I2(a[7]), .I3(b[5]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c13_n18_l0_o5, w_s0_c13_n18_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c13_n18_l0 (
    .O5(w_s0_c13_n18_l0_o5), .O6(w_s0_c13_n18_l0_o6),
    .I0(a[13]), .I1(b[0]), .I2(a[12]), .I3(b[1]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c13_n19_l0_o5, w_s0_c13_n19_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c13_n19_l0 (
    .O5(w_s0_c13_n19_l0_o5), .O6(w_s0_c13_n19_l0_o6),
    .I0(a[11]), .I1(b[2]), .I2(a[10]), .I3(b[3]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c13_n20_l0_o5, w_s0_c13_n20_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c13_n20_l0 (
    .O5(w_s0_c13_n20_l0_o5), .O6(w_s0_c13_n20_l0_o6),
    .I0(a[9]), .I1(b[4]), .I2(a[8]), .I3(b[5]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c14_n21_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c14_n21_l0 (
    .O(w_s0_c14_n21_l0),
    .I0(a[14]), .I1(b[0]), .I2(a[13]), .I3(b[1]),
    .I4(a[12]), .I5(b[2]));
  wire w_s0_c14_n21_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c14_n21_l1 (
    .O(w_s0_c14_n21_l1),
    .I0(a[14]), .I1(b[0]), .I2(a[13]), .I3(b[1]),
    .I4(a[12]), .I5(b[2]));
  wire w_s0_c14_n22_l0_o5, w_s0_c14_n22_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c14_n22_l0 (
    .O5(w_s0_c14_n22_l0_o5), .O6(w_s0_c14_n22_l0_o6),
    .I0(a[11]), .I1(b[3]), .I2(a[10]), .I3(b[4]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c15_n23_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c15_n23_l0 (
    .O(w_s0_c15_n23_l0),
    .I0(a[15]), .I1(b[0]), .I2(a[14]), .I3(b[1]),
    .I4(a[13]), .I5(b[2]));
  wire w_s0_c15_n23_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c15_n23_l1 (
    .O(w_s0_c15_n23_l1),
    .I0(a[15]), .I1(b[0]), .I2(a[14]), .I3(b[1]),
    .I4(a[13]), .I5(b[2]));
  wire w_s0_c15_n24_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c15_n24_l0 (
    .O(w_s0_c15_n24_l0),
    .I0(a[12]), .I1(b[3]), .I2(a[11]), .I3(b[4]),
    .I4(a[10]), .I5(b[5]));
  wire w_s0_c15_n24_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c15_n24_l1 (
    .O(w_s0_c15_n24_l1),
    .I0(a[12]), .I1(b[3]), .I2(a[11]), .I3(b[4]),
    .I4(a[10]), .I5(b[5]));
  wire w_s0_c15_n25_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c15_n25_l0 (
    .O(w_s0_c15_n25_l0),
    .I0(a[9]), .I1(b[6]), .I2(a[8]), .I3(b[7]),
    .I4(a[7]), .I5(b[8]));
  wire w_s0_c15_n25_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c15_n25_l1 (
    .O(w_s0_c15_n25_l1),
    .I0(a[9]), .I1(b[6]), .I2(a[8]), .I3(b[7]),
    .I4(a[7]), .I5(b[8]));
  wire w_s0_c16_n26_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c16_n26_l0 (
    .O(w_s0_c16_n26_l0),
    .I0(a[15]), .I1(b[1]), .I2(a[14]), .I3(b[2]),
    .I4(a[13]), .I5(b[3]));
  wire w_s0_c16_n26_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c16_n26_l1 (
    .O(w_s0_c16_n26_l1),
    .I0(a[15]), .I1(b[1]), .I2(a[14]), .I3(b[2]),
    .I4(a[13]), .I5(b[3]));
  wire w_s0_c16_n27_l0_o5, w_s0_c16_n27_l0_o6;
  LUT6_2 #(.INIT(64'h8000800078887888)) u_s0_c16_n27_l0 (
    .O5(w_s0_c16_n27_l0_o5), .O6(w_s0_c16_n27_l0_o6),
    .I0(a[12]), .I1(b[4]), .I2(a[11]), .I3(b[5]),
    .I4(1'b0), .I5(1'b1));
  wire w_s0_c17_n28_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c17_n28_l0 (
    .O(w_s0_c17_n28_l0),
    .I0(a[15]), .I1(b[2]), .I2(a[14]), .I3(b[3]),
    .I4(a[13]), .I5(b[4]));
  wire w_s0_c17_n28_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c17_n28_l1 (
    .O(w_s0_c17_n28_l1),
    .I0(a[15]), .I1(b[2]), .I2(a[14]), .I3(b[3]),
    .I4(a[13]), .I5(b[4]));
  wire w_s0_c17_n29_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c17_n29_l0 (
    .O(w_s0_c17_n29_l0),
    .I0(a[12]), .I1(b[5]), .I2(a[11]), .I3(b[6]),
    .I4(a[10]), .I5(b[7]));
  wire w_s0_c17_n29_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c17_n29_l1 (
    .O(w_s0_c17_n29_l1),
    .I0(a[12]), .I1(b[5]), .I2(a[11]), .I3(b[6]),
    .I4(a[10]), .I5(b[7]));
  wire w_s0_c18_n30_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c18_n30_l0 (
    .O(w_s0_c18_n30_l0),
    .I0(a[15]), .I1(b[3]), .I2(a[14]), .I3(b[4]),
    .I4(a[13]), .I5(b[5]));
  wire w_s0_c18_n30_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c18_n30_l1 (
    .O(w_s0_c18_n30_l1),
    .I0(a[15]), .I1(b[3]), .I2(a[14]), .I3(b[4]),
    .I4(a[13]), .I5(b[5]));
  wire w_s0_c18_n31_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c18_n31_l0 (
    .O(w_s0_c18_n31_l0),
    .I0(a[12]), .I1(b[6]), .I2(a[11]), .I3(b[7]),
    .I4(a[10]), .I5(b[8]));
  wire w_s0_c18_n31_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c18_n31_l1 (
    .O(w_s0_c18_n31_l1),
    .I0(a[12]), .I1(b[6]), .I2(a[11]), .I3(b[7]),
    .I4(a[10]), .I5(b[8]));
  wire w_s0_c18_n32_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c18_n32_l0 (
    .O(w_s0_c18_n32_l0),
    .I0(a[9]), .I1(b[9]), .I2(a[8]), .I3(b[10]),
    .I4(a[7]), .I5(b[11]));
  wire w_s0_c18_n32_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c18_n32_l1 (
    .O(w_s0_c18_n32_l1),
    .I0(a[9]), .I1(b[9]), .I2(a[8]), .I3(b[10]),
    .I4(a[7]), .I5(b[11]));
  wire w_s0_c19_n33_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c19_n33_l0 (
    .O(w_s0_c19_n33_l0),
    .I0(a[15]), .I1(b[4]), .I2(a[14]), .I3(b[5]),
    .I4(a[13]), .I5(b[6]));
  wire w_s0_c19_n33_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c19_n33_l1 (
    .O(w_s0_c19_n33_l1),
    .I0(a[15]), .I1(b[4]), .I2(a[14]), .I3(b[5]),
    .I4(a[13]), .I5(b[6]));
  wire w_s0_c19_n34_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c19_n34_l0 (
    .O(w_s0_c19_n34_l0),
    .I0(a[12]), .I1(b[7]), .I2(a[11]), .I3(b[8]),
    .I4(a[10]), .I5(b[9]));
  wire w_s0_c19_n34_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c19_n34_l1 (
    .O(w_s0_c19_n34_l1),
    .I0(a[12]), .I1(b[7]), .I2(a[11]), .I3(b[8]),
    .I4(a[10]), .I5(b[9]));
  wire w_s0_c20_n35_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c20_n35_l0 (
    .O(w_s0_c20_n35_l0),
    .I0(a[15]), .I1(b[5]), .I2(a[14]), .I3(b[6]),
    .I4(a[13]), .I5(b[7]));
  wire w_s0_c20_n35_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c20_n35_l1 (
    .O(w_s0_c20_n35_l1),
    .I0(a[15]), .I1(b[5]), .I2(a[14]), .I3(b[6]),
    .I4(a[13]), .I5(b[7]));
  wire w_s0_c20_n36_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c20_n36_l0 (
    .O(w_s0_c20_n36_l0),
    .I0(a[12]), .I1(b[8]), .I2(a[11]), .I3(b[9]),
    .I4(a[10]), .I5(b[10]));
  wire w_s0_c20_n36_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c20_n36_l1 (
    .O(w_s0_c20_n36_l1),
    .I0(a[12]), .I1(b[8]), .I2(a[11]), .I3(b[9]),
    .I4(a[10]), .I5(b[10]));
  wire w_s0_c21_n37_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c21_n37_l0 (
    .O(w_s0_c21_n37_l0),
    .I0(a[15]), .I1(b[6]), .I2(a[14]), .I3(b[7]),
    .I4(a[13]), .I5(b[8]));
  wire w_s0_c21_n37_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c21_n37_l1 (
    .O(w_s0_c21_n37_l1),
    .I0(a[15]), .I1(b[6]), .I2(a[14]), .I3(b[7]),
    .I4(a[13]), .I5(b[8]));
  wire w_s0_c22_n38_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c22_n38_l0 (
    .O(w_s0_c22_n38_l0),
    .I0(a[15]), .I1(b[7]), .I2(a[14]), .I3(b[8]),
    .I4(a[13]), .I5(b[9]));
  wire w_s0_c22_n38_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c22_n38_l1 (
    .O(w_s0_c22_n38_l1),
    .I0(a[15]), .I1(b[7]), .I2(a[14]), .I3(b[8]),
    .I4(a[13]), .I5(b[9]));
  wire w_s0_c22_n39_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c22_n39_l0 (
    .O(w_s0_c22_n39_l0),
    .I0(a[12]), .I1(b[10]), .I2(a[11]), .I3(b[11]),
    .I4(a[10]), .I5(b[12]));
  wire w_s0_c22_n39_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c22_n39_l1 (
    .O(w_s0_c22_n39_l1),
    .I0(a[12]), .I1(b[10]), .I2(a[11]), .I3(b[11]),
    .I4(a[10]), .I5(b[12]));
  wire w_s0_c23_n40_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c23_n40_l0 (
    .O(w_s0_c23_n40_l0),
    .I0(a[15]), .I1(b[8]), .I2(a[14]), .I3(b[9]),
    .I4(a[13]), .I5(b[10]));
  wire w_s0_c23_n40_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c23_n40_l1 (
    .O(w_s0_c23_n40_l1),
    .I0(a[15]), .I1(b[8]), .I2(a[14]), .I3(b[9]),
    .I4(a[13]), .I5(b[10]));
  wire w_s0_c23_n41_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c23_n41_l0 (
    .O(w_s0_c23_n41_l0),
    .I0(a[12]), .I1(b[11]), .I2(a[11]), .I3(b[12]),
    .I4(a[10]), .I5(b[13]));
  wire w_s0_c23_n41_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c23_n41_l1 (
    .O(w_s0_c23_n41_l1),
    .I0(a[12]), .I1(b[11]), .I2(a[11]), .I3(b[12]),
    .I4(a[10]), .I5(b[13]));
  wire w_s0_c25_n42_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c25_n42_l0 (
    .O(w_s0_c25_n42_l0),
    .I0(a[15]), .I1(b[10]), .I2(a[14]), .I3(b[11]),
    .I4(a[13]), .I5(b[12]));
  wire w_s0_c25_n42_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c25_n42_l1 (
    .O(w_s0_c25_n42_l1),
    .I0(a[15]), .I1(b[10]), .I2(a[14]), .I3(b[11]),
    .I4(a[13]), .I5(b[12]));
  wire w_s0_c26_n43_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c26_n43_l0 (
    .O(w_s0_c26_n43_l0),
    .I0(a[15]), .I1(b[11]), .I2(a[14]), .I3(b[12]),
    .I4(a[13]), .I5(b[13]));
  wire w_s0_c26_n43_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c26_n43_l1 (
    .O(w_s0_c26_n43_l1),
    .I0(a[15]), .I1(b[11]), .I2(a[14]), .I3(b[12]),
    .I4(a[13]), .I5(b[13]));
  wire w_s0_c27_n44_l0;
  LUT6 #(.INIT(64'h8777788878887888)) u_s0_c27_n44_l0 (
    .O(w_s0_c27_n44_l0),
    .I0(a[15]), .I1(b[12]), .I2(a[14]), .I3(b[13]),
    .I4(a[13]), .I5(b[14]));
  wire w_s0_c27_n44_l1;
  LUT6 #(.INIT(64'hF888800080008000)) u_s0_c27_n44_l1 (
    .O(w_s0_c27_n44_l1),
    .I0(a[15]), .I1(b[12]), .I2(a[14]), .I3(b[13]),
    .I4(a[13]), .I5(b[14]));
  wire w_s1_c4_n45_l0_o5, w_s1_c4_n45_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c4_n45_l0 (
    .O5(w_s1_c4_n45_l0_o5), .O6(w_s1_c4_n45_l0_o6),
    .I0(a[0]), .I1(b[4]), .I2(w_s0_c3_n0_l1), .I3(w_s0_c4_n1_l0_o5),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c5_n46_l0_o5, w_s1_c5_n46_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c5_n46_l0 (
    .O5(w_s1_c5_n46_l0_o5), .O6(w_s1_c5_n46_l0_o6),
    .I0(a[2]), .I1(b[3]), .I2(a[1]), .I3(b[4]),
    .I4(w_s0_c4_n1_l0_o6), .I5(1'b1));
  wire w_s1_c7_n47_l0_o5, w_s1_c7_n47_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c7_n47_l0 (
    .O5(w_s1_c7_n47_l0_o5), .O6(w_s1_c7_n47_l0_o6),
    .I0(a[5]), .I1(b[2]), .I2(a[4]), .I3(b[3]),
    .I4(w_s0_c6_n4_l1), .I5(1'b1));
  wire w_s1_c7_n48_l0_o5, w_s1_c7_n48_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c7_n48_l0 (
    .O5(w_s1_c7_n48_l0_o5), .O6(w_s1_c7_n48_l0_o6),
    .I0(a[3]), .I1(b[4]), .I2(a[2]), .I3(b[5]),
    .I4(w_s0_c6_n5_l0_o6), .I5(1'b1));
  wire w_s1_c7_n49_l0_o5, w_s1_c7_n49_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c7_n49_l0 (
    .O5(w_s1_c7_n49_l0_o5), .O6(w_s1_c7_n49_l0_o6),
    .I0(a[1]), .I1(b[6]), .I2(a[0]), .I3(b[7]),
    .I4(w_s0_c7_n6_l0_o5), .I5(1'b1));
  wire w_s1_c8_n50_l0_o5, w_s1_c8_n50_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c8_n50_l0 (
    .O5(w_s1_c8_n50_l0_o5), .O6(w_s1_c8_n50_l0_o6),
    .I0(a[1]), .I1(b[7]), .I2(a[0]), .I3(b[8]),
    .I4(w_s0_c7_n6_l0_o6), .I5(1'b1));
  wire w_s1_c9_n51_l0_o5, w_s1_c9_n51_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c9_n51_l0 (
    .O5(w_s1_c9_n51_l0_o5), .O6(w_s1_c9_n51_l0_o6),
    .I0(a[5]), .I1(b[4]), .I2(a[4]), .I3(b[5]),
    .I4(w_s0_c8_n7_l1), .I5(1'b1));
  wire w_s1_c9_n52_l0_o5, w_s1_c9_n52_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c9_n52_l0 (
    .O5(w_s1_c9_n52_l0_o5), .O6(w_s1_c9_n52_l0_o6),
    .I0(a[3]), .I1(b[6]), .I2(a[2]), .I3(b[7]),
    .I4(w_s0_c8_n8_l0_o6), .I5(1'b1));
  wire w_s1_c9_n53_l0_o5, w_s1_c9_n53_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c9_n53_l0 (
    .O5(w_s1_c9_n53_l0_o5), .O6(w_s1_c9_n53_l0_o6),
    .I0(a[1]), .I1(b[8]), .I2(a[0]), .I3(b[9]),
    .I4(w_s0_c8_n9_l0_o6), .I5(1'b1));
  wire w_s1_c10_n54_l0_o5, w_s1_c10_n54_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c10_n54_l0 (
    .O5(w_s1_c10_n54_l0_o5), .O6(w_s1_c10_n54_l0_o6),
    .I0(a[7]), .I1(b[3]), .I2(a[6]), .I3(b[4]),
    .I4(w_s0_c9_n10_l0_o6), .I5(1'b1));
  wire w_s1_c10_n55_l0_o5, w_s1_c10_n55_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c10_n55_l0 (
    .O5(w_s1_c10_n55_l0_o5), .O6(w_s1_c10_n55_l0_o6),
    .I0(a[5]), .I1(b[5]), .I2(a[4]), .I3(b[6]),
    .I4(w_s0_c9_n11_l0_o6), .I5(1'b1));
  wire w_s1_c10_n56_l0_o5, w_s1_c10_n56_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c10_n56_l0 (
    .O5(w_s1_c10_n56_l0_o5), .O6(w_s1_c10_n56_l0_o6),
    .I0(a[3]), .I1(b[7]), .I2(a[2]), .I3(b[8]),
    .I4(w_s0_c10_n12_l0), .I5(1'b1));
  wire w_s1_c11_n57_l0_o5, w_s1_c11_n57_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c11_n57_l0 (
    .O5(w_s1_c11_n57_l0_o5), .O6(w_s1_c11_n57_l0_o6),
    .I0(a[6]), .I1(b[5]), .I2(a[5]), .I3(b[6]),
    .I4(w_s0_c10_n12_l1), .I5(1'b1));
  wire w_s1_c11_n58_l0_o5, w_s1_c11_n58_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c11_n58_l0 (
    .O5(w_s1_c11_n58_l0_o5), .O6(w_s1_c11_n58_l0_o6),
    .I0(a[4]), .I1(b[7]), .I2(a[3]), .I3(b[8]),
    .I4(w_s0_c11_n13_l0), .I5(1'b1));
  wire w_s1_c11_n59_l0_o5, w_s1_c11_n59_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c11_n59_l0 (
    .O5(w_s1_c11_n59_l0_o5), .O6(w_s1_c11_n59_l0_o6),
    .I0(a[2]), .I1(b[9]), .I2(a[1]), .I3(b[10]),
    .I4(w_s0_c11_n14_l0_o5), .I5(1'b1));
  wire w_s1_c12_n60_l0_o5, w_s1_c12_n60_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c12_n60_l0 (
    .O5(w_s1_c12_n60_l0_o5), .O6(w_s1_c12_n60_l0_o6),
    .I0(a[6]), .I1(b[6]), .I2(w_s0_c11_n13_l1), .I3(w_s0_c11_n14_l0_o6),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c12_n61_l0_o5, w_s1_c12_n61_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c12_n61_l0 (
    .O5(w_s1_c12_n61_l0_o5), .O6(w_s1_c12_n61_l0_o6),
    .I0(a[5]), .I1(b[7]), .I2(a[4]), .I3(b[8]),
    .I4(w_s0_c12_n15_l0_o5), .I5(1'b1));
  wire w_s1_c12_n62_l0_o5, w_s1_c12_n62_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c12_n62_l0 (
    .O5(w_s1_c12_n62_l0_o5), .O6(w_s1_c12_n62_l0_o6),
    .I0(a[3]), .I1(b[9]), .I2(a[2]), .I3(b[10]),
    .I4(w_s0_c12_n16_l0_o5), .I5(1'b1));
  wire w_s1_c12_n63_l0_o5, w_s1_c12_n63_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c12_n63_l0 (
    .O5(w_s1_c12_n63_l0_o5), .O6(w_s1_c12_n63_l0_o6),
    .I0(a[1]), .I1(b[11]), .I2(a[0]), .I3(b[12]),
    .I4(w_s0_c12_n17_l0_o5), .I5(1'b1));
  wire w_s1_c13_n64_l0_o5, w_s1_c13_n64_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c13_n64_l0 (
    .O5(w_s1_c13_n64_l0_o5), .O6(w_s1_c13_n64_l0_o6),
    .I0(a[7]), .I1(b[6]), .I2(a[6]), .I3(b[7]),
    .I4(w_s0_c12_n15_l0_o6), .I5(1'b1));
  wire w_s1_c13_n65_l0_o5, w_s1_c13_n65_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c13_n65_l0 (
    .O5(w_s1_c13_n65_l0_o5), .O6(w_s1_c13_n65_l0_o6),
    .I0(a[5]), .I1(b[8]), .I2(a[4]), .I3(b[9]),
    .I4(w_s0_c12_n16_l0_o6), .I5(1'b1));
  wire w_s1_c13_n66_l0_o5, w_s1_c13_n66_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c13_n66_l0 (
    .O5(w_s1_c13_n66_l0_o5), .O6(w_s1_c13_n66_l0_o6),
    .I0(a[3]), .I1(b[10]), .I2(a[2]), .I3(b[11]),
    .I4(w_s0_c12_n17_l0_o6), .I5(1'b1));
  wire w_s1_c13_n67_l0_o5, w_s1_c13_n67_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c13_n67_l0 (
    .O5(w_s1_c13_n67_l0_o5), .O6(w_s1_c13_n67_l0_o6),
    .I0(a[1]), .I1(b[12]), .I2(a[0]), .I3(b[13]),
    .I4(w_s0_c13_n18_l0_o5), .I5(1'b1));
  wire w_s1_c14_n68_l0_o5, w_s1_c14_n68_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c14_n68_l0 (
    .O5(w_s1_c14_n68_l0_o5), .O6(w_s1_c14_n68_l0_o6),
    .I0(a[9]), .I1(b[5]), .I2(a[8]), .I3(b[6]),
    .I4(w_s0_c13_n18_l0_o6), .I5(1'b1));
  wire w_s1_c14_n69_l0_o5, w_s1_c14_n69_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c14_n69_l0 (
    .O5(w_s1_c14_n69_l0_o5), .O6(w_s1_c14_n69_l0_o6),
    .I0(a[7]), .I1(b[7]), .I2(a[6]), .I3(b[8]),
    .I4(w_s0_c13_n19_l0_o6), .I5(1'b1));
  wire w_s1_c14_n70_l0_o5, w_s1_c14_n70_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c14_n70_l0 (
    .O5(w_s1_c14_n70_l0_o5), .O6(w_s1_c14_n70_l0_o6),
    .I0(a[5]), .I1(b[9]), .I2(a[4]), .I3(b[10]),
    .I4(w_s0_c13_n20_l0_o6), .I5(1'b1));
  wire w_s1_c14_n71_l0_o5, w_s1_c14_n71_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c14_n71_l0 (
    .O5(w_s1_c14_n71_l0_o5), .O6(w_s1_c14_n71_l0_o6),
    .I0(a[3]), .I1(b[11]), .I2(a[2]), .I3(b[12]),
    .I4(w_s0_c14_n21_l0), .I5(1'b1));
  wire w_s1_c14_n72_l0_o5, w_s1_c14_n72_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c14_n72_l0 (
    .O5(w_s1_c14_n72_l0_o5), .O6(w_s1_c14_n72_l0_o6),
    .I0(a[1]), .I1(b[13]), .I2(a[0]), .I3(b[14]),
    .I4(w_s0_c14_n22_l0_o5), .I5(1'b1));
  wire w_s1_c15_n73_l0_o5, w_s1_c15_n73_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c15_n73_l0 (
    .O5(w_s1_c15_n73_l0_o5), .O6(w_s1_c15_n73_l0_o6),
    .I0(a[6]), .I1(b[9]), .I2(w_s0_c14_n21_l1), .I3(w_s0_c14_n22_l0_o6),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c15_n74_l0_o5, w_s1_c15_n74_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c15_n74_l0 (
    .O5(w_s1_c15_n74_l0_o5), .O6(w_s1_c15_n74_l0_o6),
    .I0(a[5]), .I1(b[10]), .I2(a[4]), .I3(b[11]),
    .I4(w_s0_c15_n23_l0), .I5(1'b1));
  wire w_s1_c15_n75_l0_o5, w_s1_c15_n75_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c15_n75_l0 (
    .O5(w_s1_c15_n75_l0_o5), .O6(w_s1_c15_n75_l0_o6),
    .I0(a[3]), .I1(b[12]), .I2(a[2]), .I3(b[13]),
    .I4(w_s0_c15_n24_l0), .I5(1'b1));
  wire w_s1_c15_n76_l0_o5, w_s1_c15_n76_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c15_n76_l0 (
    .O5(w_s1_c15_n76_l0_o5), .O6(w_s1_c15_n76_l0_o6),
    .I0(a[1]), .I1(b[14]), .I2(a[0]), .I3(b[15]),
    .I4(w_s0_c15_n25_l0), .I5(1'b1));
  wire w_s1_c16_n77_l0_o5, w_s1_c16_n77_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c16_n77_l0 (
    .O5(w_s1_c16_n77_l0_o5), .O6(w_s1_c16_n77_l0_o6),
    .I0(a[10]), .I1(b[6]), .I2(a[9]), .I3(b[7]),
    .I4(w_s0_c15_n23_l1), .I5(1'b1));
  wire w_s1_c16_n78_l0_o5, w_s1_c16_n78_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c16_n78_l0 (
    .O5(w_s1_c16_n78_l0_o5), .O6(w_s1_c16_n78_l0_o6),
    .I0(a[8]), .I1(b[8]), .I2(a[7]), .I3(b[9]),
    .I4(w_s0_c15_n24_l1), .I5(1'b1));
  wire w_s1_c16_n79_l0_o5, w_s1_c16_n79_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c16_n79_l0 (
    .O5(w_s1_c16_n79_l0_o5), .O6(w_s1_c16_n79_l0_o6),
    .I0(a[6]), .I1(b[10]), .I2(a[5]), .I3(b[11]),
    .I4(w_s0_c15_n25_l1), .I5(1'b1));
  wire w_s1_c16_n80_l0_o5, w_s1_c16_n80_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c16_n80_l0 (
    .O5(w_s1_c16_n80_l0_o5), .O6(w_s1_c16_n80_l0_o6),
    .I0(a[4]), .I1(b[12]), .I2(a[3]), .I3(b[13]),
    .I4(w_s0_c16_n26_l0), .I5(1'b1));
  wire w_s1_c16_n81_l0_o5, w_s1_c16_n81_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c16_n81_l0 (
    .O5(w_s1_c16_n81_l0_o5), .O6(w_s1_c16_n81_l0_o6),
    .I0(a[2]), .I1(b[14]), .I2(a[1]), .I3(b[15]),
    .I4(w_s0_c16_n27_l0_o5), .I5(1'b1));
  wire w_s1_c17_n82_l0_o5, w_s1_c17_n82_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c17_n82_l0 (
    .O5(w_s1_c17_n82_l0_o5), .O6(w_s1_c17_n82_l0_o6),
    .I0(a[9]), .I1(b[8]), .I2(a[8]), .I3(b[9]),
    .I4(w_s0_c16_n26_l1), .I5(1'b1));
  wire w_s1_c17_n83_l0_o5, w_s1_c17_n83_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c17_n83_l0 (
    .O5(w_s1_c17_n83_l0_o5), .O6(w_s1_c17_n83_l0_o6),
    .I0(a[7]), .I1(b[10]), .I2(a[6]), .I3(b[11]),
    .I4(w_s0_c16_n27_l0_o6), .I5(1'b1));
  wire w_s1_c17_n84_l0_o5, w_s1_c17_n84_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c17_n84_l0 (
    .O5(w_s1_c17_n84_l0_o5), .O6(w_s1_c17_n84_l0_o6),
    .I0(a[5]), .I1(b[12]), .I2(a[4]), .I3(b[13]),
    .I4(w_s0_c17_n28_l0), .I5(1'b1));
  wire w_s1_c17_n85_l0_o5, w_s1_c17_n85_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c17_n85_l0 (
    .O5(w_s1_c17_n85_l0_o5), .O6(w_s1_c17_n85_l0_o6),
    .I0(a[3]), .I1(b[14]), .I2(a[2]), .I3(b[15]),
    .I4(w_s0_c17_n29_l0), .I5(1'b1));
  wire w_s1_c18_n86_l0_o5, w_s1_c18_n86_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c18_n86_l0 (
    .O5(w_s1_c18_n86_l0_o5), .O6(w_s1_c18_n86_l0_o6),
    .I0(a[6]), .I1(b[12]), .I2(a[5]), .I3(b[13]),
    .I4(w_s0_c17_n28_l1), .I5(1'b1));
  wire w_s1_c18_n87_l0_o5, w_s1_c18_n87_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c18_n87_l0 (
    .O5(w_s1_c18_n87_l0_o5), .O6(w_s1_c18_n87_l0_o6),
    .I0(a[4]), .I1(b[14]), .I2(a[3]), .I3(b[15]),
    .I4(w_s0_c17_n29_l1), .I5(1'b1));
  wire w_s1_c19_n88_l0_o5, w_s1_c19_n88_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c19_n88_l0 (
    .O5(w_s1_c19_n88_l0_o5), .O6(w_s1_c19_n88_l0_o6),
    .I0(a[9]), .I1(b[10]), .I2(a[8]), .I3(b[11]),
    .I4(w_s0_c18_n30_l1), .I5(1'b1));
  wire w_s1_c19_n89_l0_o5, w_s1_c19_n89_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c19_n89_l0 (
    .O5(w_s1_c19_n89_l0_o5), .O6(w_s1_c19_n89_l0_o6),
    .I0(a[7]), .I1(b[12]), .I2(a[6]), .I3(b[13]),
    .I4(w_s0_c18_n31_l1), .I5(1'b1));
  wire w_s1_c19_n90_l0_o5, w_s1_c19_n90_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c19_n90_l0 (
    .O5(w_s1_c19_n90_l0_o5), .O6(w_s1_c19_n90_l0_o6),
    .I0(a[5]), .I1(b[14]), .I2(a[4]), .I3(b[15]),
    .I4(w_s0_c18_n32_l1), .I5(1'b1));
  wire w_s1_c20_n91_l0_o5, w_s1_c20_n91_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c20_n91_l0 (
    .O5(w_s1_c20_n91_l0_o5), .O6(w_s1_c20_n91_l0_o6),
    .I0(a[9]), .I1(b[11]), .I2(w_s0_c19_n33_l1), .I3(w_s0_c19_n34_l1),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c20_n92_l0_o5, w_s1_c20_n92_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c20_n92_l0 (
    .O5(w_s1_c20_n92_l0_o5), .O6(w_s1_c20_n92_l0_o6),
    .I0(a[8]), .I1(b[12]), .I2(a[7]), .I3(b[13]),
    .I4(w_s0_c20_n35_l0), .I5(1'b1));
  wire w_s1_c20_n93_l0_o5, w_s1_c20_n93_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c20_n93_l0 (
    .O5(w_s1_c20_n93_l0_o5), .O6(w_s1_c20_n93_l0_o6),
    .I0(a[6]), .I1(b[14]), .I2(a[5]), .I3(b[15]),
    .I4(w_s0_c20_n36_l0), .I5(1'b1));
  wire w_s1_c21_n94_l0_o5, w_s1_c21_n94_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c21_n94_l0 (
    .O5(w_s1_c21_n94_l0_o5), .O6(w_s1_c21_n94_l0_o6),
    .I0(a[12]), .I1(b[9]), .I2(a[11]), .I3(b[10]),
    .I4(w_s0_c20_n35_l1), .I5(1'b1));
  wire w_s1_c21_n95_l0_o5, w_s1_c21_n95_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c21_n95_l0 (
    .O5(w_s1_c21_n95_l0_o5), .O6(w_s1_c21_n95_l0_o6),
    .I0(a[10]), .I1(b[11]), .I2(a[9]), .I3(b[12]),
    .I4(w_s0_c20_n36_l1), .I5(1'b1));
  wire w_s1_c21_n96_l0_o5, w_s1_c21_n96_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c21_n96_l0 (
    .O5(w_s1_c21_n96_l0_o5), .O6(w_s1_c21_n96_l0_o6),
    .I0(a[8]), .I1(b[13]), .I2(a[7]), .I3(b[14]),
    .I4(w_s0_c21_n37_l0), .I5(1'b1));
  wire w_s1_c22_n97_l0_o5, w_s1_c22_n97_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c22_n97_l0 (
    .O5(w_s1_c22_n97_l0_o5), .O6(w_s1_c22_n97_l0_o6),
    .I0(a[9]), .I1(b[13]), .I2(a[8]), .I3(b[14]),
    .I4(w_s0_c21_n37_l1), .I5(1'b1));
  wire w_s1_c23_n98_l0_o5, w_s1_c23_n98_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c23_n98_l0 (
    .O5(w_s1_c23_n98_l0_o5), .O6(w_s1_c23_n98_l0_o6),
    .I0(a[9]), .I1(b[14]), .I2(w_s0_c22_n38_l1), .I3(w_s0_c22_n39_l1),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c23_n99_l0_o5, w_s1_c23_n99_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s1_c23_n99_l0 (
    .O5(w_s1_c23_n99_l0_o5), .O6(w_s1_c23_n99_l0_o6),
    .I0(a[8]), .I1(b[15]), .I2(w_s0_c23_n40_l0), .I3(w_s0_c23_n41_l0),
    .I4(1'b0), .I5(1'b1));
  wire w_s1_c24_n100_l0_o5, w_s1_c24_n100_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c24_n100_l0 (
    .O5(w_s1_c24_n100_l0_o5), .O6(w_s1_c24_n100_l0_o6),
    .I0(a[15]), .I1(b[9]), .I2(a[14]), .I3(b[10]),
    .I4(w_s0_c23_n40_l1), .I5(1'b1));
  wire w_s1_c24_n101_l0_o5, w_s1_c24_n101_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c24_n101_l0 (
    .O5(w_s1_c24_n101_l0_o5), .O6(w_s1_c24_n101_l0_o6),
    .I0(a[13]), .I1(b[11]), .I2(a[12]), .I3(b[12]),
    .I4(w_s0_c23_n41_l1), .I5(1'b1));
  wire w_s1_c25_n102_l0_o5, w_s1_c25_n102_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c25_n102_l0 (
    .O5(w_s1_c25_n102_l0_o5), .O6(w_s1_c25_n102_l0_o6),
    .I0(a[12]), .I1(b[13]), .I2(a[11]), .I3(b[14]),
    .I4(w_s0_c25_n42_l0), .I5(1'b1));
  wire w_s1_c26_n103_l0_o5, w_s1_c26_n103_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c26_n103_l0 (
    .O5(w_s1_c26_n103_l0_o5), .O6(w_s1_c26_n103_l0_o6),
    .I0(a[12]), .I1(b[14]), .I2(a[11]), .I3(b[15]),
    .I4(w_s0_c25_n42_l1), .I5(1'b1));
  wire w_s1_c28_n104_l0_o5, w_s1_c28_n104_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s1_c28_n104_l0 (
    .O5(w_s1_c28_n104_l0_o5), .O6(w_s1_c28_n104_l0_o6),
    .I0(a[15]), .I1(b[13]), .I2(a[14]), .I3(b[14]),
    .I4(w_s0_c27_n44_l1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c5_maj, w_lc_s2_c5_n0_c5_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c5_lut (
    .O5(w_lc_s2_c5_n0_c5_maj), .O6(w_lc_s2_c5_n0_c5_par),
    .I0(w_s1_c5_n46_l0_o5), .I1(w_s0_c4_n2_l0_o6), .I2(w_s0_c5_n3_l0), .I3(w_s1_c4_n45_l0_o6),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c6_maj, w_lc_s2_c5_n0_c6_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c6_lut (
    .O5(w_lc_s2_c5_n0_c6_maj), .O6(w_lc_s2_c5_n0_c6_par),
    .I0(w_s1_c5_n46_l0_o6), .I1(w_s0_c5_n3_l1), .I2(w_s0_c6_n4_l0), .I3(w_lc_s2_c5_n0_c5_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c7_maj, w_lc_s2_c5_n0_c7_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c7_lut (
    .O5(w_lc_s2_c5_n0_c7_maj), .O6(w_lc_s2_c5_n0_c7_par),
    .I0(w_s1_c7_n47_l0_o5), .I1(w_s1_c7_n48_l0_o5), .I2(w_s1_c7_n49_l0_o5), .I3(w_lc_s2_c5_n0_c6_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c8_maj, w_lc_s2_c5_n0_c8_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c8_lut (
    .O5(w_lc_s2_c5_n0_c8_maj), .O6(w_lc_s2_c5_n0_c8_par),
    .I0(w_s1_c7_n47_l0_o6), .I1(w_s1_c7_n48_l0_o6), .I2(w_s1_c7_n49_l0_o6), .I3(w_lc_s2_c5_n0_c7_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c9_maj, w_lc_s2_c5_n0_c9_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c9_lut (
    .O5(w_lc_s2_c5_n0_c9_maj), .O6(w_lc_s2_c5_n0_c9_par),
    .I0(w_s1_c8_n50_l0_o6), .I1(w_s1_c9_n51_l0_o5), .I2(w_s1_c9_n52_l0_o5), .I3(w_lc_s2_c5_n0_c8_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c10_maj, w_lc_s2_c5_n0_c10_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c10_lut (
    .O5(w_lc_s2_c5_n0_c10_maj), .O6(w_lc_s2_c5_n0_c10_par),
    .I0(w_s1_c9_n51_l0_o6), .I1(w_s1_c9_n52_l0_o6), .I2(w_s1_c9_n53_l0_o6), .I3(w_lc_s2_c5_n0_c9_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c11_maj, w_lc_s2_c5_n0_c11_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c11_lut (
    .O5(w_lc_s2_c5_n0_c11_maj), .O6(w_lc_s2_c5_n0_c11_par),
    .I0(w_s1_c10_n54_l0_o6), .I1(w_s1_c10_n55_l0_o6), .I2(w_s1_c10_n56_l0_o6), .I3(w_lc_s2_c5_n0_c10_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c12_maj, w_lc_s2_c5_n0_c12_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c12_lut (
    .O5(w_lc_s2_c5_n0_c12_maj), .O6(w_lc_s2_c5_n0_c12_par),
    .I0(w_s1_c11_n57_l0_o6), .I1(w_s1_c11_n58_l0_o6), .I2(w_s1_c11_n59_l0_o6), .I3(w_lc_s2_c5_n0_c11_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c13_maj, w_lc_s2_c5_n0_c13_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c13_lut (
    .O5(w_lc_s2_c5_n0_c13_maj), .O6(w_lc_s2_c5_n0_c13_par),
    .I0(w_s1_c12_n60_l0_o6), .I1(w_s1_c12_n61_l0_o6), .I2(w_s1_c12_n62_l0_o6), .I3(w_lc_s2_c5_n0_c12_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c14_maj, w_lc_s2_c5_n0_c14_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c14_lut (
    .O5(w_lc_s2_c5_n0_c14_maj), .O6(w_lc_s2_c5_n0_c14_par),
    .I0(w_s1_c13_n64_l0_o6), .I1(w_s1_c13_n65_l0_o6), .I2(w_s1_c13_n66_l0_o6), .I3(w_lc_s2_c5_n0_c13_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c15_maj, w_lc_s2_c5_n0_c15_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c15_lut (
    .O5(w_lc_s2_c5_n0_c15_maj), .O6(w_lc_s2_c5_n0_c15_par),
    .I0(w_s1_c14_n68_l0_o6), .I1(w_s1_c14_n69_l0_o6), .I2(w_s1_c14_n70_l0_o6), .I3(w_lc_s2_c5_n0_c14_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c16_maj, w_lc_s2_c5_n0_c16_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c16_lut (
    .O5(w_lc_s2_c5_n0_c16_maj), .O6(w_lc_s2_c5_n0_c16_par),
    .I0(w_s1_c15_n73_l0_o6), .I1(w_s1_c15_n74_l0_o6), .I2(w_s1_c15_n75_l0_o6), .I3(w_lc_s2_c5_n0_c15_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c17_maj, w_lc_s2_c5_n0_c17_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c17_lut (
    .O5(w_lc_s2_c5_n0_c17_maj), .O6(w_lc_s2_c5_n0_c17_par),
    .I0(w_s1_c16_n77_l0_o6), .I1(w_s1_c16_n78_l0_o6), .I2(w_s1_c16_n79_l0_o6), .I3(w_lc_s2_c5_n0_c16_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c5_n0_c18_maj, w_lc_s2_c5_n0_c18_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c5_n0_c18_lut (
    .O5(w_lc_s2_c5_n0_c18_maj), .O6(w_lc_s2_c5_n0_c18_par),
    .I0(w_s1_c17_n82_l0_o6), .I1(w_s1_c17_n83_l0_o6), .I2(w_s1_c17_n84_l0_o6), .I3(w_lc_s2_c5_n0_c17_maj),
    .I4(1'b1), .I5(1'b1));
  wire [3:0] cy_co_lc_s2_c5_n0_0, cy_o_lc_s2_c5_n0_0;
  CARRY4 u_lc_s2_c5_n0_cy_0 (
    .CO(cy_co_lc_s2_c5_n0_0), .O(cy_o_lc_s2_c5_n0_0),
    .CI(1'b0), .CYINIT(1'b0),
    .DI({ w_lc_s2_c5_n0_c7_maj, w_lc_s2_c5_n0_c6_maj, w_lc_s2_c5_n0_c5_maj, w_s1_c4_n45_l0_o6 }), .S({ w_lc_s2_c5_n0_c8_par, w_lc_s2_c5_n0_c7_par, w_lc_s2_c5_n0_c6_par, w_lc_s2_c5_n0_c5_par }));
  wire w_lc_s2_c5_n0_c5_sum;
  assign w_lc_s2_c5_n0_c5_sum = cy_o_lc_s2_c5_n0_0[0];
  wire w_lc_s2_c5_n0_c6_sum;
  assign w_lc_s2_c5_n0_c6_sum = cy_o_lc_s2_c5_n0_0[1];
  wire w_lc_s2_c5_n0_c7_sum;
  assign w_lc_s2_c5_n0_c7_sum = cy_o_lc_s2_c5_n0_0[2];
  wire w_lc_s2_c5_n0_c8_sum;
  assign w_lc_s2_c5_n0_c8_sum = cy_o_lc_s2_c5_n0_0[3];
  wire [3:0] cy_co_lc_s2_c5_n0_1, cy_o_lc_s2_c5_n0_1;
  CARRY4 u_lc_s2_c5_n0_cy_1 (
    .CO(cy_co_lc_s2_c5_n0_1), .O(cy_o_lc_s2_c5_n0_1),
    .CI(cy_co_lc_s2_c5_n0_0[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c5_n0_c11_maj, w_lc_s2_c5_n0_c10_maj, w_lc_s2_c5_n0_c9_maj, w_lc_s2_c5_n0_c8_maj }), .S({ w_lc_s2_c5_n0_c12_par, w_lc_s2_c5_n0_c11_par, w_lc_s2_c5_n0_c10_par, w_lc_s2_c5_n0_c9_par }));
  wire w_lc_s2_c5_n0_c9_sum;
  assign w_lc_s2_c5_n0_c9_sum = cy_o_lc_s2_c5_n0_1[0];
  wire w_lc_s2_c5_n0_c10_sum;
  assign w_lc_s2_c5_n0_c10_sum = cy_o_lc_s2_c5_n0_1[1];
  wire w_lc_s2_c5_n0_c11_sum;
  assign w_lc_s2_c5_n0_c11_sum = cy_o_lc_s2_c5_n0_1[2];
  wire w_lc_s2_c5_n0_c12_sum;
  assign w_lc_s2_c5_n0_c12_sum = cy_o_lc_s2_c5_n0_1[3];
  wire [3:0] cy_co_lc_s2_c5_n0_2, cy_o_lc_s2_c5_n0_2;
  CARRY4 u_lc_s2_c5_n0_cy_2 (
    .CO(cy_co_lc_s2_c5_n0_2), .O(cy_o_lc_s2_c5_n0_2),
    .CI(cy_co_lc_s2_c5_n0_1[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c5_n0_c15_maj, w_lc_s2_c5_n0_c14_maj, w_lc_s2_c5_n0_c13_maj, w_lc_s2_c5_n0_c12_maj }), .S({ w_lc_s2_c5_n0_c16_par, w_lc_s2_c5_n0_c15_par, w_lc_s2_c5_n0_c14_par, w_lc_s2_c5_n0_c13_par }));
  wire w_lc_s2_c5_n0_c13_sum;
  assign w_lc_s2_c5_n0_c13_sum = cy_o_lc_s2_c5_n0_2[0];
  wire w_lc_s2_c5_n0_c14_sum;
  assign w_lc_s2_c5_n0_c14_sum = cy_o_lc_s2_c5_n0_2[1];
  wire w_lc_s2_c5_n0_c15_sum;
  assign w_lc_s2_c5_n0_c15_sum = cy_o_lc_s2_c5_n0_2[2];
  wire w_lc_s2_c5_n0_c16_sum;
  assign w_lc_s2_c5_n0_c16_sum = cy_o_lc_s2_c5_n0_2[3];
  wire [3:0] cy_co_lc_s2_c5_n0_3, cy_o_lc_s2_c5_n0_3;
  CARRY4 u_lc_s2_c5_n0_cy_3 (
    .CO(cy_co_lc_s2_c5_n0_3), .O(cy_o_lc_s2_c5_n0_3),
    .CI(cy_co_lc_s2_c5_n0_2[3]), .CYINIT(1'b0),
    .DI({ 1'b0, 1'b0, w_lc_s2_c5_n0_c17_maj, w_lc_s2_c5_n0_c16_maj }), .S({ 1'b0, 1'b0, w_lc_s2_c5_n0_c18_par, w_lc_s2_c5_n0_c17_par }));
  wire w_lc_s2_c5_n0_c17_sum;
  assign w_lc_s2_c5_n0_c17_sum = cy_o_lc_s2_c5_n0_3[0];
  wire w_lc_s2_c5_n0_c18_sum;
  assign w_lc_s2_c5_n0_c18_sum = cy_o_lc_s2_c5_n0_3[1];
  wire w_lc_s2_c8_n1_c8_maj, w_lc_s2_c8_n1_c8_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c8_lut (
    .O5(w_lc_s2_c8_n1_c8_maj), .O6(w_lc_s2_c8_n1_c8_par),
    .I0(w_s0_c8_n7_l0), .I1(w_s0_c8_n8_l0_o5), .I2(w_s0_c8_n9_l0_o5), .I3(w_s1_c8_n50_l0_o5),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c9_maj, w_lc_s2_c8_n1_c9_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c9_lut (
    .O5(w_lc_s2_c8_n1_c9_maj), .O6(w_lc_s2_c8_n1_c9_par),
    .I0(w_s1_c9_n53_l0_o5), .I1(w_s0_c9_n10_l0_o5), .I2(w_s0_c9_n11_l0_o5), .I3(w_lc_s2_c8_n1_c8_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c10_maj, w_lc_s2_c8_n1_c10_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c10_lut (
    .O5(w_lc_s2_c8_n1_c10_maj), .O6(w_lc_s2_c8_n1_c10_par),
    .I0(w_s1_c10_n54_l0_o5), .I1(w_s1_c10_n55_l0_o5), .I2(w_s1_c10_n56_l0_o5), .I3(w_lc_s2_c8_n1_c9_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c11_maj, w_lc_s2_c8_n1_c11_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c11_lut (
    .O5(w_lc_s2_c8_n1_c11_maj), .O6(w_lc_s2_c8_n1_c11_par),
    .I0(w_s1_c11_n57_l0_o5), .I1(w_s1_c11_n58_l0_o5), .I2(w_s1_c11_n59_l0_o5), .I3(w_lc_s2_c8_n1_c10_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c12_maj, w_lc_s2_c8_n1_c12_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c12_lut (
    .O5(w_lc_s2_c8_n1_c12_maj), .O6(w_lc_s2_c8_n1_c12_par),
    .I0(w_s1_c12_n60_l0_o5), .I1(w_s1_c12_n61_l0_o5), .I2(w_s1_c12_n62_l0_o5), .I3(w_lc_s2_c8_n1_c11_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c13_maj, w_lc_s2_c8_n1_c13_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c13_lut (
    .O5(w_lc_s2_c8_n1_c13_maj), .O6(w_lc_s2_c8_n1_c13_par),
    .I0(w_s1_c12_n63_l0_o6), .I1(w_s1_c13_n64_l0_o5), .I2(w_s1_c13_n65_l0_o5), .I3(w_lc_s2_c8_n1_c12_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c14_maj, w_lc_s2_c8_n1_c14_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c14_lut (
    .O5(w_lc_s2_c8_n1_c14_maj), .O6(w_lc_s2_c8_n1_c14_par),
    .I0(w_s1_c13_n67_l0_o6), .I1(w_s1_c14_n68_l0_o5), .I2(w_s1_c14_n69_l0_o5), .I3(w_lc_s2_c8_n1_c13_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c15_maj, w_lc_s2_c8_n1_c15_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c15_lut (
    .O5(w_lc_s2_c8_n1_c15_maj), .O6(w_lc_s2_c8_n1_c15_par),
    .I0(w_s1_c14_n71_l0_o6), .I1(w_s1_c14_n72_l0_o6), .I2(w_s1_c15_n73_l0_o5), .I3(w_lc_s2_c8_n1_c14_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c16_maj, w_lc_s2_c8_n1_c16_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c16_lut (
    .O5(w_lc_s2_c8_n1_c16_maj), .O6(w_lc_s2_c8_n1_c16_par),
    .I0(w_s1_c15_n76_l0_o6), .I1(w_s1_c16_n77_l0_o5), .I2(w_s1_c16_n78_l0_o5), .I3(w_lc_s2_c8_n1_c15_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c17_maj, w_lc_s2_c8_n1_c17_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c17_lut (
    .O5(w_lc_s2_c8_n1_c17_maj), .O6(w_lc_s2_c8_n1_c17_par),
    .I0(w_s1_c16_n80_l0_o6), .I1(w_s1_c16_n81_l0_o6), .I2(w_s1_c17_n82_l0_o5), .I3(w_lc_s2_c8_n1_c16_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c18_maj, w_lc_s2_c8_n1_c18_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c18_lut (
    .O5(w_lc_s2_c8_n1_c18_maj), .O6(w_lc_s2_c8_n1_c18_par),
    .I0(w_s1_c17_n85_l0_o6), .I1(w_s1_c18_n86_l0_o5), .I2(w_s1_c18_n87_l0_o5), .I3(w_lc_s2_c8_n1_c17_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c19_maj, w_lc_s2_c8_n1_c19_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c19_lut (
    .O5(w_lc_s2_c8_n1_c19_maj), .O6(w_lc_s2_c8_n1_c19_par),
    .I0(w_s1_c18_n86_l0_o6), .I1(w_s1_c18_n87_l0_o6), .I2(w_s1_c19_n88_l0_o5), .I3(w_lc_s2_c8_n1_c18_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c20_maj, w_lc_s2_c8_n1_c20_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c20_lut (
    .O5(w_lc_s2_c8_n1_c20_maj), .O6(w_lc_s2_c8_n1_c20_par),
    .I0(w_s1_c19_n88_l0_o6), .I1(w_s1_c19_n89_l0_o6), .I2(w_s1_c19_n90_l0_o6), .I3(w_lc_s2_c8_n1_c19_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c21_maj, w_lc_s2_c8_n1_c21_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c21_lut (
    .O5(w_lc_s2_c8_n1_c21_maj), .O6(w_lc_s2_c8_n1_c21_par),
    .I0(w_s1_c20_n91_l0_o6), .I1(w_s1_c20_n92_l0_o6), .I2(w_s1_c20_n93_l0_o6), .I3(w_lc_s2_c8_n1_c20_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c8_n1_c22_maj, w_lc_s2_c8_n1_c22_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c8_n1_c22_lut (
    .O5(w_lc_s2_c8_n1_c22_maj), .O6(w_lc_s2_c8_n1_c22_par),
    .I0(w_s1_c21_n94_l0_o6), .I1(w_s1_c21_n95_l0_o6), .I2(w_s1_c21_n96_l0_o6), .I3(w_lc_s2_c8_n1_c21_maj),
    .I4(1'b1), .I5(1'b1));
  wire [3:0] cy_co_lc_s2_c8_n1_0, cy_o_lc_s2_c8_n1_0;
  CARRY4 u_lc_s2_c8_n1_cy_0 (
    .CO(cy_co_lc_s2_c8_n1_0), .O(cy_o_lc_s2_c8_n1_0),
    .CI(1'b0), .CYINIT(1'b0),
    .DI({ w_lc_s2_c8_n1_c10_maj, w_lc_s2_c8_n1_c9_maj, w_lc_s2_c8_n1_c8_maj, w_s1_c8_n50_l0_o5 }), .S({ w_lc_s2_c8_n1_c11_par, w_lc_s2_c8_n1_c10_par, w_lc_s2_c8_n1_c9_par, w_lc_s2_c8_n1_c8_par }));
  wire w_lc_s2_c8_n1_c8_sum;
  assign w_lc_s2_c8_n1_c8_sum = cy_o_lc_s2_c8_n1_0[0];
  wire w_lc_s2_c8_n1_c9_sum;
  assign w_lc_s2_c8_n1_c9_sum = cy_o_lc_s2_c8_n1_0[1];
  wire w_lc_s2_c8_n1_c10_sum;
  assign w_lc_s2_c8_n1_c10_sum = cy_o_lc_s2_c8_n1_0[2];
  wire w_lc_s2_c8_n1_c11_sum;
  assign w_lc_s2_c8_n1_c11_sum = cy_o_lc_s2_c8_n1_0[3];
  wire [3:0] cy_co_lc_s2_c8_n1_1, cy_o_lc_s2_c8_n1_1;
  CARRY4 u_lc_s2_c8_n1_cy_1 (
    .CO(cy_co_lc_s2_c8_n1_1), .O(cy_o_lc_s2_c8_n1_1),
    .CI(cy_co_lc_s2_c8_n1_0[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c8_n1_c14_maj, w_lc_s2_c8_n1_c13_maj, w_lc_s2_c8_n1_c12_maj, w_lc_s2_c8_n1_c11_maj }), .S({ w_lc_s2_c8_n1_c15_par, w_lc_s2_c8_n1_c14_par, w_lc_s2_c8_n1_c13_par, w_lc_s2_c8_n1_c12_par }));
  wire w_lc_s2_c8_n1_c12_sum;
  assign w_lc_s2_c8_n1_c12_sum = cy_o_lc_s2_c8_n1_1[0];
  wire w_lc_s2_c8_n1_c13_sum;
  assign w_lc_s2_c8_n1_c13_sum = cy_o_lc_s2_c8_n1_1[1];
  wire w_lc_s2_c8_n1_c14_sum;
  assign w_lc_s2_c8_n1_c14_sum = cy_o_lc_s2_c8_n1_1[2];
  wire w_lc_s2_c8_n1_c15_sum;
  assign w_lc_s2_c8_n1_c15_sum = cy_o_lc_s2_c8_n1_1[3];
  wire [3:0] cy_co_lc_s2_c8_n1_2, cy_o_lc_s2_c8_n1_2;
  CARRY4 u_lc_s2_c8_n1_cy_2 (
    .CO(cy_co_lc_s2_c8_n1_2), .O(cy_o_lc_s2_c8_n1_2),
    .CI(cy_co_lc_s2_c8_n1_1[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c8_n1_c18_maj, w_lc_s2_c8_n1_c17_maj, w_lc_s2_c8_n1_c16_maj, w_lc_s2_c8_n1_c15_maj }), .S({ w_lc_s2_c8_n1_c19_par, w_lc_s2_c8_n1_c18_par, w_lc_s2_c8_n1_c17_par, w_lc_s2_c8_n1_c16_par }));
  wire w_lc_s2_c8_n1_c16_sum;
  assign w_lc_s2_c8_n1_c16_sum = cy_o_lc_s2_c8_n1_2[0];
  wire w_lc_s2_c8_n1_c17_sum;
  assign w_lc_s2_c8_n1_c17_sum = cy_o_lc_s2_c8_n1_2[1];
  wire w_lc_s2_c8_n1_c18_sum;
  assign w_lc_s2_c8_n1_c18_sum = cy_o_lc_s2_c8_n1_2[2];
  wire w_lc_s2_c8_n1_c19_sum;
  assign w_lc_s2_c8_n1_c19_sum = cy_o_lc_s2_c8_n1_2[3];
  wire [3:0] cy_co_lc_s2_c8_n1_3, cy_o_lc_s2_c8_n1_3;
  CARRY4 u_lc_s2_c8_n1_cy_3 (
    .CO(cy_co_lc_s2_c8_n1_3), .O(cy_o_lc_s2_c8_n1_3),
    .CI(cy_co_lc_s2_c8_n1_2[3]), .CYINIT(1'b0),
    .DI({ 1'b0, w_lc_s2_c8_n1_c21_maj, w_lc_s2_c8_n1_c20_maj, w_lc_s2_c8_n1_c19_maj }), .S({ 1'b0, w_lc_s2_c8_n1_c22_par, w_lc_s2_c8_n1_c21_par, w_lc_s2_c8_n1_c20_par }));
  wire w_lc_s2_c8_n1_c20_sum;
  assign w_lc_s2_c8_n1_c20_sum = cy_o_lc_s2_c8_n1_3[0];
  wire w_lc_s2_c8_n1_c21_sum;
  assign w_lc_s2_c8_n1_c21_sum = cy_o_lc_s2_c8_n1_3[1];
  wire w_lc_s2_c8_n1_c22_sum;
  assign w_lc_s2_c8_n1_c22_sum = cy_o_lc_s2_c8_n1_3[2];
  wire w_lc_s2_c13_n2_c13_maj, w_lc_s2_c13_n2_c13_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c13_lut (
    .O5(w_lc_s2_c13_n2_c13_maj), .O6(w_lc_s2_c13_n2_c13_par),
    .I0(w_s1_c13_n67_l0_o5), .I1(w_s0_c13_n19_l0_o5), .I2(w_s0_c13_n20_l0_o5), .I3(w_s1_c13_n66_l0_o5),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c14_maj, w_lc_s2_c13_n2_c14_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c14_lut (
    .O5(w_lc_s2_c13_n2_c14_maj), .O6(w_lc_s2_c13_n2_c14_par),
    .I0(w_s1_c14_n70_l0_o5), .I1(w_s1_c14_n71_l0_o5), .I2(w_s1_c14_n72_l0_o5), .I3(w_lc_s2_c13_n2_c13_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c15_maj, w_lc_s2_c13_n2_c15_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c15_lut (
    .O5(w_lc_s2_c13_n2_c15_maj), .O6(w_lc_s2_c13_n2_c15_par),
    .I0(w_s1_c15_n74_l0_o5), .I1(w_s1_c15_n75_l0_o5), .I2(w_s1_c15_n76_l0_o5), .I3(w_lc_s2_c13_n2_c14_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c16_maj, w_lc_s2_c13_n2_c16_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c16_lut (
    .O5(w_lc_s2_c13_n2_c16_maj), .O6(w_lc_s2_c13_n2_c16_par),
    .I0(w_s1_c16_n79_l0_o5), .I1(w_s1_c16_n80_l0_o5), .I2(w_s1_c16_n81_l0_o5), .I3(w_lc_s2_c13_n2_c15_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c17_maj, w_lc_s2_c13_n2_c17_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c17_lut (
    .O5(w_lc_s2_c13_n2_c17_maj), .O6(w_lc_s2_c13_n2_c17_par),
    .I0(w_s1_c17_n83_l0_o5), .I1(w_s1_c17_n84_l0_o5), .I2(w_s1_c17_n85_l0_o5), .I3(w_lc_s2_c13_n2_c16_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c18_maj, w_lc_s2_c13_n2_c18_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c18_lut (
    .O5(w_lc_s2_c13_n2_c18_maj), .O6(w_lc_s2_c13_n2_c18_par),
    .I0(w_s0_c18_n30_l0), .I1(w_s0_c18_n31_l0), .I2(w_s0_c18_n32_l0), .I3(w_lc_s2_c13_n2_c17_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c19_maj, w_lc_s2_c13_n2_c19_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c19_lut (
    .O5(w_lc_s2_c13_n2_c19_maj), .O6(w_lc_s2_c13_n2_c19_par),
    .I0(w_s1_c19_n89_l0_o5), .I1(w_s1_c19_n90_l0_o5), .I2(w_s0_c19_n33_l0), .I3(w_lc_s2_c13_n2_c18_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c20_maj, w_lc_s2_c13_n2_c20_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c20_lut (
    .O5(w_lc_s2_c13_n2_c20_maj), .O6(w_lc_s2_c13_n2_c20_par),
    .I0(w_s1_c20_n91_l0_o5), .I1(w_s1_c20_n92_l0_o5), .I2(w_s1_c20_n93_l0_o5), .I3(w_lc_s2_c13_n2_c19_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c21_maj, w_lc_s2_c13_n2_c21_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c21_lut (
    .O5(w_lc_s2_c13_n2_c21_maj), .O6(w_lc_s2_c13_n2_c21_par),
    .I0(w_s1_c21_n94_l0_o5), .I1(w_s1_c21_n95_l0_o5), .I2(w_s1_c21_n96_l0_o5), .I3(w_lc_s2_c13_n2_c20_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c22_maj, w_lc_s2_c13_n2_c22_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c22_lut (
    .O5(w_lc_s2_c13_n2_c22_maj), .O6(w_lc_s2_c13_n2_c22_par),
    .I0(w_s1_c22_n97_l0_o5), .I1(w_s0_c22_n38_l0), .I2(w_s0_c22_n39_l0), .I3(w_lc_s2_c13_n2_c21_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c23_maj, w_lc_s2_c13_n2_c23_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c23_lut (
    .O5(w_lc_s2_c13_n2_c23_maj), .O6(w_lc_s2_c13_n2_c23_par),
    .I0(w_s1_c22_n97_l0_o6), .I1(w_s1_c23_n98_l0_o5), .I2(w_s1_c23_n99_l0_o5), .I3(w_lc_s2_c13_n2_c22_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c24_maj, w_lc_s2_c13_n2_c24_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c24_lut (
    .O5(w_lc_s2_c13_n2_c24_maj), .O6(w_lc_s2_c13_n2_c24_par),
    .I0(w_s1_c23_n98_l0_o6), .I1(w_s1_c23_n99_l0_o6), .I2(w_s1_c24_n100_l0_o5), .I3(w_lc_s2_c13_n2_c23_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c25_maj, w_lc_s2_c13_n2_c25_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c25_lut (
    .O5(w_lc_s2_c13_n2_c25_maj), .O6(w_lc_s2_c13_n2_c25_par),
    .I0(w_s1_c24_n100_l0_o6), .I1(w_s1_c24_n101_l0_o6), .I2(w_s1_c25_n102_l0_o5), .I3(w_lc_s2_c13_n2_c24_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c26_maj, w_lc_s2_c13_n2_c26_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c26_lut (
    .O5(w_lc_s2_c13_n2_c26_maj), .O6(w_lc_s2_c13_n2_c26_par),
    .I0(w_s1_c25_n102_l0_o6), .I1(w_s1_c26_n103_l0_o5), .I2(w_s0_c26_n43_l0), .I3(w_lc_s2_c13_n2_c25_maj),
    .I4(1'b1), .I5(1'b1));
  wire w_lc_s2_c13_n2_c27_maj, w_lc_s2_c13_n2_c27_par;
  LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u_lc_s2_c13_n2_c27_lut (
    .O5(w_lc_s2_c13_n2_c27_maj), .O6(w_lc_s2_c13_n2_c27_par),
    .I0(w_s1_c26_n103_l0_o6), .I1(w_s0_c26_n43_l1), .I2(w_s0_c27_n44_l0), .I3(w_lc_s2_c13_n2_c26_maj),
    .I4(1'b1), .I5(1'b1));
  wire [3:0] cy_co_lc_s2_c13_n2_0, cy_o_lc_s2_c13_n2_0;
  CARRY4 u_lc_s2_c13_n2_cy_0 (
    .CO(cy_co_lc_s2_c13_n2_0), .O(cy_o_lc_s2_c13_n2_0),
    .CI(1'b0), .CYINIT(1'b0),
    .DI({ w_lc_s2_c13_n2_c15_maj, w_lc_s2_c13_n2_c14_maj, w_lc_s2_c13_n2_c13_maj, w_s1_c13_n66_l0_o5 }), .S({ w_lc_s2_c13_n2_c16_par, w_lc_s2_c13_n2_c15_par, w_lc_s2_c13_n2_c14_par, w_lc_s2_c13_n2_c13_par }));
  wire w_lc_s2_c13_n2_c13_sum;
  assign w_lc_s2_c13_n2_c13_sum = cy_o_lc_s2_c13_n2_0[0];
  wire w_lc_s2_c13_n2_c14_sum;
  assign w_lc_s2_c13_n2_c14_sum = cy_o_lc_s2_c13_n2_0[1];
  wire w_lc_s2_c13_n2_c15_sum;
  assign w_lc_s2_c13_n2_c15_sum = cy_o_lc_s2_c13_n2_0[2];
  wire w_lc_s2_c13_n2_c16_sum;
  assign w_lc_s2_c13_n2_c16_sum = cy_o_lc_s2_c13_n2_0[3];
  wire [3:0] cy_co_lc_s2_c13_n2_1, cy_o_lc_s2_c13_n2_1;
  CARRY4 u_lc_s2_c13_n2_cy_1 (
    .CO(cy_co_lc_s2_c13_n2_1), .O(cy_o_lc_s2_c13_n2_1),
    .CI(cy_co_lc_s2_c13_n2_0[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c13_n2_c19_maj, w_lc_s2_c13_n2_c18_maj, w_lc_s2_c13_n2_c17_maj, w_lc_s2_c13_n2_c16_maj }), .S({ w_lc_s2_c13_n2_c20_par, w_lc_s2_c13_n2_c19_par, w_lc_s2_c13_n2_c18_par, w_lc_s2_c13_n2_c17_par }));
  wire w_lc_s2_c13_n2_c17_sum;
  assign w_lc_s2_c13_n2_c17_sum = cy_o_lc_s2_c13_n2_1[0];
  wire w_lc_s2_c13_n2_c18_sum;
  assign w_lc_s2_c13_n2_c18_sum = cy_o_lc_s2_c13_n2_1[1];
  wire w_lc_s2_c13_n2_c19_sum;
  assign w_lc_s2_c13_n2_c19_sum = cy_o_lc_s2_c13_n2_1[2];
  wire w_lc_s2_c13_n2_c20_sum;
  assign w_lc_s2_c13_n2_c20_sum = cy_o_lc_s2_c13_n2_1[3];
  wire [3:0] cy_co_lc_s2_c13_n2_2, cy_o_lc_s2_c13_n2_2;
  CARRY4 u_lc_s2_c13_n2_cy_2 (
    .CO(cy_co_lc_s2_c13_n2_2), .O(cy_o_lc_s2_c13_n2_2),
    .CI(cy_co_lc_s2_c13_n2_1[3]), .CYINIT(1'b0),
    .DI({ w_lc_s2_c13_n2_c23_maj, w_lc_s2_c13_n2_c22_maj, w_lc_s2_c13_n2_c21_maj, w_lc_s2_c13_n2_c20_maj }), .S({ w_lc_s2_c13_n2_c24_par, w_lc_s2_c13_n2_c23_par, w_lc_s2_c13_n2_c22_par, w_lc_s2_c13_n2_c21_par }));
  wire w_lc_s2_c13_n2_c21_sum;
  assign w_lc_s2_c13_n2_c21_sum = cy_o_lc_s2_c13_n2_2[0];
  wire w_lc_s2_c13_n2_c22_sum;
  assign w_lc_s2_c13_n2_c22_sum = cy_o_lc_s2_c13_n2_2[1];
  wire w_lc_s2_c13_n2_c23_sum;
  assign w_lc_s2_c13_n2_c23_sum = cy_o_lc_s2_c13_n2_2[2];
  wire w_lc_s2_c13_n2_c24_sum;
  assign w_lc_s2_c13_n2_c24_sum = cy_o_lc_s2_c13_n2_2[3];
  wire [3:0] cy_co_lc_s2_c13_n2_3, cy_o_lc_s2_c13_n2_3;
  CARRY4 u_lc_s2_c13_n2_cy_3 (
    .CO(cy_co_lc_s2_c13_n2_3), .O(cy_o_lc_s2_c13_n2_3),
    .CI(cy_co_lc_s2_c13_n2_2[3]), .CYINIT(1'b0),
    .DI({ 1'b0, w_lc_s2_c13_n2_c26_maj, w_lc_s2_c13_n2_c25_maj, w_lc_s2_c13_n2_c24_maj }), .S({ 1'b0, w_lc_s2_c13_n2_c27_par, w_lc_s2_c13_n2_c26_par, w_lc_s2_c13_n2_c25_par }));
  wire w_lc_s2_c13_n2_c25_sum;
  assign w_lc_s2_c13_n2_c25_sum = cy_o_lc_s2_c13_n2_3[0];
  wire w_lc_s2_c13_n2_c26_sum;
  assign w_lc_s2_c13_n2_c26_sum = cy_o_lc_s2_c13_n2_3[1];
  wire w_lc_s2_c13_n2_c27_sum;
  assign w_lc_s2_c13_n2_c27_sum = cy_o_lc_s2_c13_n2_3[2];
  wire w_s2_c24_n105_l0_o5, w_s2_c24_n105_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s2_c24_n105_l0 (
    .O5(w_s2_c24_n105_l0_o5), .O6(w_s2_c24_n105_l0_o6),
    .I0(a[11]), .I1(b[13]), .I2(a[10]), .I3(b[14]),
    .I4(w_s1_c24_n101_l0_o5), .I5(1'b1));
  wire w_s3_c6_n106_l0_o5, w_s3_c6_n106_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s3_c6_n106_l0 (
    .O5(w_s3_c6_n106_l0_o5), .O6(w_s3_c6_n106_l0_o6),
    .I0(a[1]), .I1(b[5]), .I2(a[0]), .I3(b[6]),
    .I4(w_lc_s2_c5_n0_c6_sum), .I5(1'b1));
  wire w_s3_c10_n107_l0_o5, w_s3_c10_n107_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s3_c10_n107_l0 (
    .O5(w_s3_c10_n107_l0_o5), .O6(w_s3_c10_n107_l0_o6),
    .I0(a[1]), .I1(b[9]), .I2(a[0]), .I3(b[10]),
    .I4(w_lc_s2_c5_n0_c10_sum), .I5(1'b1));
  wire w_s3_c11_n108_l0_o5, w_s3_c11_n108_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s3_c11_n108_l0 (
    .O5(w_s3_c11_n108_l0_o5), .O6(w_s3_c11_n108_l0_o6),
    .I0(a[0]), .I1(b[11]), .I2(w_lc_s2_c5_n0_c11_sum), .I3(w_lc_s2_c8_n1_c11_sum),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c12_n109_l0_o5, w_s3_c12_n109_l0_o6;
  LUT6_2 #(.INIT(64'hE8E8E8E896969696)) u_s3_c12_n109_l0 (
    .O5(w_s3_c12_n109_l0_o5), .O6(w_s3_c12_n109_l0_o6),
    .I0(w_lc_s2_c5_n0_c12_sum), .I1(w_lc_s2_c8_n1_c12_sum), .I2(w_s1_c12_n63_l0_o5), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c13_n110_l0_o5, w_s3_c13_n110_l0_o6;
  LUT6_2 #(.INIT(64'hE8E8E8E896969696)) u_s3_c13_n110_l0 (
    .O5(w_s3_c13_n110_l0_o5), .O6(w_s3_c13_n110_l0_o6),
    .I0(w_lc_s2_c5_n0_c13_sum), .I1(w_lc_s2_c8_n1_c13_sum), .I2(w_lc_s2_c13_n2_c13_sum), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c14_n111_l0_o5, w_s3_c14_n111_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s3_c14_n111_l0 (
    .O5(w_s3_c14_n111_l0_o5), .O6(w_s3_c14_n111_l0_o6),
    .I0(w_lc_s2_c5_n0_c14_sum), .I1(w_lc_s2_c8_n1_c14_sum), .I2(w_lc_s2_c13_n2_c14_sum), .I3(w_lc_s2_c5_n0_c15_sum),
    .I4(w_lc_s2_c8_n1_c15_sum), .I5(1'b1));
  wire w_s3_c14_n111_l1_o5, w_s3_c14_n111_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s3_c14_n111_l1 (
    .O5(w_s3_c14_n111_l1_o5), .O6(w_s3_c14_n111_l1_o6),
    .I0(w_lc_s2_c5_n0_c14_sum), .I1(w_lc_s2_c8_n1_c14_sum), .I2(w_lc_s2_c13_n2_c14_sum), .I3(w_lc_s2_c5_n0_c15_sum),
    .I4(w_lc_s2_c8_n1_c15_sum), .I5(1'b1));
  wire w_s3_c16_n112_l0_o5, w_s3_c16_n112_l0_o6;
  LUT6_2 #(.INIT(64'hE8E8E8E896969696)) u_s3_c16_n112_l0 (
    .O5(w_s3_c16_n112_l0_o5), .O6(w_s3_c16_n112_l0_o6),
    .I0(w_lc_s2_c5_n0_c16_sum), .I1(w_lc_s2_c8_n1_c16_sum), .I2(w_lc_s2_c13_n2_c16_sum), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c17_n113_l0_o5, w_s3_c17_n113_l0_o6;
  LUT6_2 #(.INIT(64'hE8E8E8E896969696)) u_s3_c17_n113_l0 (
    .O5(w_s3_c17_n113_l0_o5), .O6(w_s3_c17_n113_l0_o6),
    .I0(w_lc_s2_c5_n0_c17_sum), .I1(w_lc_s2_c8_n1_c17_sum), .I2(w_lc_s2_c13_n2_c17_sum), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c18_n114_l0_o5, w_s3_c18_n114_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s3_c18_n114_l0 (
    .O5(w_s3_c18_n114_l0_o5), .O6(w_s3_c18_n114_l0_o6),
    .I0(w_lc_s2_c5_n0_c18_sum), .I1(w_lc_s2_c8_n1_c18_sum), .I2(w_lc_s2_c13_n2_c18_sum), .I3(cy_co_lc_s2_c5_n0_3[1]),
    .I4(w_lc_s2_c5_n0_c18_maj), .I5(1'b1));
  wire w_s3_c18_n114_l1_o5, w_s3_c18_n114_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s3_c18_n114_l1 (
    .O5(w_s3_c18_n114_l1_o5), .O6(w_s3_c18_n114_l1_o6),
    .I0(w_lc_s2_c5_n0_c18_sum), .I1(w_lc_s2_c8_n1_c18_sum), .I2(w_lc_s2_c13_n2_c18_sum), .I3(cy_co_lc_s2_c5_n0_3[1]),
    .I4(w_lc_s2_c5_n0_c18_maj), .I5(1'b1));
  wire w_s3_c19_n115_l0_o5, w_s3_c19_n115_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s3_c19_n115_l0 (
    .O5(w_s3_c19_n115_l0_o5), .O6(w_s3_c19_n115_l0_o6),
    .I0(w_lc_s2_c8_n1_c19_sum), .I1(w_lc_s2_c13_n2_c19_sum), .I2(w_s0_c19_n34_l0), .I3(w_lc_s2_c8_n1_c20_sum),
    .I4(w_lc_s2_c13_n2_c20_sum), .I5(1'b1));
  wire w_s3_c19_n115_l1_o5, w_s3_c19_n115_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s3_c19_n115_l1 (
    .O5(w_s3_c19_n115_l1_o5), .O6(w_s3_c19_n115_l1_o6),
    .I0(w_lc_s2_c8_n1_c19_sum), .I1(w_lc_s2_c13_n2_c19_sum), .I2(w_s0_c19_n34_l0), .I3(w_lc_s2_c8_n1_c20_sum),
    .I4(w_lc_s2_c13_n2_c20_sum), .I5(1'b1));
  wire w_s3_c21_n116_l0_o5, w_s3_c21_n116_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s3_c21_n116_l0 (
    .O5(w_s3_c21_n116_l0_o5), .O6(w_s3_c21_n116_l0_o6),
    .I0(a[6]), .I1(b[15]), .I2(w_lc_s2_c8_n1_c21_sum), .I3(w_lc_s2_c13_n2_c21_sum),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c22_n117_l0_o5, w_s3_c22_n117_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s3_c22_n117_l0 (
    .O5(w_s3_c22_n117_l0_o5), .O6(w_s3_c22_n117_l0_o6),
    .I0(a[7]), .I1(b[15]), .I2(w_lc_s2_c8_n1_c22_sum), .I3(w_lc_s2_c13_n2_c22_sum),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c23_n118_l0_o5, w_s3_c23_n118_l0_o6;
  LUT6_2 #(.INIT(64'hE81717E896969696)) u_s3_c23_n118_l0 (
    .O5(w_s3_c23_n118_l0_o5), .O6(w_s3_c23_n118_l0_o6),
    .I0(cy_co_lc_s2_c8_n1_3[2]), .I1(w_lc_s2_c8_n1_c22_maj), .I2(w_lc_s2_c13_n2_c23_sum), .I3(w_lc_s2_c13_n2_c24_sum),
    .I4(w_s2_c24_n105_l0_o5), .I5(1'b1));
  wire w_s3_c23_n118_l1_o5, w_s3_c23_n118_l1_o6;
  LUT6_2 #(.INIT(64'hFFE8E800FFE8E800)) u_s3_c23_n118_l1 (
    .O5(w_s3_c23_n118_l1_o5), .O6(w_s3_c23_n118_l1_o6),
    .I0(cy_co_lc_s2_c8_n1_3[2]), .I1(w_lc_s2_c8_n1_c22_maj), .I2(w_lc_s2_c13_n2_c23_sum), .I3(w_lc_s2_c13_n2_c24_sum),
    .I4(w_s2_c24_n105_l0_o5), .I5(1'b1));
  wire w_s3_c25_n119_l0_o5, w_s3_c25_n119_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s3_c25_n119_l0 (
    .O5(w_s3_c25_n119_l0_o5), .O6(w_s3_c25_n119_l0_o6),
    .I0(a[10]), .I1(b[15]), .I2(w_lc_s2_c13_n2_c25_sum), .I3(w_s2_c24_n105_l0_o6),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c28_n120_l0_o5, w_s3_c28_n120_l0_o6;
  LUT6_2 #(.INIT(64'hF880F88087788778)) u_s3_c28_n120_l0 (
    .O5(w_s3_c28_n120_l0_o5), .O6(w_s3_c28_n120_l0_o6),
    .I0(a[13]), .I1(b[15]), .I2(cy_co_lc_s2_c13_n2_3[2]), .I3(w_lc_s2_c13_n2_c27_maj),
    .I4(1'b0), .I5(1'b1));
  wire w_s3_c29_n121_l0_o5, w_s3_c29_n121_l0_o6;
  LUT6_2 #(.INIT(64'hF888800087777888)) u_s3_c29_n121_l0 (
    .O5(w_s3_c29_n121_l0_o5), .O6(w_s3_c29_n121_l0_o6),
    .I0(a[15]), .I1(b[14]), .I2(a[14]), .I3(b[15]),
    .I4(w_s1_c28_n104_l0_o6), .I5(1'b1));

  // ---- CLA : LUT6_2 (P/G) + CARRY4 chain ----
  wire [27:0] cla_p, cla_g;
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_0 (
    .O5(cla_g[0]), .O6(cla_p[0]),
    .I0(a[0]), .I1(b[3]), .I2(w_s0_c3_n0_l0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_1 (
    .O5(cla_g[1]), .O6(cla_p[1]),
    .I0(w_s1_c4_n45_l0_o5), .I1(w_s0_c4_n2_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_2 (
    .O5(cla_g[2]), .O6(cla_p[2]),
    .I0(a[0]), .I1(b[5]), .I2(w_lc_s2_c5_n0_c5_sum), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_3 (
    .O5(cla_g[3]), .O6(cla_p[3]),
    .I0(w_s3_c6_n106_l0_o5), .I1(w_s0_c6_n5_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_4 (
    .O5(cla_g[4]), .O6(cla_p[4]),
    .I0(w_s3_c6_n106_l0_o6), .I1(w_lc_s2_c5_n0_c7_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_5 (
    .O5(cla_g[5]), .O6(cla_p[5]),
    .I0(w_lc_s2_c5_n0_c8_sum), .I1(w_lc_s2_c8_n1_c8_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_6 (
    .O5(cla_g[6]), .O6(cla_p[6]),
    .I0(w_lc_s2_c5_n0_c9_sum), .I1(w_lc_s2_c8_n1_c9_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_7 (
    .O5(cla_g[7]), .O6(cla_p[7]),
    .I0(w_s3_c10_n107_l0_o5), .I1(w_lc_s2_c8_n1_c10_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_8 (
    .O5(cla_g[8]), .O6(cla_p[8]),
    .I0(w_s3_c10_n107_l0_o6), .I1(w_s3_c11_n108_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_9 (
    .O5(cla_g[9]), .O6(cla_p[9]),
    .I0(w_s3_c11_n108_l0_o6), .I1(w_s3_c12_n109_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_10 (
    .O5(cla_g[10]), .O6(cla_p[10]),
    .I0(w_s3_c12_n109_l0_o6), .I1(w_s3_c13_n110_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_11 (
    .O5(cla_g[11]), .O6(cla_p[11]),
    .I0(w_s3_c13_n110_l0_o6), .I1(w_s3_c14_n111_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_12 (
    .O5(cla_g[12]), .O6(cla_p[12]),
    .I0(w_s3_c14_n111_l0_o6), .I1(w_lc_s2_c13_n2_c15_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_13 (
    .O5(cla_g[13]), .O6(cla_p[13]),
    .I0(w_s3_c14_n111_l1_o5), .I1(w_s3_c16_n112_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_14 (
    .O5(cla_g[14]), .O6(cla_p[14]),
    .I0(w_s3_c16_n112_l0_o6), .I1(w_s3_c17_n113_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_15 (
    .O5(cla_g[15]), .O6(cla_p[15]),
    .I0(w_s3_c17_n113_l0_o6), .I1(w_s3_c18_n114_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_16 (
    .O5(cla_g[16]), .O6(cla_p[16]),
    .I0(w_s3_c18_n114_l0_o6), .I1(w_s3_c19_n115_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_17 (
    .O5(cla_g[17]), .O6(cla_p[17]),
    .I0(w_s3_c18_n114_l1_o5), .I1(w_s3_c19_n115_l0_o6), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_18 (
    .O5(cla_g[18]), .O6(cla_p[18]),
    .I0(w_s3_c19_n115_l1_o5), .I1(w_s3_c21_n116_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_19 (
    .O5(cla_g[19]), .O6(cla_p[19]),
    .I0(w_s3_c21_n116_l0_o6), .I1(w_s3_c22_n117_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_20 (
    .O5(cla_g[20]), .O6(cla_p[20]),
    .I0(w_s3_c22_n117_l0_o6), .I1(w_s3_c23_n118_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_21 (
    .O5(cla_g[21]), .O6(cla_p[21]),
    .I0(a[9]), .I1(b[15]), .I2(w_s3_c23_n118_l0_o6), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_22 (
    .O5(cla_g[22]), .O6(cla_p[22]),
    .I0(w_s3_c23_n118_l1_o5), .I1(w_s3_c25_n119_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_23 (
    .O5(cla_g[23]), .O6(cla_p[23]),
    .I0(w_s3_c25_n119_l0_o6), .I1(w_lc_s2_c13_n2_c26_sum), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_24 (
    .O5(cla_g[24]), .O6(cla_p[24]),
    .I0(a[12]), .I1(b[15]), .I2(w_lc_s2_c13_n2_c27_sum), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_25 (
    .O5(cla_g[25]), .O6(cla_p[25]),
    .I0(w_s3_c28_n120_l0_o5), .I1(w_s1_c28_n104_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h6666666688888888)) u_cla_26 (
    .O5(cla_g[26]), .O6(cla_p[26]),
    .I0(w_s3_c28_n120_l0_o6), .I1(w_s3_c29_n121_l0_o5), .I2(1'b0), .I3(1'b0),
    .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787880808080)) u_cla_27 (
    .O5(cla_g[27]), .O6(cla_p[27]),
    .I0(a[15]), .I1(b[15]), .I2(w_s3_c29_n121_l0_o6), .I3(1'b0),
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
  wire [3:0] cy_co_3, cy_o_3;
  CARRY4 u_cy_3 (
    .CO(cy_co_3), .O(cy_o_3),
    .CI(cy_co_2[3]), .CYINIT(1'b0),
    .DI(cla_g[15:12]), .S(cla_p[15:12]));
  assign r[15] = cy_o_3[0];
  assign r[16] = cy_o_3[1];
  assign r[17] = cy_o_3[2];
  assign r[18] = cy_o_3[3];
  wire [3:0] cy_co_4, cy_o_4;
  CARRY4 u_cy_4 (
    .CO(cy_co_4), .O(cy_o_4),
    .CI(cy_co_3[3]), .CYINIT(1'b0),
    .DI(cla_g[19:16]), .S(cla_p[19:16]));
  assign r[19] = cy_o_4[0];
  assign r[20] = cy_o_4[1];
  assign r[21] = cy_o_4[2];
  assign r[22] = cy_o_4[3];
  wire [3:0] cy_co_5, cy_o_5;
  CARRY4 u_cy_5 (
    .CO(cy_co_5), .O(cy_o_5),
    .CI(cy_co_4[3]), .CYINIT(1'b0),
    .DI(cla_g[23:20]), .S(cla_p[23:20]));
  assign r[23] = cy_o_5[0];
  assign r[24] = cy_o_5[1];
  assign r[25] = cy_o_5[2];
  assign r[26] = cy_o_5[3];
  wire [3:0] cy_co_6, cy_o_6;
  CARRY4 u_cy_6 (
    .CO(cy_co_6), .O(cy_o_6),
    .CI(cy_co_5[3]), .CYINIT(1'b0),
    .DI(cla_g[27:24]), .S(cla_p[27:24]));
  assign r[27] = cy_o_6[0];
  assign r[28] = cy_o_6[1];
  assign r[29] = cy_o_6[2];
  assign r[30] = cy_o_6[3];
  assign r[31] = cy_co_6[3];

endmodule
