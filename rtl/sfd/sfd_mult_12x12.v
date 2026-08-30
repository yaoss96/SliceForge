// SliceForge: ILP-based slice-granular multiplier
// 12 x 12, 101 LUT sites, 19 CARRY4
module sfd_mult_12x12 (
  input  wire [11:0] a,
  input  wire [11:0] b,
  output wire [23:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R2x1_0;
  wire n6_R2x1_1;
  wire n7_R2x1_0;
  wire n8_R2x1_1;
  wire n9_R2x2_0;
  wire n10_R2x2_1;
  wire n11_R2x2_2;
  wire n12_R2x2_3;
  wire n13_R3x2_0;
  wire n14_R3x2_1;
  wire n15_R3x2_2;
  wire n16_R3x2_3;
  wire n17_R3x2_4;
  wire n18_R3x3_0;
  wire n19_R3x3_1;
  wire n20_R3x3_2;
  wire n21_R3x3_3;
  wire n22_R3x3_4;
  wire n23_R3x3_5;
  wire n24_ch0_9_p;
  wire n25_ch0_9_m;
  wire n26_ch0_10_p;
  wire n27_ch0_10_m;
  wire n28_ch0_11_p;
  wire n29_ch0_11_m;
  wire n30_ch0_12_p;
  wire n31_ch0_12_m;
  wire n32_ch0_13_p;
  wire n33_ch0_13_m;
  wire n34_ch0_14_p;
  wire n35_ch0_14_m;
  wire n36_ch0_15_p;
  wire n51_ch0_5_p;
  wire n52_ch0_5_m;
  wire n53_ch0_6_p;
  wire n54_ch0_6_m;
  wire n55_ch0_7_p;
  wire n56_ch0_7_m;
  wire n57_ch0_8_p;
  wire n58_ch0_8_m;
  wire n59_ch0_9_p;
  wire n60_ch0_9_m;
  wire n61_ch0_10_p;
  wire n62_ch0_10_m;
  wire n63_ch0_11_p;
  wire n64_ch0_11_m;
  wire n65_ch0_12_p;
  wire n66_ch0_12_m;
  wire n67_ch0_13_p;
  wire n68_ch0_13_m;
  wire n69_ch0_14_p;
  wire n70_ch0_14_m;
  wire n71_ch0_15_p;
  wire n72_ch0_15_m;
  wire n73_ch0_16_p;
  wire n74_ch0_16_m;
  wire n75_ch0_17_p;
  wire n76_ch0_17_m;
  wire n77_ch0_18_p;
  wire n78_ch0_18_m;
  wire n79_ch0_19_p;
  wire n80_ch0_19_m;
  wire n81_ch0_20_p;
  wire n114_C2o0g_0;
  wire n115_C2o0g_1;
  wire n116_C2o1g_0;
  wire n117_C2o1g_1;
  wire n118_C2o1g_0;
  wire n119_C2o1g_1;
  wire n120_C2o1g_0;
  wire n121_C2o1g_1;
  wire n122_C2o1g_0;
  wire n123_C2o1g_1;
  wire n124_C2o1g_0;
  wire n125_C2o1g_1;
  wire n126_C2o1g_0;
  wire n127_C2o1g_1;
  wire n128_C2o1g_0;
  wire n129_C2o1g_1;
  wire n130_C2o1g_0;
  wire n131_C2o1g_1;
  wire n132_C2o1g_0;
  wire n133_C2o1g_1;
  wire n134_ch1_2_p;
  wire n135_ch1_2_m;
  wire n136_ch1_3_p;
  wire n137_ch1_3_m;
  wire n138_ch1_4_p;
  wire n139_ch1_4_m;
  wire n140_ch1_5_p;
  wire n141_ch1_5_m;
  wire n142_ch1_6_p;
  wire n143_ch1_6_m;
  wire n144_ch1_7_p;
  wire n145_ch1_7_m;
  wire n146_ch1_8_p;
  wire n147_ch1_8_m;
  wire n148_ch1_9_p;
  wire n149_ch1_9_m;
  wire n150_ch1_10_p;
  wire n151_ch1_10_m;
  wire n152_ch1_11_p;
  wire n153_ch1_11_m;
  wire n154_ch1_12_p;
  wire n155_ch1_12_m;
  wire n156_ch1_13_p;
  wire n157_ch1_13_m;
  wire n158_ch1_14_p;
  wire n159_ch1_14_m;
  wire n160_ch1_15_p;
  wire n161_ch1_15_m;
  wire n162_ch1_16_p;
  wire n163_ch1_16_m;
  wire n164_ch1_17_p;
  wire n197_ch1_6_p;
  wire n198_ch1_6_m;
  wire n199_ch1_7_p;
  wire n200_ch1_7_m;
  wire n201_ch1_8_p;
  wire n202_ch1_8_m;
  wire n203_ch1_9_p;
  wire n204_ch1_9_m;
  wire n205_ch1_10_p;
  wire n206_ch1_10_m;
  wire n207_ch1_11_p;
  wire n208_ch1_11_m;
  wire n209_ch1_12_p;
  wire n210_ch1_12_m;
  wire n211_ch1_13_p;
  wire n212_ch1_13_m;
  wire n213_ch1_14_p;
  wire n214_ch1_14_m;
  wire n215_ch1_15_p;
  wire n216_ch1_15_m;
  wire n217_ch1_16_p;
  wire n218_ch1_16_m;
  wire n219_ch1_17_p;
  wire n220_ch1_17_m;
  wire n221_ch1_18_p;
  wire n222_ch1_18_m;
  wire n223_ch1_19_p;
  wire n224_ch1_19_m;
  wire n225_ch1_20_p;
  wire n226_ch1_20_m;
  wire n227_ch1_21_p;
  wire n260_C2o1g_0;
  wire n261_C2o1g_1;
  wire n262_C2o1g_0;
  wire n263_C2o1g_1;
  wire n264_ch2_4_p;
  wire n265_ch2_4_m;
  wire n266_ch2_5_p;
  wire n267_ch2_5_m;
  wire n268_ch2_6_p;
  wire n269_ch2_6_m;
  wire n270_ch2_7_p;
  wire n271_ch2_7_m;
  wire n272_ch2_8_p;
  wire n273_ch2_8_m;
  wire n274_ch2_9_p;
  wire n275_ch2_9_m;
  wire n276_ch2_10_p;
  wire n277_ch2_10_m;
  wire n278_ch2_11_p;
  wire n279_ch2_11_m;
  wire n280_ch2_12_p;
  wire n281_ch2_12_m;
  wire n282_ch2_13_p;
  wire n283_ch2_13_m;
  wire n284_ch2_14_p;
  wire n285_ch2_14_m;
  wire n286_ch2_15_p;
  wire n287_ch2_15_m;
  wire n288_ch2_16_p;
  wire n289_ch2_16_m;
  wire n290_ch2_17_p;
  wire n291_ch2_17_m;
  wire n292_ch2_18_p;
  wire n293_ch2_18_m;
  wire n294_ch2_19_p;
  wire n295_ch2_19_m;
  wire n296_ch2_20_p;
  wire n297_ch2_20_m;
  wire n298_ch2_21_p;
  wire n299_ch2_21_m;
  wire n300_ch2_22_p;
  wire n301_ch2_22_m;
  wire n302_ch2_23_p;
  wire n37_sum0_9;
  wire n38_co0_9;
  wire n39_sum0_10;
  wire n40_co0_10;
  wire n41_sum0_11;
  wire n42_co0_11;
  wire n43_sum0_12;
  wire n44_co0_12;
  wire n45_sum0_13;
  wire n46_co0_13;
  wire n47_sum0_14;
  wire n48_co0_14;
  wire n49_sum0_15;
  wire n50_co0_15;
  wire n82_sum0_5;
  wire n83_co0_5;
  wire n84_sum0_6;
  wire n85_co0_6;
  wire n86_sum0_7;
  wire n87_co0_7;
  wire n88_sum0_8;
  wire n89_co0_8;
  wire n90_sum0_9;
  wire n91_co0_9;
  wire n92_sum0_10;
  wire n93_co0_10;
  wire n94_sum0_11;
  wire n95_co0_11;
  wire n96_sum0_12;
  wire n97_co0_12;
  wire n98_sum0_13;
  wire n99_co0_13;
  wire n100_sum0_14;
  wire n101_co0_14;
  wire n102_sum0_15;
  wire n103_co0_15;
  wire n104_sum0_16;
  wire n105_co0_16;
  wire n106_sum0_17;
  wire n107_co0_17;
  wire n108_sum0_18;
  wire n109_co0_18;
  wire n110_sum0_19;
  wire n111_co0_19;
  wire n112_sum0_20;
  wire n113_co0_20;
  wire n165_sum1_2;
  wire n166_co1_2;
  wire n167_sum1_3;
  wire n168_co1_3;
  wire n169_sum1_4;
  wire n170_co1_4;
  wire n171_sum1_5;
  wire n172_co1_5;
  wire n173_sum1_6;
  wire n174_co1_6;
  wire n175_sum1_7;
  wire n176_co1_7;
  wire n177_sum1_8;
  wire n178_co1_8;
  wire n179_sum1_9;
  wire n180_co1_9;
  wire n181_sum1_10;
  wire n182_co1_10;
  wire n183_sum1_11;
  wire n184_co1_11;
  wire n185_sum1_12;
  wire n186_co1_12;
  wire n187_sum1_13;
  wire n188_co1_13;
  wire n189_sum1_14;
  wire n190_co1_14;
  wire n191_sum1_15;
  wire n192_co1_15;
  wire n193_sum1_16;
  wire n194_co1_16;
  wire n195_sum1_17;
  wire n196_co1_17;
  wire n228_sum1_6;
  wire n229_co1_6;
  wire n230_sum1_7;
  wire n231_co1_7;
  wire n232_sum1_8;
  wire n233_co1_8;
  wire n234_sum1_9;
  wire n235_co1_9;
  wire n236_sum1_10;
  wire n237_co1_10;
  wire n238_sum1_11;
  wire n239_co1_11;
  wire n240_sum1_12;
  wire n241_co1_12;
  wire n242_sum1_13;
  wire n243_co1_13;
  wire n244_sum1_14;
  wire n245_co1_14;
  wire n246_sum1_15;
  wire n247_co1_15;
  wire n248_sum1_16;
  wire n249_co1_16;
  wire n250_sum1_17;
  wire n251_co1_17;
  wire n252_sum1_18;
  wire n253_co1_18;
  wire n254_sum1_19;
  wire n255_co1_19;
  wire n256_sum1_20;
  wire n257_co1_20;
  wire n258_sum1_21;
  wire n259_co1_21;
  wire n303_sum2_4;
  wire n304_co2_4;
  wire n305_sum2_5;
  wire n306_co2_5;
  wire n307_sum2_6;
  wire n308_co2_6;
  wire n309_sum2_7;
  wire n310_co2_7;
  wire n311_sum2_8;
  wire n312_co2_8;
  wire n313_sum2_9;
  wire n314_co2_9;
  wire n315_sum2_10;
  wire n316_co2_10;
  wire n317_sum2_11;
  wire n318_co2_11;
  wire n319_sum2_12;
  wire n320_co2_12;
  wire n321_sum2_13;
  wire n322_co2_13;
  wire n323_sum2_14;
  wire n324_co2_14;
  wire n325_sum2_15;
  wire n326_co2_15;
  wire n327_sum2_16;
  wire n328_co2_16;
  wire n329_sum2_17;
  wire n330_co2_17;
  wire n331_sum2_18;
  wire n332_co2_18;
  wire n333_sum2_19;
  wire n334_co2_19;
  wire n335_sum2_20;
  wire n336_co2_20;
  wire n337_sum2_21;
  wire n338_co2_21;
  wire n339_sum2_22;
  wire n340_co2_22;
  wire n341_sum2_23;
  wire n342_co2_23;
  (* RLOC = "X0Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[6]), .I1(b[1]), .I2(b[2]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[1]), .I1(a[2]), .I2(b[5]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n5_R2x1_0), .O5(n6_R2x1_1),
    .I0(a[2]), .I1(a[3]), .I2(b[0]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u3 (.O6(n7_R2x1_0), .O5(n8_R2x1_1),
    .I0(a[2]), .I1(a[3]), .I2(b[4]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n9_R2x2_0), .O5(n10_R2x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u5 (.O6(n11_R2x2_2), .O5(n12_R2x2_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n13_R3x2_0), .O5(n14_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u7 (.O6(n15_R3x2_2), .O5(n16_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u8 (.O(n17_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n18_R3x3_0), .O5(n19_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u10 (.O(n20_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u11 (.O(n21_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u12 (.O(n22_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u13 (.O(n23_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u14 (.O6(n24_ch0_9_p), .O5(n25_ch0_9_m),
    .I0(a[1]), .I1(b[8]), .I2(a[2]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u15 (.O6(n26_ch0_10_p), .O5(n27_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n25_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u16 (.O6(n28_ch0_11_p), .O5(n29_ch0_11_m),
    .I0(a[3]), .I1(b[8]), .I2(a[4]), .I3(b[7]), .I4(n27_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u17 (.O6(n30_ch0_12_p), .O5(n31_ch0_12_m),
    .I0(a[3]), .I1(b[9]), .I2(a[4]), .I3(b[8]), .I4(n29_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u18 (.O6(n32_ch0_13_p), .O5(n33_ch0_13_m),
    .I0(a[3]), .I1(b[10]), .I2(a[4]), .I3(b[9]), .I4(n31_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u19 (.O6(n34_ch0_14_p), .O5(n35_ch0_14_m),
    .I0(a[3]), .I1(b[11]), .I2(a[4]), .I3(b[10]), .I4(n33_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u20 (.O(n36_ch0_15_p),
    .I0(n35_ch0_14_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u21 (.O6(n51_ch0_5_p), .O5(n52_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u22 (.O6(n53_ch0_6_p), .O5(n54_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[3]), .I3(b[3]), .I4(n52_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u23 (.O6(n55_ch0_7_p), .O5(n56_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n54_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u24 (.O6(n57_ch0_8_p), .O5(n58_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(n56_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u25 (.O6(n59_ch0_9_p), .O5(n60_ch0_9_m),
    .I0(a[3]), .I1(b[6]), .I2(a[4]), .I3(b[5]), .I4(n58_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u26 (.O6(n61_ch0_10_p), .O5(n62_ch0_10_m),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n60_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u27 (.O6(n63_ch0_11_p), .O5(n64_ch0_11_m),
    .I0(a[5]), .I1(b[6]), .I2(a[6]), .I3(b[5]), .I4(n62_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u28 (.O6(n65_ch0_12_p), .O5(n66_ch0_12_m),
    .I0(a[5]), .I1(b[7]), .I2(a[6]), .I3(b[6]), .I4(n64_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u29 (.O6(n67_ch0_13_p), .O5(n68_ch0_13_m),
    .I0(a[5]), .I1(b[8]), .I2(a[6]), .I3(b[7]), .I4(n66_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u30 (.O6(n69_ch0_14_p), .O5(n70_ch0_14_m),
    .I0(a[5]), .I1(b[9]), .I2(a[6]), .I3(b[8]), .I4(n68_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u31 (.O6(n71_ch0_15_p), .O5(n72_ch0_15_m),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n70_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u32 (.O6(n73_ch0_16_p), .O5(n74_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(a[6]), .I3(b[10]), .I4(n72_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u33 (.O6(n75_ch0_17_p), .O5(n76_ch0_17_m),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n74_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u34 (.O6(n77_ch0_18_p), .O5(n78_ch0_18_m),
    .I0(a[7]), .I1(b[11]), .I2(a[8]), .I3(b[10]), .I4(n76_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u35 (.O6(n79_ch0_19_p), .O5(n80_ch0_19_m),
    .I0(a[8]), .I1(b[11]), .I2(a[9]), .I3(b[10]), .I4(n78_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u36 (.O(n81_ch0_20_p),
    .I0(n80_ch0_19_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u37 (.O6(n114_C2o0g_0), .O5(n115_C2o0g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u38 (.O6(n116_C2o1g_0), .O5(n117_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(n6_R2x1_1), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u39 (.O6(n118_C2o1g_0), .O5(n119_C2o1g_1),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n2_R1x2_1), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u40 (.O6(n120_C2o1g_0), .O5(n121_C2o1g_1),
    .I0(a[5]), .I1(b[4]), .I2(a[6]), .I3(b[3]), .I4(n18_R3x3_0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u41 (.O6(n122_C2o1g_0), .O5(n123_C2o1g_1),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n19_R3x3_1), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u42 (.O6(n124_C2o1g_0), .O5(n125_C2o1g_1),
    .I0(a[7]), .I1(b[4]), .I2(a[8]), .I3(b[3]), .I4(n20_R3x3_2), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u43 (.O6(n126_C2o1g_0), .O5(n127_C2o1g_1),
    .I0(a[7]), .I1(b[5]), .I2(a[8]), .I3(b[4]), .I4(n21_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u44 (.O6(n128_C2o1g_0), .O5(n129_C2o1g_1),
    .I0(a[7]), .I1(b[6]), .I2(a[8]), .I3(b[5]), .I4(n22_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u45 (.O6(n130_C2o1g_0), .O5(n131_C2o1g_1),
    .I0(a[7]), .I1(b[7]), .I2(a[8]), .I3(b[6]), .I4(n23_R3x3_5), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u46 (.O6(n132_C2o1g_0), .O5(n133_C2o1g_1),
    .I0(a[6]), .I1(b[9]), .I2(a[7]), .I3(b[8]), .I4(n13_R3x2_0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u47 (.O6(n134_ch1_2_p), .O5(n135_ch1_2_m),
    .I0(a[0]), .I1(b[2]), .I2(n5_R2x1_0), .I3(n11_R2x2_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u48 (.O6(n136_ch1_3_p), .O5(n137_ch1_3_m),
    .I0(a[2]), .I1(b[1]), .I2(n12_R2x2_3), .I3(n116_C2o1g_0), .I4(n135_ch1_2_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u49 (.O6(n138_ch1_4_p), .O5(n139_ch1_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n137_ch1_3_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u50 (.O6(n140_ch1_5_p), .O5(n141_ch1_5_m),
    .I0(a[4]), .I1(b[1]), .I2(n82_sum0_5), .I3(n114_C2o0g_0), .I4(n139_ch1_4_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u51 (.O6(n142_ch1_6_p), .O5(n143_ch1_6_m),
    .I0(a[4]), .I1(b[2]), .I2(n3_R2x1_0), .I3(n7_R2x1_0), .I4(n141_ch1_5_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u52 (.O6(n144_ch1_7_p), .O5(n145_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(n1_R1x2_0), .I3(n4_R2x1_1), .I4(n143_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u53 (.O6(n146_ch1_8_p), .O5(n147_ch1_8_m),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n145_ch1_7_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u54 (.O6(n148_ch1_9_p), .O5(n149_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n37_sum0_9), .I3(n90_sum0_9), .I4(n147_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u55 (.O6(n150_ch1_10_p), .O5(n151_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n39_sum0_10), .I3(n92_sum0_10), .I4(n149_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u56 (.O6(n152_ch1_11_p), .O5(n153_ch1_11_m),
    .I0(a[9]), .I1(b[2]), .I2(n41_sum0_11), .I3(n94_sum0_11), .I4(n151_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u57 (.O6(n154_ch1_12_p), .O5(n155_ch1_12_m),
    .I0(a[9]), .I1(b[3]), .I2(n43_sum0_12), .I3(n96_sum0_12), .I4(n153_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u58 (.O6(n156_ch1_13_p), .O5(n157_ch1_13_m),
    .I0(a[9]), .I1(b[4]), .I2(n45_sum0_13), .I3(n98_sum0_13), .I4(n155_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u59 (.O6(n158_ch1_14_p), .O5(n159_ch1_14_m),
    .I0(a[9]), .I1(b[5]), .I2(n47_sum0_14), .I3(n100_sum0_14), .I4(n157_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u60 (.O6(n160_ch1_15_p), .O5(n161_ch1_15_m),
    .I0(a[9]), .I1(b[6]), .I2(n49_sum0_15), .I3(n102_sum0_15), .I4(n159_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u61 (.O6(n162_ch1_16_p), .O5(n163_ch1_16_m),
    .I0(a[7]), .I1(b[9]), .I2(n14_R3x2_1), .I3(n50_co0_15), .I4(n161_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u62 (.O(n164_ch1_17_p),
    .I0(n163_ch1_16_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u63 (.O6(n197_ch1_6_p), .O5(n198_ch1_6_m),
    .I0(a[5]), .I1(b[1]), .I2(n84_sum0_6), .I3(n115_C2o0g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u64 (.O6(n199_ch1_7_p), .O5(n200_ch1_7_m),
    .I0(a[5]), .I1(b[2]), .I2(n8_R2x1_1), .I3(n86_sum0_7), .I4(n198_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u65 (.O6(n201_ch1_8_p), .O5(n202_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n88_sum0_8), .I3(n118_C2o1g_0), .I4(n200_ch1_7_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u66 (.O6(n203_ch1_9_p), .O5(n204_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n119_C2o1g_1), .I3(n120_C2o1g_0), .I4(n202_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u67 (.O6(n205_ch1_10_p), .O5(n206_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n121_C2o1g_1), .I3(n122_C2o1g_0), .I4(n204_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u68 (.O6(n207_ch1_11_p), .O5(n208_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n123_C2o1g_1), .I3(n124_C2o1g_0), .I4(n206_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u69 (.O6(n209_ch1_12_p), .O5(n210_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n125_C2o1g_1), .I3(n126_C2o1g_0), .I4(n208_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u70 (.O6(n211_ch1_13_p), .O5(n212_ch1_13_m),
    .I0(a[10]), .I1(b[3]), .I2(n127_C2o1g_1), .I3(n128_C2o1g_0), .I4(n210_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u71 (.O6(n213_ch1_14_p), .O5(n214_ch1_14_m),
    .I0(a[10]), .I1(b[4]), .I2(n129_C2o1g_1), .I3(n130_C2o1g_0), .I4(n212_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u72 (.O6(n215_ch1_15_p), .O5(n216_ch1_15_m),
    .I0(a[10]), .I1(b[5]), .I2(n131_C2o1g_1), .I3(n132_C2o1g_0), .I4(n214_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n217_ch1_16_p), .O5(n218_ch1_16_m),
    .I0(a[10]), .I1(b[6]), .I2(n104_sum0_16), .I3(n133_C2o1g_1), .I4(n216_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n219_ch1_17_p), .O5(n220_ch1_17_m),
    .I0(a[8]), .I1(b[9]), .I2(n15_R3x2_2), .I3(n106_sum0_17), .I4(n218_ch1_16_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u75 (.O6(n221_ch1_18_p), .O5(n222_ch1_18_m),
    .I0(a[9]), .I1(b[9]), .I2(n16_R3x2_3), .I3(n108_sum0_18), .I4(n220_ch1_17_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877880808080)) u76 (.O6(n223_ch1_19_p), .O5(n224_ch1_19_m),
    .I0(a[10]), .I1(b[9]), .I2(n17_R3x2_4), .I3(n222_ch1_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u77 (.O6(n225_ch1_20_p), .O5(n226_ch1_20_m),
    .I0(a[9]), .I1(b[11]), .I2(a[10]), .I3(b[10]), .I4(n224_ch1_19_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u78 (.O(n227_ch1_21_p),
    .I0(n226_ch1_20_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u79 (.O6(n260_C2o1g_0), .O5(n261_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n117_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u80 (.O6(n262_C2o1g_0), .O5(n263_C2o1g_1),
    .I0(a[10]), .I1(b[11]), .I2(a[11]), .I3(b[10]), .I4(n113_co0_20), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u81 (.O6(n264_ch2_4_p), .O5(n265_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n169_sum1_4), .I3(n260_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u82 (.O6(n266_ch2_5_p), .O5(n267_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n171_sum1_5), .I3(n261_C2o1g_1), .I4(n265_ch2_4_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u83 (.O6(n268_ch2_6_p), .O5(n269_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n173_sum1_6), .I3(n228_sum1_6), .I4(n267_ch2_5_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u84 (.O6(n270_ch2_7_p), .O5(n271_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n175_sum1_7), .I3(n230_sum1_7), .I4(n269_ch2_6_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u85 (.O6(n272_ch2_8_p), .O5(n273_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n177_sum1_8), .I3(n232_sum1_8), .I4(n271_ch2_7_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u86 (.O6(n274_ch2_9_p), .O5(n275_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n179_sum1_9), .I3(n234_sum1_9), .I4(n273_ch2_8_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u87 (.O6(n276_ch2_10_p), .O5(n277_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n181_sum1_10), .I3(n236_sum1_10), .I4(n275_ch2_9_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u88 (.O6(n278_ch2_11_p), .O5(n279_ch2_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n183_sum1_11), .I3(n238_sum1_11), .I4(n277_ch2_10_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u89 (.O6(n280_ch2_12_p), .O5(n281_ch2_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n185_sum1_12), .I3(n240_sum1_12), .I4(n279_ch2_11_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u90 (.O6(n282_ch2_13_p), .O5(n283_ch2_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n187_sum1_13), .I3(n242_sum1_13), .I4(n281_ch2_12_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u91 (.O6(n284_ch2_14_p), .O5(n285_ch2_14_m),
    .I0(a[11]), .I1(b[3]), .I2(n189_sum1_14), .I3(n244_sum1_14), .I4(n283_ch2_13_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u92 (.O6(n286_ch2_15_p), .O5(n287_ch2_15_m),
    .I0(a[11]), .I1(b[4]), .I2(n191_sum1_15), .I3(n246_sum1_15), .I4(n285_ch2_14_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u93 (.O6(n288_ch2_16_p), .O5(n289_ch2_16_m),
    .I0(a[11]), .I1(b[5]), .I2(n193_sum1_16), .I3(n248_sum1_16), .I4(n287_ch2_15_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u94 (.O6(n290_ch2_17_p), .O5(n291_ch2_17_m),
    .I0(a[11]), .I1(b[6]), .I2(n195_sum1_17), .I3(n250_sum1_17), .I4(n289_ch2_16_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u95 (.O6(n292_ch2_18_p), .O5(n293_ch2_18_m),
    .I0(a[11]), .I1(b[7]), .I2(n196_co1_17), .I3(n252_sum1_18), .I4(n291_ch2_17_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u96 (.O6(n294_ch2_19_p), .O5(n295_ch2_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n110_sum0_19), .I3(n254_sum1_19), .I4(n293_ch2_18_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u97 (.O6(n296_ch2_20_p), .O5(n297_ch2_20_m),
    .I0(a[11]), .I1(b[9]), .I2(n112_sum0_20), .I3(n256_sum1_20), .I4(n295_ch2_19_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969688888888)) u98 (.O6(n298_ch2_21_p), .O5(n299_ch2_21_m),
    .I0(n258_sum1_21), .I1(n262_C2o1g_0), .I2(n297_ch2_20_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u99 (.O6(n300_ch2_22_p), .O5(n301_ch2_22_m),
    .I0(a[11]), .I1(b[11]), .I2(n259_co1_21), .I3(n263_C2o1g_1), .I4(n299_ch2_21_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u100 (.O(n302_ch2_23_p),
    .I0(n301_ch2_22_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_9_6_0 (
    .CO({n44_co0_12,n42_co0_11,n40_co0_10,n38_co0_9}), .O({n43_sum0_12,n41_sum0_11,n39_sum0_10,n37_sum0_9}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n29_ch0_11_m,n27_ch0_10_m,n25_ch0_9_m,1'b0}), .S({n30_ch0_12_p,n28_ch0_11_p,n26_ch0_10_p,n24_ch0_9_p}));
  wire cy_0_9_6_4_pad_o3, cy_0_9_6_4_pad_c3;
  (* RLOC = "X0Y1", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_9_6_4 (
    .CO({cy_0_9_6_4_pad_c3,n50_co0_15,n48_co0_14,n46_co0_13}), .O({cy_0_9_6_4_pad_o3,n49_sum0_15,n47_sum0_14,n45_sum0_13}),
    .CI(n44_co0_12), .CYINIT(1'b0), .DI({1'b0,n35_ch0_14_m,n33_ch0_13_m,n31_ch0_12_m}), .S({n1_R1x2_0,n36_ch0_15_p,n34_ch0_14_p,n32_ch0_13_p}));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_5_15_0 (
    .CO({n89_co0_8,n87_co0_7,n85_co0_6,n83_co0_5}), .O({n88_sum0_8,n86_sum0_7,n84_sum0_6,n82_sum0_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n56_ch0_7_m,n54_ch0_6_m,n52_ch0_5_m,1'b0}), .S({n57_ch0_8_p,n55_ch0_7_p,n53_ch0_6_p,n51_ch0_5_p}));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_5_15_4 (
    .CO({n97_co0_12,n95_co0_11,n93_co0_10,n91_co0_9}), .O({n96_sum0_12,n94_sum0_11,n92_sum0_10,n90_sum0_9}),
    .CI(n89_co0_8), .CYINIT(1'b0), .DI({n64_ch0_11_m,n62_ch0_10_m,n60_ch0_9_m,n58_ch0_8_m}), .S({n65_ch0_12_p,n63_ch0_11_p,n61_ch0_10_p,n59_ch0_9_p}));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_5_15_8 (
    .CO({n105_co0_16,n103_co0_15,n101_co0_14,n99_co0_13}), .O({n104_sum0_16,n102_sum0_15,n100_sum0_14,n98_sum0_13}),
    .CI(n97_co0_12), .CYINIT(1'b0), .DI({n72_ch0_15_m,n70_ch0_14_m,n68_ch0_13_m,n66_ch0_12_m}), .S({n73_ch0_16_p,n71_ch0_15_p,n69_ch0_14_p,n67_ch0_13_p}));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_12x12" *) CARRY4 cy_0_5_15_12 (
    .CO({n113_co0_20,n111_co0_19,n109_co0_18,n107_co0_17}), .O({n112_sum0_20,n110_sum0_19,n108_sum0_18,n106_sum0_17}),
    .CI(n105_co0_16), .CYINIT(1'b0), .DI({n80_ch0_19_m,n78_ch0_18_m,n76_ch0_17_m,n74_ch0_16_m}), .S({n81_ch0_20_p,n79_ch0_19_p,n77_ch0_18_p,n75_ch0_17_p}));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_2_15_0 (
    .CO({n172_co1_5,n170_co1_4,n168_co1_3,n166_co1_2}), .O({n171_sum1_5,n169_sum1_4,n167_sum1_3,n165_sum1_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n139_ch1_4_m,n137_ch1_3_m,n135_ch1_2_m,1'b0}), .S({n140_ch1_5_p,n138_ch1_4_p,n136_ch1_3_p,n134_ch1_2_p}));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_2_15_4 (
    .CO({n180_co1_9,n178_co1_8,n176_co1_7,n174_co1_6}), .O({n179_sum1_9,n177_sum1_8,n175_sum1_7,n173_sum1_6}),
    .CI(n172_co1_5), .CYINIT(1'b0), .DI({n147_ch1_8_m,n145_ch1_7_m,n143_ch1_6_m,n141_ch1_5_m}), .S({n148_ch1_9_p,n146_ch1_8_p,n144_ch1_7_p,n142_ch1_6_p}));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_2_15_8 (
    .CO({n188_co1_13,n186_co1_12,n184_co1_11,n182_co1_10}), .O({n187_sum1_13,n185_sum1_12,n183_sum1_11,n181_sum1_10}),
    .CI(n180_co1_9), .CYINIT(1'b0), .DI({n155_ch1_12_m,n153_ch1_11_m,n151_ch1_10_m,n149_ch1_9_m}), .S({n156_ch1_13_p,n154_ch1_12_p,n152_ch1_11_p,n150_ch1_10_p}));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_2_15_12 (
    .CO({n196_co1_17,n194_co1_16,n192_co1_15,n190_co1_14}), .O({n195_sum1_17,n193_sum1_16,n191_sum1_15,n189_sum1_14}),
    .CI(n188_co1_13), .CYINIT(1'b0), .DI({n163_ch1_16_m,n161_ch1_15_m,n159_ch1_14_m,n157_ch1_13_m}), .S({n164_ch1_17_p,n162_ch1_16_p,n160_ch1_15_p,n158_ch1_14_p}));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_6_15_0 (
    .CO({n235_co1_9,n233_co1_8,n231_co1_7,n229_co1_6}), .O({n234_sum1_9,n232_sum1_8,n230_sum1_7,n228_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n202_ch1_8_m,n200_ch1_7_m,n198_ch1_6_m,1'b0}), .S({n203_ch1_9_p,n201_ch1_8_p,n199_ch1_7_p,n197_ch1_6_p}));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_6_15_4 (
    .CO({n243_co1_13,n241_co1_12,n239_co1_11,n237_co1_10}), .O({n242_sum1_13,n240_sum1_12,n238_sum1_11,n236_sum1_10}),
    .CI(n235_co1_9), .CYINIT(1'b0), .DI({n210_ch1_12_m,n208_ch1_11_m,n206_ch1_10_m,n204_ch1_9_m}), .S({n211_ch1_13_p,n209_ch1_12_p,n207_ch1_11_p,n205_ch1_10_p}));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_6_15_8 (
    .CO({n251_co1_17,n249_co1_16,n247_co1_15,n245_co1_14}), .O({n250_sum1_17,n248_sum1_16,n246_sum1_15,n244_sum1_14}),
    .CI(n243_co1_13), .CYINIT(1'b0), .DI({n218_ch1_16_m,n216_ch1_15_m,n214_ch1_14_m,n212_ch1_13_m}), .S({n219_ch1_17_p,n217_ch1_16_p,n215_ch1_15_p,n213_ch1_14_p}));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_12x12" *) CARRY4 cy_1_6_15_12 (
    .CO({n259_co1_21,n257_co1_20,n255_co1_19,n253_co1_18}), .O({n258_sum1_21,n256_sum1_20,n254_sum1_19,n252_sum1_18}),
    .CI(n251_co1_17), .CYINIT(1'b0), .DI({n226_ch1_20_m,n224_ch1_19_m,n222_ch1_18_m,n220_ch1_17_m}), .S({n227_ch1_21_p,n225_ch1_20_p,n223_ch1_19_p,n221_ch1_18_p}));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_12x12" *) CARRY4 cy_2_4_19_0 (
    .CO({n310_co2_7,n308_co2_6,n306_co2_5,n304_co2_4}), .O({n309_sum2_7,n307_sum2_6,n305_sum2_5,n303_sum2_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n269_ch2_6_m,n267_ch2_5_m,n265_ch2_4_m,1'b0}), .S({n270_ch2_7_p,n268_ch2_6_p,n266_ch2_5_p,n264_ch2_4_p}));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_12x12" *) CARRY4 cy_2_4_19_4 (
    .CO({n318_co2_11,n316_co2_10,n314_co2_9,n312_co2_8}), .O({n317_sum2_11,n315_sum2_10,n313_sum2_9,n311_sum2_8}),
    .CI(n310_co2_7), .CYINIT(1'b0), .DI({n277_ch2_10_m,n275_ch2_9_m,n273_ch2_8_m,n271_ch2_7_m}), .S({n278_ch2_11_p,n276_ch2_10_p,n274_ch2_9_p,n272_ch2_8_p}));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_12x12" *) CARRY4 cy_2_4_19_8 (
    .CO({n326_co2_15,n324_co2_14,n322_co2_13,n320_co2_12}), .O({n325_sum2_15,n323_sum2_14,n321_sum2_13,n319_sum2_12}),
    .CI(n318_co2_11), .CYINIT(1'b0), .DI({n285_ch2_14_m,n283_ch2_13_m,n281_ch2_12_m,n279_ch2_11_m}), .S({n286_ch2_15_p,n284_ch2_14_p,n282_ch2_13_p,n280_ch2_12_p}));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_12x12" *) CARRY4 cy_2_4_19_12 (
    .CO({n334_co2_19,n332_co2_18,n330_co2_17,n328_co2_16}), .O({n333_sum2_19,n331_sum2_18,n329_sum2_17,n327_sum2_16}),
    .CI(n326_co2_15), .CYINIT(1'b0), .DI({n293_ch2_18_m,n291_ch2_17_m,n289_ch2_16_m,n287_ch2_15_m}), .S({n294_ch2_19_p,n292_ch2_18_p,n290_ch2_17_p,n288_ch2_16_p}));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_12x12" *) CARRY4 cy_2_4_19_16 (
    .CO({n342_co2_23,n340_co2_22,n338_co2_21,n336_co2_20}), .O({n341_sum2_23,n339_sum2_22,n337_sum2_21,n335_sum2_20}),
    .CI(n334_co2_19), .CYINIT(1'b0), .DI({n301_ch2_22_m,n299_ch2_21_m,n297_ch2_20_m,n295_ch2_19_m}), .S({n302_ch2_23_p,n300_ch2_22_p,n298_ch2_21_p,n296_ch2_20_p}));
  assign r[0] = n9_R2x2_0;
  assign r[1] = n10_R2x2_1;
  assign r[2] = n165_sum1_2;
  assign r[3] = n167_sum1_3;
  assign r[4] = n303_sum2_4;
  assign r[5] = n305_sum2_5;
  assign r[6] = n307_sum2_6;
  assign r[7] = n309_sum2_7;
  assign r[8] = n311_sum2_8;
  assign r[9] = n313_sum2_9;
  assign r[10] = n315_sum2_10;
  assign r[11] = n317_sum2_11;
  assign r[12] = n319_sum2_12;
  assign r[13] = n321_sum2_13;
  assign r[14] = n323_sum2_14;
  assign r[15] = n325_sum2_15;
  assign r[16] = n327_sum2_16;
  assign r[17] = n329_sum2_17;
  assign r[18] = n331_sum2_18;
  assign r[19] = n333_sum2_19;
  assign r[20] = n335_sum2_20;
  assign r[21] = n337_sum2_21;
  assign r[22] = n339_sum2_22;
  assign r[23] = n341_sum2_23;
endmodule
