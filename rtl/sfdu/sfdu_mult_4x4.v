// SliceForge: ILP-based slice-granular multiplier
// 4 x 4, 12 LUT sites, 1 CARRY8
module sfdu_mult_4x4 (
  input  wire [3:0] a,
  input  wire [3:0] b,
  output wire [7:0] r);
  wire n1_R1x1_0;
  wire n2_R2x3_0;
  wire n3_R2x3_1;
  wire n4_R2x3_2;
  wire n5_R2x3_3;
  wire n6_R2x3_4;
  wire n7_C2o1g_0;
  wire n8_C2o1g_1;
  wire n9_C2o1g_0;
  wire n10_C2o1g_1;
  wire n11_ch2_2_p;
  wire n12_ch2_2_m;
  wire n13_ch2_3_p;
  wire n14_ch2_3_m;
  wire n15_ch2_4_p;
  wire n16_ch2_4_m;
  wire n17_ch2_5_p;
  wire n18_ch2_5_m;
  wire n19_ch2_6_p;
  wire n20_ch2_6_m;
  wire n21_ch2_7_p;
  wire n22_sum2_2;
  wire n23_co2_2;
  wire n24_sum2_3;
  wire n25_co2_3;
  wire n26_sum2_4;
  wire n27_co2_4;
  wire n28_sum2_5;
  wire n29_co2_5;
  wire n30_sum2_6;
  wire n31_co2_6;
  wire n32_sum2_7;
  wire n33_co2_7;
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[3]), .I1(b[2]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u1 (.O6(n2_R2x3_0), .O5(n3_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u2 (.O6(n4_R2x3_2), .O5(n5_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_4x4" *) LUT6 #(.INIT(64'h8000800080008000)) u3 (.O(n6_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u4 (.O6(n7_C2o1g_0), .O5(n8_C2o1g_1),
    .I0(a[1]), .I1(b[3]), .I2(a[2]), .I3(b[2]), .I4(n6_R2x3_4), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u5 (.O6(n9_C2o1g_0), .O5(n10_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[2]), .I3(b[1]), .I4(n5_R2x3_3), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h7878787880808080)) u6 (.O6(n11_ch2_2_p), .O5(n12_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n4_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h8778877880808080)) u7 (.O6(n13_ch2_3_p), .O5(n14_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n9_C2o1g_0), .I3(n12_ch2_2_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u8 (.O6(n15_ch2_4_p), .O5(n16_ch2_4_m),
    .I0(a[3]), .I1(b[1]), .I2(n7_C2o1g_0), .I3(n10_C2o1g_1), .I4(n14_ch2_3_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u9 (.O6(n17_ch2_5_p), .O5(n18_ch2_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n1_R1x1_0), .I3(n8_C2o1g_1), .I4(n16_ch2_4_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6_2 #(.INIT(64'h7878787800000000)) u10 (.O6(n19_ch2_6_p), .O5(n20_ch2_6_m),
    .I0(a[3]), .I1(b[3]), .I2(n18_ch2_5_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u11 (.O(n21_ch2_7_p),
    .I0(n20_ch2_6_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  wire cy_2_2_5_0_pad_o6, cy_2_2_5_0_pad_c6;
  wire cy_2_2_5_0_pad_o7, cy_2_2_5_0_pad_c7;
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_4x4" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_5_0 (
    .CO({cy_2_2_5_0_pad_c7,cy_2_2_5_0_pad_c6,n33_co2_7,n31_co2_6,n29_co2_5,n27_co2_4,n25_co2_3,n23_co2_2}), .O({cy_2_2_5_0_pad_o7,cy_2_2_5_0_pad_o6,n32_sum2_7,n30_sum2_6,n28_sum2_5,n26_sum2_4,n24_sum2_3,n22_sum2_2}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({1'b0,1'b0,n20_ch2_6_m,n18_ch2_5_m,n16_ch2_4_m,n14_ch2_3_m,n12_ch2_2_m,1'b0}), .S({n2_R2x3_0,n1_R1x1_0,n21_ch2_7_p,n19_ch2_6_p,n17_ch2_5_p,n15_ch2_4_p,n13_ch2_3_p,n11_ch2_2_p}));
  assign r[0] = n2_R2x3_0;
  assign r[1] = n3_R2x3_1;
  assign r[2] = n22_sum2_2;
  assign r[3] = n24_sum2_3;
  assign r[4] = n26_sum2_4;
  assign r[5] = n28_sum2_5;
  assign r[6] = n30_sum2_6;
  assign r[7] = n32_sum2_7;
endmodule
