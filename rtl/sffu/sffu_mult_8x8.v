// SliceForge: ILP-based slice-granular multiplier
// 8 x 8, 55 LUT sites, 4 CARRY8
module sffu_mult_8x8 (
  input  wire [7:0] a,
  input  wire [7:0] b,
  output wire [15:0] r);
  wire n1_R1x1_0;
  wire n2_R1x2_0;
  wire n3_R1x2_1;
  wire n4_R1x2_0;
  wire n5_R1x2_1;
  wire n6_R1x2_0;
  wire n7_R1x2_1;
  wire n8_R2x1_0;
  wire n9_R2x1_1;
  wire n10_R2x1_0;
  wire n11_R2x1_1;
  wire n12_R3x2_0;
  wire n13_R3x2_1;
  wire n14_R3x2_2;
  wire n15_R3x2_3;
  wire n16_R3x2_4;
  wire n17_R3x3_0;
  wire n18_R3x3_1;
  wire n19_R3x3_2;
  wire n20_R3x3_3;
  wire n21_R3x3_4;
  wire n22_R3x3_5;
  wire n23_C2o1g_0;
  wire n24_C2o1g_1;
  wire n25_C2o1g_0;
  wire n26_C2o1g_1;
  wire n27_C2o1g_0;
  wire n28_C2o1g_1;
  wire n29_C2o1g_0;
  wire n30_C2o1g_1;
  wire n31_C2o1g_0;
  wire n32_C2o1g_1;
  wire n33_C2o1g_0;
  wire n34_C2o1g_1;
  wire n35_C2o1g_0;
  wire n36_C2o1g_1;
  wire n37_C2o1g_0;
  wire n38_C2o1g_1;
  wire n39_C2o1g_0;
  wire n40_C2o1g_1;
  wire n41_C2o1g_0;
  wire n42_C2o1g_1;
  wire n43_C2o1g_0;
  wire n44_C2o1g_1;
  wire n45_C2o1g_0;
  wire n46_C2o1g_1;
  wire n47_C2o1g_0;
  wire n48_C2o1g_1;
  wire n49_C2o1g_0;
  wire n50_C2o1g_1;
  wire n51_ch1_5_p;
  wire n52_ch1_5_m;
  wire n53_ch1_6_p;
  wire n54_ch1_6_m;
  wire n55_ch1_7_p;
  wire n56_ch1_7_m;
  wire n57_ch1_8_p;
  wire n58_ch1_8_m;
  wire n59_ch1_9_p;
  wire n60_ch1_9_m;
  wire n61_ch1_10_p;
  wire n62_ch1_10_m;
  wire n63_ch1_11_p;
  wire n64_ch1_11_m;
  wire n65_ch1_12_p;
  wire n66_ch1_12_m;
  wire n67_ch1_13_p;
  wire n68_ch1_13_m;
  wire n87_C2o1g_0;
  wire n88_C2o1g_1;
  wire n89_C2o1g_0;
  wire n90_C2o1g_1;
  wire n91_C2o1g_0;
  wire n92_C2o1g_1;
  wire n93_C2o1g_0;
  wire n94_C2o1g_1;
  wire n95_ch2_2_p;
  wire n96_ch2_2_m;
  wire n97_ch2_3_p;
  wire n98_ch2_3_m;
  wire n99_ch2_4_p;
  wire n100_ch2_4_m;
  wire n101_ch2_5_p;
  wire n102_ch2_5_m;
  wire n103_ch2_6_p;
  wire n104_ch2_6_m;
  wire n105_ch2_7_p;
  wire n106_ch2_7_m;
  wire n107_ch2_8_p;
  wire n108_ch2_8_m;
  wire n109_ch2_9_p;
  wire n110_ch2_9_m;
  wire n111_ch2_10_p;
  wire n112_ch2_10_m;
  wire n113_ch2_11_p;
  wire n114_ch2_11_m;
  wire n115_ch2_12_p;
  wire n116_ch2_12_m;
  wire n117_ch2_13_p;
  wire n118_ch2_13_m;
  wire n119_ch2_14_p;
  wire n120_ch2_14_m;
  wire n121_ch2_15_p;
  wire n122_ch2_15_m;
  wire n69_sum1_5;
  wire n70_co1_5;
  wire n71_sum1_6;
  wire n72_co1_6;
  wire n73_sum1_7;
  wire n74_co1_7;
  wire n75_sum1_8;
  wire n76_co1_8;
  wire n77_sum1_9;
  wire n78_co1_9;
  wire n79_sum1_10;
  wire n80_co1_10;
  wire n81_sum1_11;
  wire n82_co1_11;
  wire n83_sum1_12;
  wire n84_co1_12;
  wire n85_sum1_13;
  wire n86_co1_13;
  wire n123_sum2_2;
  wire n124_co2_2;
  wire n125_sum2_3;
  wire n126_co2_3;
  wire n127_sum2_4;
  wire n128_co2_4;
  wire n129_sum2_5;
  wire n130_co2_5;
  wire n131_sum2_6;
  wire n132_co2_6;
  wire n133_sum2_7;
  wire n134_co2_7;
  wire n135_sum2_8;
  wire n136_co2_8;
  wire n137_sum2_9;
  wire n138_co2_9;
  wire n139_sum2_10;
  wire n140_co2_10;
  wire n141_sum2_11;
  wire n142_co2_11;
  wire n143_sum2_12;
  wire n144_co2_12;
  wire n145_sum2_13;
  wire n146_co2_13;
  wire n147_sum2_14;
  wire n148_co2_14;
  wire n149_sum2_15;
  wire n150_co2_15;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[3]), .I1(b[0]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n2_R1x2_0), .O5(n3_R1x2_1),
    .I0(a[4]), .I1(b[0]), .I2(b[1]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u2 (.O6(n4_R1x2_0), .O5(n5_R1x2_1),
    .I0(a[5]), .I1(b[1]), .I2(b[2]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u3 (.O6(n6_R1x2_0), .O5(n7_R1x2_1),
    .I0(a[5]), .I1(b[3]), .I2(b[4]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u4 (.O6(n8_R2x1_0), .O5(n9_R2x1_1),
    .I0(a[3]), .I1(a[4]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u5 (.O6(n10_R2x1_0), .O5(n11_R2x1_1),
    .I0(a[5]), .I1(a[6]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n12_R3x2_0), .O5(n13_R3x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u7 (.O6(n14_R3x2_2), .O5(n15_R3x2_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'h8000800080008000)) u8 (.O(n16_R3x2_4),
    .I0(a[1]), .I1(a[2]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n17_R3x3_0), .O5(n18_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u10 (.O(n19_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u11 (.O(n20_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'h983870F0C0000000)) u12 (.O(n21_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6 #(.INIT(64'hE0C0800000000000)) u13 (.O(n22_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u14 (.O6(n23_C2o1g_0), .O5(n24_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(n1_R1x1_0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u15 (.O6(n25_C2o1g_0), .O5(n26_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n2_R1x2_0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u16 (.O6(n27_C2o1g_0), .O5(n28_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n16_R3x2_4), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u17 (.O6(n29_C2o1g_0), .O5(n30_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n3_R1x2_1), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u18 (.O6(n31_C2o1g_0), .O5(n32_C2o1g_1),
    .I0(a[3]), .I1(b[2]), .I2(a[5]), .I3(b[0]), .I4(n17_R3x3_0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u19 (.O6(n33_C2o1g_0), .O5(n34_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n4_R1x2_0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u20 (.O6(n35_C2o1g_0), .O5(n36_C2o1g_1),
    .I0(a[4]), .I1(b[2]), .I2(a[6]), .I3(b[0]), .I4(n18_R3x3_1), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u21 (.O6(n37_C2o1g_0), .O5(n38_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n5_R1x2_1), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u22 (.O6(n39_C2o1g_0), .O5(n40_C2o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(a[2]), .I3(b[6]), .I4(n6_R1x2_0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u23 (.O6(n41_C2o1g_0), .O5(n42_C2o1g_1),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n7_R1x2_1), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u24 (.O6(n43_C2o1g_0), .O5(n44_C2o1g_1),
    .I0(a[6]), .I1(b[3]), .I2(a[7]), .I3(b[2]), .I4(n21_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u25 (.O6(n45_C2o1g_0), .O5(n46_C2o1g_1),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n8_R2x1_0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u26 (.O6(n47_C2o1g_0), .O5(n48_C2o1g_1),
    .I0(a[6]), .I1(b[5]), .I2(a[7]), .I3(b[4]), .I4(n9_R2x1_1), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u27 (.O6(n49_C2o1g_0), .O5(n50_C2o1g_1),
    .I0(a[5]), .I1(b[7]), .I2(a[7]), .I3(b[5]), .I4(n11_R2x1_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h9696969600000000)) u28 (.O6(n51_ch1_5_p), .O5(n52_ch1_5_m),
    .I0(n26_C2o1g_1), .I1(n28_C2o1g_1), .I2(n29_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u29 (.O6(n53_ch1_6_p), .O5(n54_ch1_6_m),
    .I0(n26_C2o1g_1), .I1(n28_C2o1g_1), .I2(n29_C2o1g_0), .I3(n30_C2o1g_1), .I4(n32_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u30 (.O6(n55_ch1_7_p), .O5(n56_ch1_7_m),
    .I0(n30_C2o1g_1), .I1(n32_C2o1g_1), .I2(n19_R3x3_2), .I3(n34_C2o1g_1), .I4(n36_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u31 (.O6(n57_ch1_8_p), .O5(n58_ch1_8_m),
    .I0(n19_R3x3_2), .I1(n34_C2o1g_1), .I2(n36_C2o1g_1), .I3(n20_R3x3_3), .I4(n38_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u32 (.O6(n59_ch1_9_p), .O5(n60_ch1_9_m),
    .I0(n20_R3x3_3), .I1(n38_C2o1g_1), .I2(n40_C2o1g_1), .I3(n41_C2o1g_0), .I4(n43_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u33 (.O6(n61_ch1_10_p), .O5(n62_ch1_10_m),
    .I0(n40_C2o1g_1), .I1(n41_C2o1g_0), .I2(n43_C2o1g_0), .I3(n22_R3x3_5), .I4(n42_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u34 (.O6(n63_ch1_11_p), .O5(n64_ch1_11_m),
    .I0(n22_R3x3_5), .I1(n42_C2o1g_1), .I2(n10_R2x1_0), .I3(n46_C2o1g_1), .I4(n47_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u35 (.O6(n65_ch1_12_p), .O5(n66_ch1_12_m),
    .I0(n10_R2x1_0), .I1(n46_C2o1g_1), .I2(n47_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h0000000000000000)) u36 (.O6(n67_ch1_13_p), .O5(n68_ch1_13_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u37 (.O6(n87_C2o1g_0), .O5(n88_C2o1g_1),
    .I0(a[6]), .I1(b[1]), .I2(a[7]), .I3(b[0]), .I4(n37_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u38 (.O6(n89_C2o1g_0), .O5(n90_C2o1g_1),
    .I0(a[6]), .I1(b[2]), .I2(a[7]), .I3(b[1]), .I4(n39_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u39 (.O6(n91_C2o1g_0), .O5(n92_C2o1g_1),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n44_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u40 (.O6(n93_C2o1g_0), .O5(n94_C2o1g_1),
    .I0(a[6]), .I1(b[7]), .I2(a[7]), .I3(b[6]), .I4(n50_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7878787800000000)) u41 (.O6(n95_ch2_2_p), .O5(n96_ch2_2_m),
    .I0(a[0]), .I1(b[2]), .I2(n14_R3x2_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u42 (.O6(n97_ch2_3_p), .O5(n98_ch2_3_m),
    .I0(a[0]), .I1(b[2]), .I2(n14_R3x2_2), .I3(n15_R3x2_3), .I4(n23_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u43 (.O6(n99_ch2_4_p), .O5(n100_ch2_4_m),
    .I0(n15_R3x2_3), .I1(n23_C2o1g_0), .I2(n24_C2o1g_1), .I3(n25_C2o1g_0), .I4(n27_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u44 (.O6(n101_ch2_5_p), .O5(n102_ch2_5_m),
    .I0(n24_C2o1g_1), .I1(n25_C2o1g_0), .I2(n27_C2o1g_0), .I3(n31_C2o1g_0), .I4(n69_sum1_5), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u45 (.O6(n103_ch2_6_p), .O5(n104_ch2_6_m),
    .I0(n31_C2o1g_0), .I1(n69_sum1_5), .I2(n33_C2o1g_0), .I3(n35_C2o1g_0), .I4(n71_sum1_6), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u46 (.O6(n105_ch2_7_p), .O5(n106_ch2_7_m),
    .I0(n33_C2o1g_0), .I1(n35_C2o1g_0), .I2(n71_sum1_6), .I3(n73_sum1_7), .I4(n87_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u47 (.O6(n107_ch2_8_p), .O5(n108_ch2_8_m),
    .I0(n73_sum1_7), .I1(n87_C2o1g_0), .I2(n75_sum1_8), .I3(n88_C2o1g_1), .I4(n89_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u48 (.O6(n109_ch2_9_p), .O5(n110_ch2_9_m),
    .I0(n75_sum1_8), .I1(n88_C2o1g_1), .I2(n89_C2o1g_0), .I3(n77_sum1_9), .I4(n90_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u49 (.O6(n111_ch2_10_p), .O5(n112_ch2_10_m),
    .I0(n77_sum1_9), .I1(n90_C2o1g_1), .I2(n45_C2o1g_0), .I3(n79_sum1_10), .I4(n91_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u50 (.O6(n113_ch2_11_p), .O5(n114_ch2_11_m),
    .I0(n45_C2o1g_0), .I1(n79_sum1_10), .I2(n91_C2o1g_0), .I3(n81_sum1_11), .I4(n92_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h7887877888888888)) u51 (.O6(n115_ch2_12_p), .O5(n116_ch2_12_m),
    .I0(n81_sum1_11), .I1(n92_C2o1g_1), .I2(n48_C2o1g_1), .I3(n49_C2o1g_0), .I4(n83_sum1_12), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u52 (.O6(n117_ch2_13_p), .O5(n118_ch2_13_m),
    .I0(n48_C2o1g_1), .I1(n49_C2o1g_0), .I2(n83_sum1_12), .I3(n85_sum1_13), .I4(n93_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h8777788888888888)) u53 (.O6(n119_ch2_14_p), .O5(n120_ch2_14_m),
    .I0(n85_sum1_13), .I1(n93_C2o1g_0), .I2(a[7]), .I3(b[7]), .I4(n94_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) LUT6_2 #(.INIT(64'h8080808080808080)) u54 (.O6(n121_ch2_15_p), .O5(n122_ch2_15_m),
    .I0(a[7]), .I1(b[7]), .I2(n94_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_8x8" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_5_7_0 (
    .CO({n84_co1_12,n82_co1_11,n80_co1_10,n78_co1_9,n76_co1_8,n74_co1_7,n72_co1_6,n70_co1_5}), .O({n83_sum1_12,n81_sum1_11,n79_sum1_10,n77_sum1_9,n75_sum1_8,n73_sum1_7,n71_sum1_6,n69_sum1_5}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n66_ch1_12_m,n64_ch1_11_m,n62_ch1_10_m,n60_ch1_9_m,n58_ch1_8_m,n56_ch1_7_m,n54_ch1_6_m,n52_ch1_5_m}), .S({n65_ch1_12_p,n63_ch1_11_p,n61_ch1_10_p,n59_ch1_9_p,n57_ch1_8_p,n55_ch1_7_p,n53_ch1_6_p,n51_ch1_5_p}));
  wire cy_1_5_7_8_pad_o1, cy_1_5_7_8_pad_c1;
  wire cy_1_5_7_8_pad_o2, cy_1_5_7_8_pad_c2;
  wire cy_1_5_7_8_pad_o3, cy_1_5_7_8_pad_c3;
  wire cy_1_5_7_8_pad_o4, cy_1_5_7_8_pad_c4;
  wire cy_1_5_7_8_pad_o5, cy_1_5_7_8_pad_c5;
  wire cy_1_5_7_8_pad_o6, cy_1_5_7_8_pad_c6;
  wire cy_1_5_7_8_pad_o7, cy_1_5_7_8_pad_c7;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_8x8" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_5_7_8 (
    .CO({cy_1_5_7_8_pad_c7,cy_1_5_7_8_pad_c6,cy_1_5_7_8_pad_c5,cy_1_5_7_8_pad_c4,cy_1_5_7_8_pad_c3,cy_1_5_7_8_pad_c2,cy_1_5_7_8_pad_c1,n86_co1_13}), .O({cy_1_5_7_8_pad_o7,cy_1_5_7_8_pad_o6,cy_1_5_7_8_pad_o5,cy_1_5_7_8_pad_o4,cy_1_5_7_8_pad_o3,cy_1_5_7_8_pad_o2,cy_1_5_7_8_pad_o1,n85_sum1_13}),
    .CI(n84_co1_12), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,n68_ch1_13_m}), .S({n12_R3x2_0,n10_R2x1_0,n8_R2x1_0,n6_R1x2_0,n4_R1x2_0,n2_R1x2_0,n1_R1x1_0,n67_ch1_13_p}));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_8x8" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_13_0 (
    .CO({n138_co2_9,n136_co2_8,n134_co2_7,n132_co2_6,n130_co2_5,n128_co2_4,n126_co2_3,n124_co2_2}), .O({n137_sum2_9,n135_sum2_8,n133_sum2_7,n131_sum2_6,n129_sum2_5,n127_sum2_4,n125_sum2_3,n123_sum2_2}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n110_ch2_9_m,n108_ch2_8_m,n106_ch2_7_m,n104_ch2_6_m,n102_ch2_5_m,n100_ch2_4_m,n98_ch2_3_m,n96_ch2_2_m}), .S({n109_ch2_9_p,n107_ch2_8_p,n105_ch2_7_p,n103_ch2_6_p,n101_ch2_5_p,n99_ch2_4_p,n97_ch2_3_p,n95_ch2_2_p}));
  wire cy_2_2_13_8_pad_o6, cy_2_2_13_8_pad_c6;
  wire cy_2_2_13_8_pad_o7, cy_2_2_13_8_pad_c7;
  (* RLOC = "X0Y3", U_SET = "sffu_mult_8x8" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_13_8 (
    .CO({cy_2_2_13_8_pad_c7,cy_2_2_13_8_pad_c6,n150_co2_15,n148_co2_14,n146_co2_13,n144_co2_12,n142_co2_11,n140_co2_10}), .O({cy_2_2_13_8_pad_o7,cy_2_2_13_8_pad_o6,n149_sum2_15,n147_sum2_14,n145_sum2_13,n143_sum2_12,n141_sum2_11,n139_sum2_10}),
    .CI(n138_co2_9), .CI_TOP(1'b0), .DI({1'b0,1'b0,n122_ch2_15_m,n120_ch2_14_m,n118_ch2_13_m,n116_ch2_12_m,n114_ch2_11_m,n112_ch2_10_m}), .S({n16_R3x2_4,n14_R3x2_2,n121_ch2_15_p,n119_ch2_14_p,n117_ch2_13_p,n115_ch2_12_p,n113_ch2_11_p,n111_ch2_10_p}));
  assign r[0] = n12_R3x2_0;
  assign r[1] = n13_R3x2_1;
  assign r[2] = n123_sum2_2;
  assign r[3] = n125_sum2_3;
  assign r[4] = n127_sum2_4;
  assign r[5] = n129_sum2_5;
  assign r[6] = n131_sum2_6;
  assign r[7] = n133_sum2_7;
  assign r[8] = n135_sum2_8;
  assign r[9] = n137_sum2_9;
  assign r[10] = n139_sum2_10;
  assign r[11] = n141_sum2_11;
  assign r[12] = n143_sum2_12;
  assign r[13] = n145_sum2_13;
  assign r[14] = n147_sum2_14;
  assign r[15] = n149_sum2_15;
endmodule
