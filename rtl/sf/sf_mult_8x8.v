// SliceForge: ILP-based slice-granular multiplier
// 8 x 8, 48 LUT sites, 7 CARRY4
module sf_mult_8x8 (
  input  wire [7:0] a,
  input  wire [7:0] b,
  output wire [15:0] r);
  wire n1_R2x1_0;
  wire n2_R2x1_1;
  wire n3_R2x3_0;
  wire n4_R2x3_1;
  wire n5_R2x3_2;
  wire n6_R2x3_3;
  wire n7_R2x3_4;
  wire n8_R3x2_0;
  wire n9_R3x2_1;
  wire n10_R3x2_2;
  wire n11_R3x2_3;
  wire n12_R3x2_4;
  wire n13_R3x3_0;
  wire n14_R3x3_1;
  wire n15_R3x3_2;
  wire n16_R3x3_3;
  wire n17_R3x3_4;
  wire n18_R3x3_5;
  wire n19_C1o1g_0;
  wire n20_C1o1g_1;
  wire n21_C2o0g_0;
  wire n22_C2o0g_1;
  wire n23_C2o1g_0;
  wire n24_C2o1g_1;
  wire n25_C2o1g_0;
  wire n26_C2o1g_1;
  wire n27_C2o1g_0;
  wire n28_C2o1g_1;
  wire n29_ch1_2_p;
  wire n30_ch1_2_m;
  wire n31_ch1_3_p;
  wire n32_ch1_3_m;
  wire n33_ch1_4_p;
  wire n34_ch1_4_m;
  wire n35_ch1_5_p;
  wire n36_ch1_5_m;
  wire n37_ch1_6_p;
  wire n38_ch1_6_m;
  wire n39_ch1_7_p;
  wire n40_ch1_7_m;
  wire n41_ch1_8_p;
  wire n42_ch1_8_m;
  wire n43_ch1_9_p;
  wire n44_ch1_9_m;
  wire n45_ch1_10_p;
  wire n46_ch1_10_m;
  wire n47_ch1_11_p;
  wire n48_ch1_11_m;
  wire n49_ch1_12_p;
  wire n50_ch1_12_m;
  wire n51_ch1_13_p;
  wire n76_C2o1g_0;
  wire n77_C2o1g_1;
  wire n78_C2o1g_0;
  wire n79_C2o1g_1;
  wire n80_C2o1g_0;
  wire n81_C2o1g_1;
  wire n82_C2o1g_0;
  wire n83_C2o1g_1;
  wire n84_ch2_1_p;
  wire n85_ch2_1_m;
  wire n86_ch2_2_p;
  wire n87_ch2_2_m;
  wire n88_ch2_3_p;
  wire n89_ch2_3_m;
  wire n90_ch2_4_p;
  wire n91_ch2_4_m;
  wire n92_ch2_5_p;
  wire n93_ch2_5_m;
  wire n94_ch2_6_p;
  wire n95_ch2_6_m;
  wire n96_ch2_7_p;
  wire n97_ch2_7_m;
  wire n98_ch2_8_p;
  wire n99_ch2_8_m;
  wire n100_ch2_9_p;
  wire n101_ch2_9_m;
  wire n102_ch2_10_p;
  wire n103_ch2_10_m;
  wire n104_ch2_11_p;
  wire n105_ch2_11_m;
  wire n106_ch2_12_p;
  wire n107_ch2_12_m;
  wire n108_ch2_13_p;
  wire n109_ch2_13_m;
  wire n110_ch2_14_p;
  wire n111_ch2_14_m;
  wire n112_ch2_15_p;
  wire n52_sum1_2;
  wire n53_co1_2;
  wire n54_sum1_3;
  wire n55_co1_3;
  wire n56_sum1_4;
  wire n57_co1_4;
  wire n58_sum1_5;
  wire n59_co1_5;
  wire n60_sum1_6;
  wire n61_co1_6;
  wire n62_sum1_7;
  wire n63_co1_7;
  wire n64_sum1_8;
  wire n65_co1_8;
  wire n66_sum1_9;
  wire n67_co1_9;
  wire n68_sum1_10;
  wire n69_co1_10;
  wire n70_sum1_11;
  wire n71_co1_11;
  wire n72_sum1_12;
  wire n73_co1_12;
  wire n74_sum1_13;
  wire n75_co1_13;
  wire n113_sum2_1;
  wire n114_co2_1;
  wire n115_sum2_2;
  wire n116_co2_2;
  wire n117_sum2_3;
  wire n118_co2_3;
  wire n119_sum2_4;
  wire n120_co2_4;
  wire n121_sum2_5;
  wire n122_co2_5;
  wire n123_sum2_6;
  wire n124_co2_6;
  wire n125_sum2_7;
  wire n126_co2_7;
  wire n127_sum2_8;
  wire n128_co2_8;
  wire n129_sum2_9;
  wire n130_co2_9;
  wire n131_sum2_10;
  wire n132_co2_10;
  wire n133_sum2_11;
  wire n134_co2_11;
  wire n135_sum2_12;
  wire n136_co2_12;
  wire n137_sum2_13;
  wire n138_co2_13;
  wire n139_sum2_14;
  wire n140_co2_14;
  wire n141_sum2_15;
  wire n142_co2_15;
  (* RLOC = "X0Y6", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u0 (.O6(n1_R2x1_0), .O5(n2_R2x1_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u1 (.O6(n3_R2x3_0), .O5(n4_R2x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u2 (.O6(n5_R2x3_2), .O5(n6_R2x3_3),
    .I0(a[3]), .I1(a[4]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'h8000800080008000)) u3 (.O(n7_R2x3_4),
    .I0(a[3]), .I1(a[4]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n8_R3x2_0), .O5(n9_R3x2_1),
    .I0(a[3]), .I1(a[4]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u5 (.O6(n10_R3x2_2), .O5(n11_R3x2_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[3]), .I4(b[4]), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'h8000800080008000)) u6 (.O(n12_R3x2_4),
    .I0(a[4]), .I1(a[5]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n13_R3x3_0), .O5(n14_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u8 (.O(n15_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u9 (.O(n16_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'h983870F0C0000000)) u10 (.O(n17_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'hE0C0800000000000)) u11 (.O(n18_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y1", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h7878787880808080)) u12 (.O6(n19_C1o1g_0), .O5(n20_C1o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(n10_R3x2_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h7888788880008000)) u13 (.O6(n21_C2o0g_0), .O5(n22_C2o0g_1),
    .I0(a[6]), .I1(b[7]), .I2(a[7]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u14 (.O6(n23_C2o1g_0), .O5(n24_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n6_R2x3_3), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u15 (.O6(n25_C2o1g_0), .O5(n26_C2o1g_1),
    .I0(a[3]), .I1(b[7]), .I2(a[4]), .I3(b[6]), .I4(n12_R3x2_4), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u16 (.O6(n27_C2o1g_0), .O5(n28_C2o1g_1),
    .I0(a[5]), .I1(b[5]), .I2(a[6]), .I3(b[4]), .I4(n18_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h7888788880008000)) u17 (.O6(n29_ch1_2_p), .O5(n30_ch1_2_m),
    .I0(a[0]), .I1(b[2]), .I2(a[1]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u18 (.O6(n31_ch1_3_p), .O5(n32_ch1_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(n30_ch1_2_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u19 (.O6(n33_ch1_4_p), .O5(n34_ch1_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n32_ch1_3_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h6666666600000000)) u20 (.O6(n35_ch1_5_p), .O5(n36_ch1_5_m),
    .I0(n5_R2x3_2), .I1(n34_ch1_4_m), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u21 (.O6(n37_ch1_6_p), .O5(n38_ch1_6_m),
    .I0(n8_R3x2_0), .I1(n14_R3x3_1), .I2(n23_C2o1g_0), .I3(n36_ch1_5_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u22 (.O6(n39_ch1_7_p), .O5(n40_ch1_7_m),
    .I0(n7_R2x3_4), .I1(n9_R3x2_1), .I2(n15_R3x3_2), .I3(n38_ch1_6_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u23 (.O6(n41_ch1_8_p), .O5(n42_ch1_8_m),
    .I0(a[2]), .I1(b[6]), .I2(n16_R3x3_3), .I3(n19_C1o1g_0), .I4(n40_ch1_7_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u24 (.O6(n43_ch1_9_p), .O5(n44_ch1_9_m),
    .I0(a[2]), .I1(b[7]), .I2(n11_R3x2_3), .I3(n17_R3x3_4), .I4(n42_ch1_8_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h9696969688888888)) u25 (.O6(n45_ch1_10_p), .O5(n46_ch1_10_m),
    .I0(n25_C2o1g_0), .I1(n27_C2o1g_0), .I2(n44_ch1_9_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h8778877880808080)) u26 (.O6(n47_ch1_11_p), .O5(n48_ch1_11_m),
    .I0(a[4]), .I1(b[7]), .I2(n26_C2o1g_1), .I3(n46_ch1_10_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788880008000)) u27 (.O6(n49_ch1_12_p), .O5(n50_ch1_12_m),
    .I0(a[5]), .I1(b[7]), .I2(a[6]), .I3(b[6]), .I4(n48_ch1_11_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u28 (.O(n51_ch1_13_p),
    .I0(n50_ch1_12_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u29 (.O6(n76_C2o1g_0), .O5(n77_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n13_R3x3_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u30 (.O6(n78_C2o1g_0), .O5(n79_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n24_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u31 (.O6(n80_C2o1g_0), .O5(n81_C2o1g_1),
    .I0(a[3]), .I1(b[6]), .I2(a[4]), .I3(b[5]), .I4(n20_C1o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u32 (.O6(n82_C2o1g_0), .O5(n83_C2o1g_1),
    .I0(a[5]), .I1(b[6]), .I2(a[6]), .I3(b[5]), .I4(n28_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h7878787880808080)) u33 (.O6(n84_ch2_1_p), .O5(n85_ch2_1_m),
    .I0(a[0]), .I1(b[1]), .I2(n2_R2x1_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h8778877880808080)) u34 (.O6(n86_ch2_2_p), .O5(n87_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n52_sum1_2), .I3(n85_ch2_1_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u35 (.O6(n88_ch2_3_p), .O5(n89_ch2_3_m),
    .I0(a[2]), .I1(b[1]), .I2(n3_R2x3_0), .I3(n54_sum1_3), .I4(n87_ch2_2_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u36 (.O6(n90_ch2_4_p), .O5(n91_ch2_4_m),
    .I0(a[2]), .I1(b[2]), .I2(n4_R2x3_1), .I3(n56_sum1_4), .I4(n89_ch2_3_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u37 (.O6(n92_ch2_5_p), .O5(n93_ch2_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n58_sum1_5), .I3(n76_C2o1g_0), .I4(n91_ch2_4_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u38 (.O6(n94_ch2_6_p), .O5(n95_ch2_6_m),
    .I0(a[2]), .I1(b[4]), .I2(n60_sum1_6), .I3(n77_C2o1g_1), .I4(n93_ch2_5_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u39 (.O6(n96_ch2_7_p), .O5(n97_ch2_7_m),
    .I0(a[2]), .I1(b[5]), .I2(n62_sum1_7), .I3(n78_C2o1g_0), .I4(n95_ch2_6_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u40 (.O6(n98_ch2_8_p), .O5(n99_ch2_8_m),
    .I0(a[3]), .I1(b[5]), .I2(n64_sum1_8), .I3(n79_C2o1g_1), .I4(n97_ch2_7_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u41 (.O6(n100_ch2_9_p), .O5(n101_ch2_9_m),
    .I0(a[6]), .I1(b[3]), .I2(n66_sum1_9), .I3(n80_C2o1g_0), .I4(n99_ch2_8_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u42 (.O6(n102_ch2_10_p), .O5(n103_ch2_10_m),
    .I0(a[7]), .I1(b[3]), .I2(n68_sum1_10), .I3(n81_C2o1g_1), .I4(n101_ch2_9_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u43 (.O6(n104_ch2_11_p), .O5(n105_ch2_11_m),
    .I0(a[7]), .I1(b[4]), .I2(n70_sum1_11), .I3(n82_C2o1g_0), .I4(n103_ch2_10_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u44 (.O6(n106_ch2_12_p), .O5(n107_ch2_12_m),
    .I0(a[7]), .I1(b[5]), .I2(n72_sum1_12), .I3(n83_C2o1g_1), .I4(n105_ch2_11_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h9696969688888888)) u45 (.O6(n108_ch2_13_p), .O5(n109_ch2_13_m),
    .I0(n21_C2o0g_0), .I1(n74_sum1_13), .I2(n107_ch2_12_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_8x8" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u46 (.O6(n110_ch2_14_p), .O5(n111_ch2_14_m),
    .I0(a[7]), .I1(b[7]), .I2(n22_C2o0g_1), .I3(n75_co1_13), .I4(n109_ch2_13_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_8x8" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u47 (.O(n112_ch2_15_p),
    .I0(n111_ch2_14_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sf_mult_8x8" *) CARRY4 cy_1_2_11_0 (
    .CO({n59_co1_5,n57_co1_4,n55_co1_3,n53_co1_2}), .O({n58_sum1_5,n56_sum1_4,n54_sum1_3,n52_sum1_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n34_ch1_4_m,n32_ch1_3_m,n30_ch1_2_m,1'b0}), .S({n35_ch1_5_p,n33_ch1_4_p,n31_ch1_3_p,n29_ch1_2_p}));
  (* RLOC = "X0Y1", U_SET = "sf_mult_8x8" *) CARRY4 cy_1_2_11_4 (
    .CO({n67_co1_9,n65_co1_8,n63_co1_7,n61_co1_6}), .O({n66_sum1_9,n64_sum1_8,n62_sum1_7,n60_sum1_6}),
    .CI(n59_co1_5), .CYINIT(1'b0), .DI({n42_ch1_8_m,n40_ch1_7_m,n38_ch1_6_m,n36_ch1_5_m}), .S({n43_ch1_9_p,n41_ch1_8_p,n39_ch1_7_p,n37_ch1_6_p}));
  (* RLOC = "X0Y2", U_SET = "sf_mult_8x8" *) CARRY4 cy_1_2_11_8 (
    .CO({n75_co1_13,n73_co1_12,n71_co1_11,n69_co1_10}), .O({n74_sum1_13,n72_sum1_12,n70_sum1_11,n68_sum1_10}),
    .CI(n67_co1_9), .CYINIT(1'b0), .DI({n50_ch1_12_m,n48_ch1_11_m,n46_ch1_10_m,n44_ch1_9_m}), .S({n51_ch1_13_p,n49_ch1_12_p,n47_ch1_11_p,n45_ch1_10_p}));
  (* RLOC = "X0Y3", U_SET = "sf_mult_8x8" *) CARRY4 cy_2_1_14_0 (
    .CO({n120_co2_4,n118_co2_3,n116_co2_2,n114_co2_1}), .O({n119_sum2_4,n117_sum2_3,n115_sum2_2,n113_sum2_1}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n89_ch2_3_m,n87_ch2_2_m,n85_ch2_1_m,1'b0}), .S({n90_ch2_4_p,n88_ch2_3_p,n86_ch2_2_p,n84_ch2_1_p}));
  (* RLOC = "X0Y4", U_SET = "sf_mult_8x8" *) CARRY4 cy_2_1_14_4 (
    .CO({n128_co2_8,n126_co2_7,n124_co2_6,n122_co2_5}), .O({n127_sum2_8,n125_sum2_7,n123_sum2_6,n121_sum2_5}),
    .CI(n120_co2_4), .CYINIT(1'b0), .DI({n97_ch2_7_m,n95_ch2_6_m,n93_ch2_5_m,n91_ch2_4_m}), .S({n98_ch2_8_p,n96_ch2_7_p,n94_ch2_6_p,n92_ch2_5_p}));
  (* RLOC = "X0Y5", U_SET = "sf_mult_8x8" *) CARRY4 cy_2_1_14_8 (
    .CO({n136_co2_12,n134_co2_11,n132_co2_10,n130_co2_9}), .O({n135_sum2_12,n133_sum2_11,n131_sum2_10,n129_sum2_9}),
    .CI(n128_co2_8), .CYINIT(1'b0), .DI({n105_ch2_11_m,n103_ch2_10_m,n101_ch2_9_m,n99_ch2_8_m}), .S({n106_ch2_12_p,n104_ch2_11_p,n102_ch2_10_p,n100_ch2_9_p}));
  wire cy_2_1_14_12_pad_o3, cy_2_1_14_12_pad_c3;
  (* RLOC = "X0Y6", U_SET = "sf_mult_8x8" *) CARRY4 cy_2_1_14_12 (
    .CO({cy_2_1_14_12_pad_c3,n142_co2_15,n140_co2_14,n138_co2_13}), .O({cy_2_1_14_12_pad_o3,n141_sum2_15,n139_sum2_14,n137_sum2_13}),
    .CI(n136_co2_12), .CYINIT(1'b0), .DI({1'b0,n111_ch2_14_m,n109_ch2_13_m,n107_ch2_12_m}), .S({n1_R2x1_0,n112_ch2_15_p,n110_ch2_14_p,n108_ch2_13_p}));
  assign r[0] = n1_R2x1_0;
  assign r[1] = n113_sum2_1;
  assign r[2] = n115_sum2_2;
  assign r[3] = n117_sum2_3;
  assign r[4] = n119_sum2_4;
  assign r[5] = n121_sum2_5;
  assign r[6] = n123_sum2_6;
  assign r[7] = n125_sum2_7;
  assign r[8] = n127_sum2_8;
  assign r[9] = n129_sum2_9;
  assign r[10] = n131_sum2_10;
  assign r[11] = n133_sum2_11;
  assign r[12] = n135_sum2_12;
  assign r[13] = n137_sum2_13;
  assign r[14] = n139_sum2_14;
  assign r[15] = n141_sum2_15;
endmodule
