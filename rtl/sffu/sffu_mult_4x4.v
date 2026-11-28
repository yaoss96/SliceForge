// SliceForge: ILP-based slice-granular multiplier
// 4 x 4, 12 LUT sites, 1 CARRY8
module sffu_mult_4x4 (
  input  wire [3:0] a,
  input  wire [3:0] b,
  output wire [7:0] r);
  wire n1_R3x3_0;
  wire n2_R3x3_1;
  wire n3_R3x3_2;
  wire n4_R3x3_3;
  wire n5_R3x3_4;
  wire n6_R3x3_5;
  wire n7_C2o1g_0;
  wire n8_C2o1g_1;
  wire n9_C2o1g_0;
  wire n10_C2o1g_1;
  wire n11_C2o1g_0;
  wire n12_C2o1g_1;
  wire n13_ch2_4_p;
  wire n14_ch2_4_m;
  wire n15_ch2_5_p;
  wire n16_ch2_5_m;
  wire n17_ch2_6_p;
  wire n18_ch2_6_m;
  wire n19_ch2_7_p;
  wire n20_ch2_7_m;
  wire n21_sum2_4;
  wire n22_co2_4;
  wire n23_sum2_5;
  wire n24_co2_5;
  wire n25_sum2_6;
  wire n26_co2_6;
  wire n27_sum2_7;
  wire n28_co2_7;
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u0 (.O6(n1_R3x3_0), .O5(n2_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u1 (.O(n3_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u2 (.O(n4_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6 #(.INIT(64'h983870F0C0000000)) u3 (.O(n5_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_4x4" *) LUT6 #(.INIT(64'hE0C0800000000000)) u4 (.O(n6_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u5 (.O6(n7_C2o1g_0), .O5(n8_C2o1g_1),
    .I0(a[1]), .I1(b[3]), .I2(a[3]), .I3(b[1]), .I4(n5_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u6 (.O6(n9_C2o1g_0), .O5(n10_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(n6_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u7 (.O6(n11_C2o1g_0), .O5(n12_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n4_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h6666666600000000)) u8 (.O6(n13_ch2_4_p), .O5(n14_ch2_4_m),
    .I0(n7_C2o1g_0), .I1(n12_C2o1g_1), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h8778877888888888)) u9 (.O6(n15_ch2_5_p), .O5(n16_ch2_5_m),
    .I0(n7_C2o1g_0), .I1(n12_C2o1g_1), .I2(n8_C2o1g_1), .I3(n9_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h8777788888888888)) u10 (.O6(n17_ch2_6_p), .O5(n18_ch2_6_m),
    .I0(n8_C2o1g_1), .I1(n9_C2o1g_0), .I2(a[3]), .I3(b[3]), .I4(n10_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) LUT6_2 #(.INIT(64'h8080808080808080)) u11 (.O6(n19_ch2_7_p), .O5(n20_ch2_7_m),
    .I0(a[3]), .I1(b[3]), .I2(n10_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  wire cy_2_4_3_0_pad_o4, cy_2_4_3_0_pad_c4;
  wire cy_2_4_3_0_pad_o5, cy_2_4_3_0_pad_c5;
  wire cy_2_4_3_0_pad_o6, cy_2_4_3_0_pad_c6;
  wire cy_2_4_3_0_pad_o7, cy_2_4_3_0_pad_c7;
  (* RLOC = "X0Y0", U_SET = "sffu_mult_4x4" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_3_0 (
    .CO({cy_2_4_3_0_pad_c7,cy_2_4_3_0_pad_c6,cy_2_4_3_0_pad_c5,cy_2_4_3_0_pad_c4,n28_co2_7,n26_co2_6,n24_co2_5,n22_co2_4}), .O({cy_2_4_3_0_pad_o7,cy_2_4_3_0_pad_o6,cy_2_4_3_0_pad_o5,cy_2_4_3_0_pad_o4,n27_sum2_7,n25_sum2_6,n23_sum2_5,n21_sum2_4}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,n20_ch2_7_m,n18_ch2_6_m,n16_ch2_5_m,n14_ch2_4_m}), .S({n5_R3x3_4,n4_R3x3_3,n3_R3x3_2,n1_R3x3_0,n19_ch2_7_p,n17_ch2_6_p,n15_ch2_5_p,n13_ch2_4_p}));
  assign r[0] = n1_R3x3_0;
  assign r[1] = n2_R3x3_1;
  assign r[2] = n3_R3x3_2;
  assign r[3] = n11_C2o1g_0;
  assign r[4] = n21_sum2_4;
  assign r[5] = n23_sum2_5;
  assign r[6] = n25_sum2_6;
  assign r[7] = n27_sum2_7;
endmodule
