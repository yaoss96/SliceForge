// SliceForge: ILP-based slice-granular multiplier
// 8 x 8, 55 LUT sites, 7 CARRY4
module sf_norloc_mult_8x8 (
  input  wire [7:0] a,
  input  wire [7:0] b,
  output wire [15:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R1x2_0;
  wire n4_R1x2_1;
  wire n5_R2x1_0;
  wire n6_R2x1_1;
  wire n7_R2x1_0;
  wire n8_R2x1_1;
  wire n9_R2x3_0;
  wire n10_R2x3_1;
  wire n11_R2x3_2;
  wire n12_R2x3_3;
  wire n13_R2x3_4;
  wire n14_R3x3_0;
  wire n15_R3x3_1;
  wire n16_R3x3_2;
  wire n17_R3x3_3;
  wire n18_R3x3_4;
  wire n19_R3x3_5;
  wire n20_R4x1_0;
  wire n21_R4x1_1;
  wire n22_R4x1_2;
  wire n23_R4x1_3;
  wire n24_C2o1g_0;
  wire n25_C2o1g_1;
  wire n26_C2o1g_0;
  wire n27_C2o1g_1;
  wire n28_C2o1g_0;
  wire n29_C2o1g_1;
  wire n30_C2o1g_0;
  wire n31_C2o1g_1;
  wire n32_C2o1g_0;
  wire n33_C2o1g_1;
  wire n34_C2o1g_0;
  wire n35_C2o1g_1;
  wire n36_C2o1g_0;
  wire n37_C2o1g_1;
  wire n38_C2o1g_0;
  wire n39_C2o1g_1;
  wire n40_C2o1g_0;
  wire n41_C2o1g_1;
  wire n42_C2o1g_0;
  wire n43_C2o1g_1;
  wire n44_C2o1g_0;
  wire n45_C2o1g_1;
  wire n46_C2o1g_0;
  wire n47_C2o1g_1;
  wire n48_C2o1g_0;
  wire n49_C2o1g_1;
  wire n50_ch1_5_p;
  wire n51_ch1_5_m;
  wire n52_ch1_6_p;
  wire n53_ch1_6_m;
  wire n54_ch1_7_p;
  wire n55_ch1_7_m;
  wire n56_ch1_8_p;
  wire n57_ch1_8_m;
  wire n58_ch1_9_p;
  wire n59_ch1_9_m;
  wire n60_ch1_10_p;
  wire n61_ch1_10_m;
  wire n62_ch1_11_p;
  wire n63_ch1_11_m;
  wire n64_ch1_12_p;
  wire n65_ch1_12_m;
  wire n66_ch1_13_p;
  wire n67_ch1_13_m;
  wire n86_C1o2g_0;
  wire n87_C1o2g_1;
  wire n88_C2o1g_0;
  wire n89_C2o1g_1;
  wire n90_C2o1g_0;
  wire n91_C2o1g_1;
  wire n92_C2o1g_0;
  wire n93_C2o1g_1;
  wire n94_C2o1g_0;
  wire n95_C2o1g_1;
  wire n96_ch2_2_p;
  wire n97_ch2_2_m;
  wire n98_ch2_3_p;
  wire n99_ch2_3_m;
  wire n100_ch2_4_p;
  wire n101_ch2_4_m;
  wire n102_ch2_5_p;
  wire n103_ch2_5_m;
  wire n104_ch2_6_p;
  wire n105_ch2_6_m;
  wire n106_ch2_7_p;
  wire n107_ch2_7_m;
  wire n108_ch2_8_p;
  wire n109_ch2_8_m;
  wire n110_ch2_9_p;
  wire n111_ch2_9_m;
  wire n112_ch2_10_p;
  wire n113_ch2_10_m;
  wire n114_ch2_11_p;
  wire n115_ch2_11_m;
  wire n116_ch2_12_p;
  wire n117_ch2_12_m;
  wire n118_ch2_13_p;
  wire n119_ch2_13_m;
  wire n120_ch2_14_p;
  wire n121_ch2_14_m;
  wire n122_ch2_15_p;
  wire n123_ch2_15_m;
  wire n68_sum1_5;
  wire n69_co1_5;
  wire n70_sum1_6;
  wire n71_co1_6;
  wire n72_sum1_7;
  wire n73_co1_7;
  wire n74_sum1_8;
  wire n75_co1_8;
  wire n76_sum1_9;
  wire n77_co1_9;
  wire n78_sum1_10;
  wire n79_co1_10;
  wire n80_sum1_11;
  wire n81_co1_11;
  wire n82_sum1_12;
  wire n83_co1_12;
  wire n84_sum1_13;
  wire n85_co1_13;
  wire n124_sum2_2;
  wire n125_co2_2;
  wire n126_sum2_3;
  wire n127_co2_3;
  wire n128_sum2_4;
  wire n129_co2_4;
  wire n130_sum2_5;
  wire n131_co2_5;
  wire n132_sum2_6;
  wire n133_co2_6;
  wire n134_sum2_7;
  wire n135_co2_7;
  wire n136_sum2_8;
  wire n137_co2_8;
  wire n138_sum2_9;
  wire n139_co2_9;
  wire n140_sum2_10;
  wire n141_co2_10;
  wire n142_sum2_11;
  wire n143_co2_11;
  wire n144_sum2_12;
  wire n145_co2_12;
  wire n146_sum2_13;
  wire n147_co2_13;
  wire n148_sum2_14;
  wire n149_co2_14;
  wire n150_sum2_15;
  wire n151_co2_15;
  LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[3]), .I1(b[0]), .I2(b[1]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n3_R1x2_0), .O5(n4_R1x2_1),
    .I0(a[5]), .I1(b[6]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n5_R2x1_0), .O5(n6_R2x1_1),
    .I0(a[3]), .I1(a[4]), .I2(b[2]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u3 (.O6(n7_R2x1_0), .O5(n8_R2x1_1),
    .I0(a[6]), .I1(a[7]), .I2(b[4]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n9_R2x3_0), .O5(n10_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u5 (.O6(n11_R2x3_2), .O5(n12_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  LUT6 #(.INIT(64'h8000800080008000)) u6 (.O(n13_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n14_R3x3_0), .O5(n15_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u8 (.O(n16_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  LUT6 #(.INIT(64'h54B46CCC38F00000)) u9 (.O(n17_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  LUT6 #(.INIT(64'h983870F0C0000000)) u10 (.O(n18_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  LUT6 #(.INIT(64'hE0C0800000000000)) u11 (.O(n19_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u12 (.O6(n20_R4x1_0), .O5(n21_R4x1_1),
    .I0(a[1]), .I1(a[2]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u13 (.O6(n22_R4x1_2), .O5(n23_R4x1_3),
    .I0(a[3]), .I1(a[4]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u14 (.O6(n24_C2o1g_0), .O5(n25_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n2_R1x2_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u15 (.O6(n26_C2o1g_0), .O5(n27_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n5_R2x1_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u16 (.O6(n28_C2o1g_0), .O5(n29_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[4]), .I3(b[1]), .I4(n14_R3x3_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u17 (.O6(n30_C2o1g_0), .O5(n31_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n6_R2x1_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u18 (.O6(n32_C2o1g_0), .O5(n33_C2o1g_1),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(n15_R3x3_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u19 (.O6(n34_C2o1g_0), .O5(n35_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[2]), .I3(b[5]), .I4(n16_R3x3_2), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u20 (.O6(n36_C2o1g_0), .O5(n37_C2o1g_1),
    .I0(a[3]), .I1(b[4]), .I2(a[4]), .I3(b[3]), .I4(n20_R4x1_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u21 (.O6(n38_C2o1g_0), .O5(n39_C2o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(a[3]), .I3(b[5]), .I4(n17_R3x3_3), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u22 (.O6(n40_C2o1g_0), .O5(n41_C2o1g_1),
    .I0(a[2]), .I1(b[7]), .I2(a[4]), .I3(b[5]), .I4(n18_R3x3_4), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u23 (.O6(n42_C2o1g_0), .O5(n43_C2o1g_1),
    .I0(a[5]), .I1(b[4]), .I2(a[6]), .I3(b[3]), .I4(n22_R4x1_2), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u24 (.O6(n44_C2o1g_0), .O5(n45_C2o1g_1),
    .I0(a[3]), .I1(b[7]), .I2(a[5]), .I3(b[5]), .I4(n7_R2x1_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u25 (.O6(n46_C2o1g_0), .O5(n47_C2o1g_1),
    .I0(a[4]), .I1(b[7]), .I2(a[6]), .I3(b[5]), .I4(n3_R1x2_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u26 (.O6(n48_C2o1g_0), .O5(n49_C2o1g_1),
    .I0(a[6]), .I1(b[6]), .I2(a[7]), .I3(b[5]), .I4(n4_R1x2_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h9696969600000000)) u27 (.O6(n50_ch1_5_p), .O5(n51_ch1_5_m),
    .I0(n25_C2o1g_1), .I1(n26_C2o1g_0), .I2(n28_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u28 (.O6(n52_ch1_6_p), .O5(n53_ch1_6_m),
    .I0(n25_C2o1g_1), .I1(n26_C2o1g_0), .I2(n28_C2o1g_0), .I3(n27_C2o1g_1), .I4(n29_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u29 (.O6(n54_ch1_7_p), .O5(n55_ch1_7_m),
    .I0(n27_C2o1g_1), .I1(n29_C2o1g_1), .I2(n31_C2o1g_1), .I3(n33_C2o1g_1), .I4(n34_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u30 (.O6(n56_ch1_8_p), .O5(n57_ch1_8_m),
    .I0(n31_C2o1g_1), .I1(n33_C2o1g_1), .I2(n34_C2o1g_0), .I3(n21_R4x1_1), .I4(n35_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u31 (.O6(n58_ch1_9_p), .O5(n59_ch1_9_m),
    .I0(n21_R4x1_1), .I1(n35_C2o1g_1), .I2(n39_C2o1g_1), .I3(n40_C2o1g_0), .I4(n42_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u32 (.O6(n60_ch1_10_p), .O5(n61_ch1_10_m),
    .I0(n39_C2o1g_1), .I1(n40_C2o1g_0), .I2(n42_C2o1g_0), .I3(n19_R3x3_5), .I4(n23_R4x1_3), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u33 (.O6(n62_ch1_11_p), .O5(n63_ch1_11_m),
    .I0(n19_R3x3_5), .I1(n23_R4x1_3), .I2(n8_R2x1_1), .I3(n45_C2o1g_1), .I4(n46_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u34 (.O6(n64_ch1_12_p), .O5(n65_ch1_12_m),
    .I0(n8_R2x1_1), .I1(n45_C2o1g_1), .I2(n46_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h0000000000000000)) u35 (.O6(n66_ch1_13_p), .O5(n67_ch1_13_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87788778F880F880)) u36 (.O6(n86_C1o2g_0), .O5(n87_C1o2g_1),
    .I0(a[7]), .I1(b[3]), .I2(n41_C2o1g_1), .I3(n43_C2o1g_1), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u37 (.O6(n88_C2o1g_0), .O5(n89_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[2]), .I3(b[1]), .I4(n1_R1x2_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u38 (.O6(n90_C2o1g_0), .O5(n91_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[4]), .I3(b[0]), .I4(n13_R2x3_4), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u39 (.O6(n92_C2o1g_0), .O5(n93_C2o1g_1),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n37_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h87777888F8888000)) u40 (.O6(n94_C2o1g_0), .O5(n95_C2o1g_1),
    .I0(a[6]), .I1(b[7]), .I2(a[7]), .I3(b[6]), .I4(n49_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7878787800000000)) u41 (.O6(n96_ch2_2_p), .O5(n97_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n11_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h807F7F8080808080)) u42 (.O6(n98_ch2_3_p), .O5(n99_ch2_3_m),
    .I0(a[2]), .I1(b[0]), .I2(n11_R2x3_2), .I3(n12_R2x3_3), .I4(n88_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u43 (.O6(n100_ch2_4_p), .O5(n101_ch2_4_m),
    .I0(n12_R2x3_3), .I1(n88_C2o1g_0), .I2(n24_C2o1g_0), .I3(n89_C2o1g_1), .I4(n90_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u44 (.O6(n102_ch2_5_p), .O5(n103_ch2_5_m),
    .I0(n24_C2o1g_0), .I1(n89_C2o1g_1), .I2(n90_C2o1g_0), .I3(n68_sum1_5), .I4(n91_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u45 (.O6(n104_ch2_6_p), .O5(n105_ch2_6_m),
    .I0(n68_sum1_5), .I1(n91_C2o1g_1), .I2(n30_C2o1g_0), .I3(n32_C2o1g_0), .I4(n70_sum1_6), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u46 (.O6(n106_ch2_7_p), .O5(n107_ch2_7_m),
    .I0(n30_C2o1g_0), .I1(n32_C2o1g_0), .I2(n70_sum1_6), .I3(n36_C2o1g_0), .I4(n72_sum1_7), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u47 (.O6(n108_ch2_8_p), .O5(n109_ch2_8_m),
    .I0(n36_C2o1g_0), .I1(n72_sum1_7), .I2(n38_C2o1g_0), .I3(n74_sum1_8), .I4(n92_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u48 (.O6(n110_ch2_9_p), .O5(n111_ch2_9_m),
    .I0(n38_C2o1g_0), .I1(n74_sum1_8), .I2(n92_C2o1g_0), .I3(n76_sum1_9), .I4(n93_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u49 (.O6(n112_ch2_10_p), .O5(n113_ch2_10_m),
    .I0(n76_sum1_9), .I1(n93_C2o1g_1), .I2(n44_C2o1g_0), .I3(n78_sum1_10), .I4(n86_C1o2g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u50 (.O6(n114_ch2_11_p), .O5(n115_ch2_11_m),
    .I0(n44_C2o1g_0), .I1(n78_sum1_10), .I2(n86_C1o2g_0), .I3(n80_sum1_11), .I4(n87_C1o2g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h7887877888888888)) u51 (.O6(n116_ch2_12_p), .O5(n117_ch2_12_m),
    .I0(n80_sum1_11), .I1(n87_C1o2g_1), .I2(n47_C2o1g_1), .I3(n48_C2o1g_0), .I4(n82_sum1_12), .I5(1'b1));
  LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u52 (.O6(n118_ch2_13_p), .O5(n119_ch2_13_m),
    .I0(n47_C2o1g_1), .I1(n48_C2o1g_0), .I2(n82_sum1_12), .I3(n84_sum1_13), .I4(n94_C2o1g_0), .I5(1'b1));
  LUT6_2 #(.INIT(64'h8777788888888888)) u53 (.O6(n120_ch2_14_p), .O5(n121_ch2_14_m),
    .I0(n84_sum1_13), .I1(n94_C2o1g_0), .I2(a[7]), .I3(b[7]), .I4(n95_C2o1g_1), .I5(1'b1));
  LUT6_2 #(.INIT(64'h8080808080808080)) u54 (.O6(n122_ch2_15_p), .O5(n123_ch2_15_m),
    .I0(a[7]), .I1(b[7]), .I2(n95_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  CARRY4 cy_1_5_7_0 (
    .CO({n75_co1_8,n73_co1_7,n71_co1_6,n69_co1_5}), .O({n74_sum1_8,n72_sum1_7,n70_sum1_6,n68_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n57_ch1_8_m,n55_ch1_7_m,n53_ch1_6_m,n51_ch1_5_m}), .S({n56_ch1_8_p,n54_ch1_7_p,n52_ch1_6_p,n50_ch1_5_p}));
  CARRY4 cy_1_5_7_4 (
    .CO({n83_co1_12,n81_co1_11,n79_co1_10,n77_co1_9}), .O({n82_sum1_12,n80_sum1_11,n78_sum1_10,n76_sum1_9}),
    .CI(n75_co1_8), .CYINIT(1'b0), .DI({n65_ch1_12_m,n63_ch1_11_m,n61_ch1_10_m,n59_ch1_9_m}), .S({n64_ch1_12_p,n62_ch1_11_p,n60_ch1_10_p,n58_ch1_9_p}));
  wire cy_1_5_7_8_pad_o1, cy_1_5_7_8_pad_c1;
  wire cy_1_5_7_8_pad_o2, cy_1_5_7_8_pad_c2;
  wire cy_1_5_7_8_pad_o3, cy_1_5_7_8_pad_c3;
  CARRY4 cy_1_5_7_8 (
    .CO({cy_1_5_7_8_pad_c3,cy_1_5_7_8_pad_c2,cy_1_5_7_8_pad_c1,n85_co1_13}), .O({cy_1_5_7_8_pad_o3,cy_1_5_7_8_pad_o2,cy_1_5_7_8_pad_o1,n84_sum1_13}),
    .CI(n83_co1_12), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n67_ch1_13_m}), .S({n5_R2x1_0,n3_R1x2_0,n1_R1x2_0,n66_ch1_13_p}));
  CARRY4 cy_2_2_13_0 (
    .CO({n131_co2_5,n129_co2_4,n127_co2_3,n125_co2_2}), .O({n130_sum2_5,n128_sum2_4,n126_sum2_3,n124_sum2_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n103_ch2_5_m,n101_ch2_4_m,n99_ch2_3_m,n97_ch2_2_m}), .S({n102_ch2_5_p,n100_ch2_4_p,n98_ch2_3_p,n96_ch2_2_p}));
  CARRY4 cy_2_2_13_4 (
    .CO({n139_co2_9,n137_co2_8,n135_co2_7,n133_co2_6}), .O({n138_sum2_9,n136_sum2_8,n134_sum2_7,n132_sum2_6}),
    .CI(n131_co2_5), .CYINIT(1'b0), .DI({n111_ch2_9_m,n109_ch2_8_m,n107_ch2_7_m,n105_ch2_6_m}), .S({n110_ch2_9_p,n108_ch2_8_p,n106_ch2_7_p,n104_ch2_6_p}));
  CARRY4 cy_2_2_13_8 (
    .CO({n147_co2_13,n145_co2_12,n143_co2_11,n141_co2_10}), .O({n146_sum2_13,n144_sum2_12,n142_sum2_11,n140_sum2_10}),
    .CI(n139_co2_9), .CYINIT(1'b0), .DI({n119_ch2_13_m,n117_ch2_12_m,n115_ch2_11_m,n113_ch2_10_m}), .S({n118_ch2_13_p,n116_ch2_12_p,n114_ch2_11_p,n112_ch2_10_p}));
  wire cy_2_2_13_12_pad_o2, cy_2_2_13_12_pad_c2;
  wire cy_2_2_13_12_pad_o3, cy_2_2_13_12_pad_c3;
  CARRY4 cy_2_2_13_12 (
    .CO({cy_2_2_13_12_pad_c3,cy_2_2_13_12_pad_c2,n151_co2_15,n149_co2_14}), .O({cy_2_2_13_12_pad_o3,cy_2_2_13_12_pad_o2,n150_sum2_15,n148_sum2_14}),
    .CI(n147_co2_13), .CYINIT(1'b0), .DI({1'b0,1'b0,n123_ch2_15_m,n121_ch2_14_m}), .S({n9_R2x3_0,n7_R2x1_0,n122_ch2_15_p,n120_ch2_14_p}));
  assign r[0] = n9_R2x3_0;
  assign r[1] = n10_R2x3_1;
  assign r[2] = n124_sum2_2;
  assign r[3] = n126_sum2_3;
  assign r[4] = n128_sum2_4;
  assign r[5] = n130_sum2_5;
  assign r[6] = n132_sum2_6;
  assign r[7] = n134_sum2_7;
  assign r[8] = n136_sum2_8;
  assign r[9] = n138_sum2_9;
  assign r[10] = n140_sum2_10;
  assign r[11] = n142_sum2_11;
  assign r[12] = n144_sum2_12;
  assign r[13] = n146_sum2_13;
  assign r[14] = n148_sum2_14;
  assign r[15] = n150_sum2_15;
endmodule
