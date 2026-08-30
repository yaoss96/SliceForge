// SliceForge: ILP-based slice-granular multiplier
// 8 x 8, 45 LUT sites, 7 CARRY4
module sfl_rpm_mult_8x8 (
  input  wire [7:0] a,
  input  wire [7:0] b,
  output wire [15:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R3x2_0;
  wire n6_R3x2_1;
  wire n7_R3x2_2;
  wire n8_R3x2_3;
  wire n9_R3x2_4;
  wire n10_R3x3_0;
  wire n11_R3x3_1;
  wire n12_R3x3_2;
  wire n13_R3x3_3;
  wire n14_R3x3_4;
  wire n15_R3x3_5;
  wire n16_C2o0g_0;
  wire n17_C2o0g_1;
  wire n18_C2o1g_0;
  wire n19_C2o1g_1;
  wire n20_C2o1g_0;
  wire n21_C2o1g_1;
  wire n22_C2o1g_0;
  wire n23_C2o1g_1;
  wire n24_C2o1g_0;
  wire n25_C2o1g_1;
  wire n26_C2o1g_0;
  wire n27_C2o1g_1;
  wire n28_ch1_2_p;
  wire n29_ch1_2_m;
  wire n30_ch1_3_p;
  wire n31_ch1_3_m;
  wire n32_ch1_4_p;
  wire n33_ch1_4_m;
  wire n34_ch1_5_p;
  wire n35_ch1_5_m;
  wire n36_ch1_6_p;
  wire n37_ch1_6_m;
  wire n38_ch1_7_p;
  wire n39_ch1_7_m;
  wire n40_ch1_8_p;
  wire n41_ch1_8_m;
  wire n42_ch1_9_p;
  wire n43_ch1_9_m;
  wire n44_ch1_10_p;
  wire n45_ch1_10_m;
  wire n46_ch1_11_p;
  wire n47_ch1_11_m;
  wire n48_ch1_12_p;
  wire n49_ch1_12_m;
  wire n50_ch1_13_p;
  wire n75_C1o2g_0;
  wire n76_C1o2g_1;
  wire n77_C2o1g_0;
  wire n78_C2o1g_1;
  wire n79_ch2_1_p;
  wire n80_ch2_1_m;
  wire n81_ch2_2_p;
  wire n82_ch2_2_m;
  wire n83_ch2_3_p;
  wire n84_ch2_3_m;
  wire n85_ch2_4_p;
  wire n86_ch2_4_m;
  wire n87_ch2_5_p;
  wire n88_ch2_5_m;
  wire n89_ch2_6_p;
  wire n90_ch2_6_m;
  wire n91_ch2_7_p;
  wire n92_ch2_7_m;
  wire n93_ch2_8_p;
  wire n94_ch2_8_m;
  wire n95_ch2_9_p;
  wire n96_ch2_9_m;
  wire n97_ch2_10_p;
  wire n98_ch2_10_m;
  wire n99_ch2_11_p;
  wire n100_ch2_11_m;
  wire n101_ch2_12_p;
  wire n102_ch2_12_m;
  wire n103_ch2_13_p;
  wire n104_ch2_13_m;
  wire n105_ch2_14_p;
  wire n106_ch2_14_m;
  wire n107_ch2_15_p;
  wire n51_sum1_2;
  wire n52_co1_2;
  wire n53_sum1_3;
  wire n54_co1_3;
  wire n55_sum1_4;
  wire n56_co1_4;
  wire n57_sum1_5;
  wire n58_co1_5;
  wire n59_sum1_6;
  wire n60_co1_6;
  wire n61_sum1_7;
  wire n62_co1_7;
  wire n63_sum1_8;
  wire n64_co1_8;
  wire n65_sum1_9;
  wire n66_co1_9;
  wire n67_sum1_10;
  wire n68_co1_10;
  wire n69_sum1_11;
  wire n70_co1_11;
  wire n71_sum1_12;
  wire n72_co1_12;
  wire n73_sum1_13;
  wire n74_co1_13;
  wire n108_sum2_1;
  wire n109_co2_1;
  wire n110_sum2_2;
  wire n111_co2_2;
  wire n112_sum2_3;
  wire n113_co2_3;
  wire n114_sum2_4;
  wire n115_co2_4;
  wire n116_sum2_5;
  wire n117_co2_5;
  wire n118_sum2_6;
  wire n119_co2_6;
  wire n120_sum2_7;
  wire n121_co2_7;
  wire n122_sum2_8;
  wire n123_co2_8;
  wire n124_sum2_9;
  wire n125_co2_9;
  wire n126_sum2_10;
  wire n127_co2_10;
  wire n128_sum2_11;
  wire n129_co2_11;
  wire n130_sum2_12;
  wire n131_co2_12;
  wire n132_sum2_13;
  wire n133_co2_13;
  wire n134_sum2_14;
  wire n135_co2_14;
  wire n136_sum2_15;
  wire n137_co2_15;
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[7]), .I1(b[5]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u2 (.O6(n5_R3x2_0), .O5(n6_R3x2_1),
    .I0(a[1]), .I1(a[2]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u3 (.O6(n7_R3x2_2), .O5(n8_R3x2_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[6]), .I4(b[7]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'h8000800080008000)) u4 (.O(n9_R3x2_4),
    .I0(a[2]), .I1(a[3]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u5 (.O6(n10_R3x3_0), .O5(n11_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u6 (.O(n12_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u7 (.O(n13_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'h983870F0C0000000)) u8 (.O(n14_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'hE0C0800000000000)) u9 (.O(n15_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h7888788880008000)) u10 (.O6(n16_C2o0g_0), .O5(n17_C2o0g_1),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u11 (.O6(n18_C2o1g_0), .O5(n19_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[2]), .I3(b[5]), .I4(n5_R3x2_0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u12 (.O6(n20_C2o1g_0), .O5(n21_C2o1g_1),
    .I0(a[3]), .I1(b[4]), .I2(a[4]), .I3(b[3]), .I4(n14_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u13 (.O6(n22_C2o1g_0), .O5(n23_C2o1g_1),
    .I0(a[3]), .I1(b[5]), .I2(a[4]), .I3(b[4]), .I4(n6_R3x2_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u14 (.O6(n24_C2o1g_0), .O5(n25_C2o1g_1),
    .I0(a[5]), .I1(b[3]), .I2(a[6]), .I3(b[2]), .I4(n15_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u15 (.O6(n26_C2o1g_0), .O5(n27_C2o1g_1),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n7_R3x2_2), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h7888788880008000)) u16 (.O6(n28_ch1_2_p), .O5(n29_ch1_2_m),
    .I0(a[0]), .I1(b[2]), .I2(a[1]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u17 (.O6(n30_ch1_3_p), .O5(n31_ch1_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(n29_ch1_2_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u18 (.O6(n32_ch1_4_p), .O5(n33_ch1_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n31_ch1_3_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u19 (.O6(n34_ch1_5_p), .O5(n35_ch1_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n33_ch1_4_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u20 (.O6(n36_ch1_6_p), .O5(n37_ch1_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n35_ch1_5_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u21 (.O6(n38_ch1_7_p), .O5(n39_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n18_C2o1g_0), .I3(n20_C2o1g_0), .I4(n37_ch1_6_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u22 (.O6(n40_ch1_8_p), .O5(n41_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n19_C2o1g_1), .I3(n21_C2o1g_1), .I4(n39_ch1_7_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u23 (.O6(n42_ch1_9_p), .O5(n43_ch1_9_m),
    .I0(a[6]), .I1(b[3]), .I2(n23_C2o1g_1), .I3(n25_C2o1g_1), .I4(n41_ch1_8_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u24 (.O6(n44_ch1_10_p), .O5(n45_ch1_10_m),
    .I0(a[6]), .I1(b[4]), .I2(n8_R3x2_3), .I3(n16_C2o0g_0), .I4(n43_ch1_9_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u25 (.O6(n46_ch1_11_p), .O5(n47_ch1_11_m),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n45_ch1_10_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8778877880808080)) u26 (.O6(n48_ch1_12_p), .O5(n49_ch1_12_m),
    .I0(a[5]), .I1(b[7]), .I2(n1_R1x2_0), .I3(n47_ch1_11_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u27 (.O(n50_ch1_13_p),
    .I0(n49_ch1_12_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u28 (.O6(n75_C1o2g_0), .O5(n76_C1o2g_1),
    .I0(a[6]), .I1(b[5]), .I2(n9_R3x2_4), .I3(n17_C2o0g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u29 (.O6(n77_C2o1g_0), .O5(n78_C2o1g_1),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(n13_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h7878787880808080)) u30 (.O6(n79_ch2_1_p), .O5(n80_ch2_1_m),
    .I0(a[0]), .I1(b[1]), .I2(n4_R2x1_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8778877880808080)) u31 (.O6(n81_ch2_2_p), .O5(n82_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n51_sum1_2), .I3(n80_ch2_1_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u32 (.O6(n83_ch2_3_p), .O5(n84_ch2_3_m),
    .I0(a[2]), .I1(b[1]), .I2(n10_R3x3_0), .I3(n53_sum1_3), .I4(n82_ch2_2_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u33 (.O6(n85_ch2_4_p), .O5(n86_ch2_4_m),
    .I0(a[2]), .I1(b[2]), .I2(n11_R3x3_1), .I3(n55_sum1_4), .I4(n84_ch2_3_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u34 (.O6(n87_ch2_5_p), .O5(n88_ch2_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n12_R3x3_2), .I3(n57_sum1_5), .I4(n86_ch2_4_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u35 (.O6(n89_ch2_6_p), .O5(n90_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n59_sum1_6), .I3(n77_C2o1g_0), .I4(n88_ch2_5_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u36 (.O6(n91_ch2_7_p), .O5(n92_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n61_sum1_7), .I3(n78_C2o1g_1), .I4(n90_ch2_6_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u37 (.O6(n93_ch2_8_p), .O5(n94_ch2_8_m),
    .I0(n22_C2o1g_0), .I1(n24_C2o1g_0), .I2(n63_sum1_8), .I3(n92_ch2_7_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u38 (.O6(n95_ch2_9_p), .O5(n96_ch2_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n26_C2o1g_0), .I3(n65_sum1_9), .I4(n94_ch2_8_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u39 (.O6(n97_ch2_10_p), .O5(n98_ch2_10_m),
    .I0(a[7]), .I1(b[3]), .I2(n27_C2o1g_1), .I3(n67_sum1_10), .I4(n96_ch2_9_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u40 (.O6(n99_ch2_11_p), .O5(n100_ch2_11_m),
    .I0(a[7]), .I1(b[4]), .I2(n69_sum1_11), .I3(n75_C1o2g_0), .I4(n98_ch2_10_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u41 (.O6(n101_ch2_12_p), .O5(n102_ch2_12_m),
    .I0(a[6]), .I1(b[6]), .I2(n71_sum1_12), .I3(n76_C1o2g_1), .I4(n100_ch2_11_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u42 (.O6(n103_ch2_13_p), .O5(n104_ch2_13_m),
    .I0(a[6]), .I1(b[7]), .I2(n2_R1x2_1), .I3(n73_sum1_13), .I4(n102_ch2_12_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_8x8" *) LUT6_2 #(.INIT(64'h8778877880808080)) u43 (.O6(n105_ch2_14_p), .O5(n106_ch2_14_m),
    .I0(a[7]), .I1(b[7]), .I2(n74_co1_13), .I3(n104_ch2_13_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_8x8" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u44 (.O(n107_ch2_15_p),
    .I0(n106_ch2_14_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_1_2_11_0 (
    .CO({n58_co1_5,n56_co1_4,n54_co1_3,n52_co1_2}), .O({n57_sum1_5,n55_sum1_4,n53_sum1_3,n51_sum1_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n33_ch1_4_m,n31_ch1_3_m,n29_ch1_2_m,1'b0}), .S({n34_ch1_5_p,n32_ch1_4_p,n30_ch1_3_p,n28_ch1_2_p}));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_1_2_11_4 (
    .CO({n66_co1_9,n64_co1_8,n62_co1_7,n60_co1_6}), .O({n65_sum1_9,n63_sum1_8,n61_sum1_7,n59_sum1_6}),
    .CI(n58_co1_5), .CYINIT(1'b0), .DI({n41_ch1_8_m,n39_ch1_7_m,n37_ch1_6_m,n35_ch1_5_m}), .S({n42_ch1_9_p,n40_ch1_8_p,n38_ch1_7_p,n36_ch1_6_p}));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_1_2_11_8 (
    .CO({n74_co1_13,n72_co1_12,n70_co1_11,n68_co1_10}), .O({n73_sum1_13,n71_sum1_12,n69_sum1_11,n67_sum1_10}),
    .CI(n66_co1_9), .CYINIT(1'b0), .DI({n49_ch1_12_m,n47_ch1_11_m,n45_ch1_10_m,n43_ch1_9_m}), .S({n50_ch1_13_p,n48_ch1_12_p,n46_ch1_11_p,n44_ch1_10_p}));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_2_1_14_0 (
    .CO({n115_co2_4,n113_co2_3,n111_co2_2,n109_co2_1}), .O({n114_sum2_4,n112_sum2_3,n110_sum2_2,n108_sum2_1}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n84_ch2_3_m,n82_ch2_2_m,n80_ch2_1_m,1'b0}), .S({n85_ch2_4_p,n83_ch2_3_p,n81_ch2_2_p,n79_ch2_1_p}));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_2_1_14_4 (
    .CO({n123_co2_8,n121_co2_7,n119_co2_6,n117_co2_5}), .O({n122_sum2_8,n120_sum2_7,n118_sum2_6,n116_sum2_5}),
    .CI(n115_co2_4), .CYINIT(1'b0), .DI({n92_ch2_7_m,n90_ch2_6_m,n88_ch2_5_m,n86_ch2_4_m}), .S({n93_ch2_8_p,n91_ch2_7_p,n89_ch2_6_p,n87_ch2_5_p}));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_2_1_14_8 (
    .CO({n131_co2_12,n129_co2_11,n127_co2_10,n125_co2_9}), .O({n130_sum2_12,n128_sum2_11,n126_sum2_10,n124_sum2_9}),
    .CI(n123_co2_8), .CYINIT(1'b0), .DI({n100_ch2_11_m,n98_ch2_10_m,n96_ch2_9_m,n94_ch2_8_m}), .S({n101_ch2_12_p,n99_ch2_11_p,n97_ch2_10_p,n95_ch2_9_p}));
  wire cy_2_1_14_12_pad_o3, cy_2_1_14_12_pad_c3;
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_8x8" *) CARRY4 cy_2_1_14_12 (
    .CO({cy_2_1_14_12_pad_c3,n137_co2_15,n135_co2_14,n133_co2_13}), .O({cy_2_1_14_12_pad_o3,n136_sum2_15,n134_sum2_14,n132_sum2_13}),
    .CI(n131_co2_12), .CYINIT(1'b0), .DI({1'b0,n106_ch2_14_m,n104_ch2_13_m,n102_ch2_12_m}), .S({n1_R1x2_0,n107_ch2_15_p,n105_ch2_14_p,n103_ch2_13_p}));
  assign r[0] = n3_R2x1_0;
  assign r[1] = n108_sum2_1;
  assign r[2] = n110_sum2_2;
  assign r[3] = n112_sum2_3;
  assign r[4] = n114_sum2_4;
  assign r[5] = n116_sum2_5;
  assign r[6] = n118_sum2_6;
  assign r[7] = n120_sum2_7;
  assign r[8] = n122_sum2_8;
  assign r[9] = n124_sum2_9;
  assign r[10] = n126_sum2_10;
  assign r[11] = n128_sum2_11;
  assign r[12] = n130_sum2_12;
  assign r[13] = n132_sum2_13;
  assign r[14] = n134_sum2_14;
  assign r[15] = n136_sum2_15;
endmodule
