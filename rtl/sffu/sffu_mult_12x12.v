// SliceForge: ILP-based slice-granular multiplier
// 12 x 12, 134 LUT sites, 8 CARRY8
module sffu_mult_12x12 (
  input  wire [11:0] a,
  input  wire [11:0] b,
  output wire [23:0] r);
  wire n1_R1x1_0;
  wire n2_R1x2_0;
  wire n3_R1x2_1;
  wire n4_R2x1_0;
  wire n5_R2x1_1;
  wire n6_R2x1_0;
  wire n7_R2x1_1;
  wire n8_R2x2_0;
  wire n9_R2x2_1;
  wire n10_R2x2_2;
  wire n11_R2x2_3;
  wire n12_R3x2_0;
  wire n13_R3x2_1;
  wire n14_R3x2_2;
  wire n15_R3x2_3;
  wire n16_R3x2_4;
  wire n17_R3x2_0;
  wire n18_R3x2_1;
  wire n19_R3x2_2;
  wire n20_R3x2_3;
  wire n21_R3x2_4;
  wire n22_R3x3_0;
  wire n23_R3x3_1;
  wire n24_R3x3_2;
  wire n25_R3x3_3;
  wire n26_R3x3_4;
  wire n27_R3x3_5;
  wire n28_R3x3_0;
  wire n29_R3x3_1;
  wire n30_R3x3_2;
  wire n31_R3x3_3;
  wire n32_R3x3_4;
  wire n33_R3x3_5;
  wire n34_R3x3_0;
  wire n35_R3x3_1;
  wire n36_R3x3_2;
  wire n37_R3x3_3;
  wire n38_R3x3_4;
  wire n39_R3x3_5;
  wire n40_R3x3_0;
  wire n41_R3x3_1;
  wire n42_R3x3_2;
  wire n43_R3x3_3;
  wire n44_R3x3_4;
  wire n45_R3x3_5;
  wire n46_R3x3_0;
  wire n47_R3x3_1;
  wire n48_R3x3_2;
  wire n49_R3x3_3;
  wire n50_R3x3_4;
  wire n51_R3x3_5;
  wire n52_R3x3_0;
  wire n53_R3x3_1;
  wire n54_R3x3_2;
  wire n55_R3x3_3;
  wire n56_R3x3_4;
  wire n57_R3x3_5;
  wire n58_R3x3_0;
  wire n59_R3x3_1;
  wire n60_R3x3_2;
  wire n61_R3x3_3;
  wire n62_R3x3_4;
  wire n63_R3x3_5;
  wire n64_C0o5g_0;
  wire n65_C0o5g_1;
  wire n66_C0o5g_2;
  wire n67_C1o2g_0;
  wire n68_C1o2g_1;
  wire n69_C1o2g_0;
  wire n70_C1o2g_1;
  wire n71_C1o2g_0;
  wire n72_C1o2g_1;
  wire n73_C1o2g_0;
  wire n74_C1o2g_1;
  wire n75_C1o2g_0;
  wire n76_C1o2g_1;
  wire n77_C1o2g_0;
  wire n78_C1o2g_1;
  wire n79_C1o2g_0;
  wire n80_C1o2g_1;
  wire n81_C1o3g_0;
  wire n82_C1o3g_1;
  wire n83_C1o3g_2;
  wire n84_C2o1g_0;
  wire n85_C2o1g_1;
  wire n86_C2o1g_0;
  wire n87_C2o1g_1;
  wire n88_C2o1g_0;
  wire n89_C2o1g_1;
  wire n90_C2o1g_0;
  wire n91_C2o1g_1;
  wire n92_C2o1g_0;
  wire n93_C2o1g_1;
  wire n94_C2o1g_0;
  wire n95_C2o1g_1;
  wire n96_C2o1g_0;
  wire n97_C2o1g_1;
  wire n98_C2o1g_0;
  wire n99_C2o1g_1;
  wire n100_C2o1g_0;
  wire n101_C2o1g_1;
  wire n102_C2o1g_0;
  wire n103_C2o1g_1;
  wire n104_C2o1g_0;
  wire n105_C2o1g_1;
  wire n106_C2o1g_0;
  wire n107_C2o1g_1;
  wire n108_C2o1g_0;
  wire n109_C2o1g_1;
  wire n110_C2o1g_0;
  wire n111_C2o1g_1;
  wire n112_C2o1g_0;
  wire n113_C2o1g_1;
  wire n114_C2o1g_0;
  wire n115_C2o1g_1;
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
  wire n132_ch1_7_p;
  wire n133_ch1_7_m;
  wire n134_ch1_8_p;
  wire n135_ch1_8_m;
  wire n136_ch1_9_p;
  wire n137_ch1_9_m;
  wire n138_ch1_10_p;
  wire n139_ch1_10_m;
  wire n140_ch1_11_p;
  wire n141_ch1_11_m;
  wire n142_ch1_12_p;
  wire n143_ch1_12_m;
  wire n144_ch1_13_p;
  wire n145_ch1_13_m;
  wire n146_ch1_14_p;
  wire n147_ch1_14_m;
  wire n148_ch1_15_p;
  wire n149_ch1_15_m;
  wire n150_ch1_16_p;
  wire n151_ch1_16_m;
  wire n152_ch1_17_p;
  wire n153_ch1_17_m;
  wire n154_ch1_18_p;
  wire n155_ch1_18_m;
  wire n156_ch1_19_p;
  wire n157_ch1_19_m;
  wire n184_ch1_5_p;
  wire n185_ch1_5_m;
  wire n186_ch1_6_p;
  wire n187_ch1_6_m;
  wire n188_ch1_7_p;
  wire n189_ch1_7_m;
  wire n190_ch1_8_p;
  wire n191_ch1_8_m;
  wire n192_ch1_9_p;
  wire n193_ch1_9_m;
  wire n194_ch1_10_p;
  wire n195_ch1_10_m;
  wire n196_ch1_11_p;
  wire n197_ch1_11_m;
  wire n198_ch1_12_p;
  wire n199_ch1_12_m;
  wire n200_ch1_13_p;
  wire n201_ch1_13_m;
  wire n202_ch1_14_p;
  wire n203_ch1_14_m;
  wire n204_ch1_15_p;
  wire n205_ch1_15_m;
  wire n206_ch1_16_p;
  wire n207_ch1_16_m;
  wire n208_ch1_17_p;
  wire n209_ch1_17_m;
  wire n210_ch1_18_p;
  wire n211_ch1_18_m;
  wire n212_ch1_19_p;
  wire n213_ch1_19_m;
  wire n214_ch1_20_p;
  wire n215_ch1_20_m;
  wire n216_ch1_21_p;
  wire n217_ch1_21_m;
  wire n252_C0o3g_0;
  wire n253_C0o3g_1;
  wire n254_C1o2g_0;
  wire n255_C1o2g_1;
  wire n256_ch2_4_p;
  wire n257_ch2_4_m;
  wire n258_ch2_5_p;
  wire n259_ch2_5_m;
  wire n260_ch2_6_p;
  wire n261_ch2_6_m;
  wire n262_ch2_7_p;
  wire n263_ch2_7_m;
  wire n264_ch2_8_p;
  wire n265_ch2_8_m;
  wire n266_ch2_9_p;
  wire n267_ch2_9_m;
  wire n268_ch2_10_p;
  wire n269_ch2_10_m;
  wire n270_ch2_11_p;
  wire n271_ch2_11_m;
  wire n272_ch2_12_p;
  wire n273_ch2_12_m;
  wire n274_ch2_13_p;
  wire n275_ch2_13_m;
  wire n276_ch2_14_p;
  wire n277_ch2_14_m;
  wire n278_ch2_15_p;
  wire n279_ch2_15_m;
  wire n280_ch2_16_p;
  wire n281_ch2_16_m;
  wire n282_ch2_17_p;
  wire n283_ch2_17_m;
  wire n284_ch2_18_p;
  wire n285_ch2_18_m;
  wire n286_ch2_19_p;
  wire n287_ch2_19_m;
  wire n288_ch2_20_p;
  wire n289_ch2_20_m;
  wire n290_ch2_21_p;
  wire n291_ch2_21_m;
  wire n292_ch2_22_p;
  wire n293_ch2_22_m;
  wire n294_ch2_23_p;
  wire n295_ch2_23_m;
  wire n158_sum1_7;
  wire n159_co1_7;
  wire n160_sum1_8;
  wire n161_co1_8;
  wire n162_sum1_9;
  wire n163_co1_9;
  wire n164_sum1_10;
  wire n165_co1_10;
  wire n166_sum1_11;
  wire n167_co1_11;
  wire n168_sum1_12;
  wire n169_co1_12;
  wire n170_sum1_13;
  wire n171_co1_13;
  wire n172_sum1_14;
  wire n173_co1_14;
  wire n174_sum1_15;
  wire n175_co1_15;
  wire n176_sum1_16;
  wire n177_co1_16;
  wire n178_sum1_17;
  wire n179_co1_17;
  wire n180_sum1_18;
  wire n181_co1_18;
  wire n182_sum1_19;
  wire n183_co1_19;
  wire n218_sum1_5;
  wire n219_co1_5;
  wire n220_sum1_6;
  wire n221_co1_6;
  wire n222_sum1_7;
  wire n223_co1_7;
  wire n224_sum1_8;
  wire n225_co1_8;
  wire n226_sum1_9;
  wire n227_co1_9;
  wire n228_sum1_10;
  wire n229_co1_10;
  wire n230_sum1_11;
  wire n231_co1_11;
  wire n232_sum1_12;
  wire n233_co1_12;
  wire n234_sum1_13;
  wire n235_co1_13;
  wire n236_sum1_14;
  wire n237_co1_14;
  wire n238_sum1_15;
  wire n239_co1_15;
  wire n240_sum1_16;
  wire n241_co1_16;
  wire n242_sum1_17;
  wire n243_co1_17;
  wire n244_sum1_18;
  wire n245_co1_18;
  wire n246_sum1_19;
  wire n247_co1_19;
  wire n248_sum1_20;
  wire n249_co1_20;
  wire n250_sum1_21;
  wire n251_co1_21;
  wire n296_sum2_4;
  wire n297_co2_4;
  wire n298_sum2_5;
  wire n299_co2_5;
  wire n300_sum2_6;
  wire n301_co2_6;
  wire n302_sum2_7;
  wire n303_co2_7;
  wire n304_sum2_8;
  wire n305_co2_8;
  wire n306_sum2_9;
  wire n307_co2_9;
  wire n308_sum2_10;
  wire n309_co2_10;
  wire n310_sum2_11;
  wire n311_co2_11;
  wire n312_sum2_12;
  wire n313_co2_12;
  wire n314_sum2_13;
  wire n315_co2_13;
  wire n316_sum2_14;
  wire n317_co2_14;
  wire n318_sum2_15;
  wire n319_co2_15;
  wire n320_sum2_16;
  wire n321_co2_16;
  wire n322_sum2_17;
  wire n323_co2_17;
  wire n324_sum2_18;
  wire n325_co2_18;
  wire n326_sum2_19;
  wire n327_co2_19;
  wire n328_sum2_20;
  wire n329_co2_20;
  wire n330_sum2_21;
  wire n331_co2_21;
  wire n332_sum2_22;
  wire n333_co2_22;
  wire n334_sum2_23;
  wire n335_co2_23;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[6]), .I1(b[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n2_R1x2_0), .O5(n3_R1x2_1),
    .I0(a[11]), .I1(b[10]), .I2(b[11]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n4_R2x1_0), .O5(n5_R2x1_1),
    .I0(a[3]), .I1(a[4]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u3 (.O6(n6_R2x1_0), .O5(n7_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[1]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n8_R2x2_0), .O5(n9_R2x2_1),
    .I0(a[10]), .I1(a[11]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u5 (.O6(n10_R2x2_2), .O5(n11_R2x2_3),
    .I0(a[10]), .I1(a[11]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n12_R3x2_0), .O5(n13_R3x2_1),
    .I0(a[3]), .I1(a[4]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u7 (.O6(n14_R3x2_2), .O5(n15_R3x2_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u8 (.O(n16_R3x2_4),
    .I0(a[4]), .I1(a[5]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n17_R3x2_0), .O5(n18_R3x2_1),
    .I0(a[3]), .I1(a[4]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u10 (.O6(n19_R3x2_2), .O5(n20_R3x2_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[10]), .I4(b[11]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u11 (.O(n21_R3x2_4),
    .I0(a[4]), .I1(a[5]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u12 (.O6(n22_R3x3_0), .O5(n23_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u13 (.O(n24_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u14 (.O(n25_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u15 (.O(n26_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u16 (.O(n27_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u17 (.O6(n28_R3x3_0), .O5(n29_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u18 (.O(n30_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u19 (.O(n31_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u20 (.O(n32_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u21 (.O(n33_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u22 (.O6(n34_R3x3_0), .O5(n35_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u23 (.O(n36_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u24 (.O(n37_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u25 (.O(n38_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u26 (.O(n39_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u27 (.O6(n40_R3x3_0), .O5(n41_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u28 (.O(n42_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u29 (.O(n43_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u30 (.O(n44_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u31 (.O(n45_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u32 (.O6(n46_R3x3_0), .O5(n47_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u33 (.O(n48_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u34 (.O(n49_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u35 (.O(n50_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u36 (.O(n51_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u37 (.O6(n52_R3x3_0), .O5(n53_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u38 (.O(n54_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u39 (.O(n55_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u40 (.O(n56_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u41 (.O(n57_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u42 (.O6(n58_R3x3_0), .O5(n59_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u43 (.O(n60_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u44 (.O(n61_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u45 (.O(n62_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u46 (.O(n63_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h96696996177E7EE8)) u47 (.O6(n64_C0o5g_0), .O5(n65_C0o5g_1),
    .I0(n6_R2x1_0), .I1(n31_R3x3_3), .I2(n38_R3x3_4), .I3(n40_R3x3_0), .I4(n48_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'hE8808000E8808000)) u48 (.O(n66_C0o5g_2),
    .I0(n6_R2x1_0), .I1(n31_R3x3_3), .I2(n38_R3x3_4), .I3(n40_R3x3_0), .I4(n48_R3x3_2), .I5(1'b0));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u49 (.O6(n67_C1o2g_0), .O5(n68_C1o2g_1),
    .I0(a[1]), .I1(b[11]), .I2(n7_R2x1_1), .I3(n32_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u50 (.O6(n69_C1o2g_0), .O5(n70_C1o2g_1),
    .I0(a[3]), .I1(b[9]), .I2(n39_R3x3_5), .I3(n41_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u51 (.O6(n71_C1o2g_0), .O5(n72_C1o2g_1),
    .I0(a[4]), .I1(b[8]), .I2(n49_R3x3_3), .I3(n59_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u52 (.O6(n73_C1o2g_0), .O5(n74_C1o2g_1),
    .I0(a[2]), .I1(b[11]), .I2(n17_R3x2_0), .I3(n33_R3x3_5), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u53 (.O6(n75_C1o2g_0), .O5(n76_C1o2g_1),
    .I0(a[5]), .I1(b[9]), .I2(n18_R3x2_1), .I3(n43_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u54 (.O6(n77_C1o2g_0), .O5(n78_C1o2g_1),
    .I0(a[7]), .I1(b[11]), .I2(n9_R2x2_1), .I3(n53_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u55 (.O6(n79_C1o2g_0), .O5(n80_C1o2g_1),
    .I0(a[11]), .I1(b[9]), .I2(n11_R2x2_3), .I3(n55_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h788787787FF8F880)) u56 (.O6(n81_C1o3g_0), .O5(n82_C1o3g_1),
    .I0(a[4]), .I1(b[9]), .I2(n42_R3x3_2), .I3(n50_R3x3_4), .I4(n60_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6 #(.INIT(64'h8000000080000000)) u57 (.O(n83_C1o3g_2),
    .I0(a[4]), .I1(b[9]), .I2(n42_R3x3_2), .I3(n50_R3x3_4), .I4(n60_R3x3_2), .I5(1'b0));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u58 (.O6(n84_C2o1g_0), .O5(n85_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n25_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u59 (.O6(n86_C2o1g_0), .O5(n87_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n12_R3x2_0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u60 (.O6(n88_C2o1g_0), .O5(n89_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n13_R3x2_1), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u61 (.O6(n90_C2o1g_0), .O5(n91_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[5]), .I3(b[0]), .I4(n27_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u62 (.O6(n92_C2o1g_0), .O5(n93_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n4_R2x1_0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u63 (.O6(n94_C2o1g_0), .O5(n95_C2o1g_1),
    .I0(a[2]), .I1(b[4]), .I2(a[6]), .I3(b[0]), .I4(n14_R3x2_2), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u64 (.O6(n96_C2o1g_0), .O5(n97_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n1_R1x1_0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u65 (.O6(n98_C2o1g_0), .O5(n99_C2o1g_1),
    .I0(a[3]), .I1(b[4]), .I2(a[7]), .I3(b[0]), .I4(n5_R2x1_1), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u66 (.O6(n100_C2o1g_0), .O5(n101_C2o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(a[4]), .I3(b[4]), .I4(n16_R3x2_4), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u67 (.O6(n102_C2o1g_0), .O5(n103_C2o1g_1),
    .I0(a[5]), .I1(b[3]), .I2(a[6]), .I3(b[2]), .I4(n28_R3x3_0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u68 (.O6(n104_C2o1g_0), .O5(n105_C2o1g_1),
    .I0(a[7]), .I1(b[1]), .I2(a[8]), .I3(b[0]), .I4(n35_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u69 (.O6(n106_C2o1g_0), .O5(n107_C2o1g_1),
    .I0(a[5]), .I1(b[4]), .I2(a[7]), .I3(b[2]), .I4(n29_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u70 (.O6(n108_C2o1g_0), .O5(n109_C2o1g_1),
    .I0(a[8]), .I1(b[1]), .I2(a[9]), .I3(b[0]), .I4(n36_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u71 (.O6(n110_C2o1g_0), .O5(n111_C2o1g_1),
    .I0(a[5]), .I1(b[5]), .I2(a[8]), .I3(b[2]), .I4(n30_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u72 (.O6(n112_C2o1g_0), .O5(n113_C2o1g_1),
    .I0(a[9]), .I1(b[1]), .I2(a[10]), .I3(b[0]), .I4(n37_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u73 (.O6(n114_C2o1g_0), .O5(n115_C2o1g_1),
    .I0(a[0]), .I1(b[11]), .I2(a[3]), .I3(b[8]), .I4(n58_R3x3_0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u74 (.O6(n116_C2o1g_0), .O5(n117_C2o1g_1),
    .I0(a[8]), .I1(b[6]), .I2(a[9]), .I3(b[5]), .I4(n51_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u75 (.O6(n118_C2o1g_0), .O5(n119_C2o1g_1),
    .I0(a[6]), .I1(b[9]), .I2(a[8]), .I3(b[7]), .I4(n19_R3x2_2), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u76 (.O6(n120_C2o1g_0), .O5(n121_C2o1g_1),
    .I0(a[9]), .I1(b[6]), .I2(a[10]), .I3(b[5]), .I4(n44_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u77 (.O6(n122_C2o1g_0), .O5(n123_C2o1g_1),
    .I0(a[6]), .I1(b[10]), .I2(a[7]), .I3(b[9]), .I4(n20_R3x2_3), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u78 (.O6(n124_C2o1g_0), .O5(n125_C2o1g_1),
    .I0(a[8]), .I1(b[8]), .I2(a[9]), .I3(b[7]), .I4(n45_R3x3_5), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u79 (.O6(n126_C2o1g_0), .O5(n127_C2o1g_1),
    .I0(a[10]), .I1(b[6]), .I2(a[11]), .I3(b[5]), .I4(n63_R3x3_5), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u80 (.O6(n128_C2o1g_0), .O5(n129_C2o1g_1),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n8_R2x2_0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u81 (.O6(n130_C2o1g_0), .O5(n131_C2o1g_1),
    .I0(a[9]), .I1(b[8]), .I2(a[11]), .I3(b[6]), .I4(n21_R3x2_4), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969600000000)) u82 (.O6(n132_ch1_7_p), .O5(n133_ch1_7_m),
    .I0(n15_R3x2_3), .I1(n34_R3x3_0), .I2(n93_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u83 (.O6(n134_ch1_8_p), .O5(n135_ch1_8_m),
    .I0(n15_R3x2_3), .I1(n34_R3x3_0), .I2(n93_C2o1g_1), .I3(n97_C2o1g_1), .I4(n99_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u84 (.O6(n136_ch1_9_p), .O5(n137_ch1_9_m),
    .I0(n97_C2o1g_1), .I1(n99_C2o1g_1), .I2(n46_R3x3_0), .I3(n101_C2o1g_1), .I4(n103_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u85 (.O6(n138_ch1_10_p), .O5(n139_ch1_10_m),
    .I0(n46_R3x3_0), .I1(n101_C2o1g_1), .I2(n103_C2o1g_1), .I3(n47_R3x3_1), .I4(n107_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788888888888)) u86 (.O6(n140_ch1_11_p), .O5(n141_ch1_11_m),
    .I0(n47_R3x3_1), .I1(n107_C2o1g_1), .I2(a[11]), .I3(b[0]), .I4(n64_C0o5g_0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u87 (.O6(n142_ch1_12_p), .O5(n143_ch1_12_m),
    .I0(a[11]), .I1(b[0]), .I2(n64_C0o5g_0), .I3(n65_C0o5g_1), .I4(n67_C1o2g_0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u88 (.O6(n144_ch1_13_p), .O5(n145_ch1_13_m),
    .I0(n65_C0o5g_1), .I1(n67_C1o2g_0), .I2(n66_C0o5g_2), .I3(n68_C1o2g_1), .I4(n70_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u89 (.O6(n146_ch1_14_p), .O5(n147_ch1_14_m),
    .I0(n66_C0o5g_2), .I1(n68_C1o2g_1), .I2(n70_C1o2g_1), .I3(n61_R3x3_3), .I4(n74_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u90 (.O6(n148_ch1_15_p), .O5(n149_ch1_15_m),
    .I0(n61_R3x3_3), .I1(n74_C1o2g_1), .I2(n62_R3x3_4), .I3(n76_C1o2g_1), .I4(n83_C1o3g_2), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u91 (.O6(n150_ch1_16_p), .O5(n151_ch1_16_m),
    .I0(n62_R3x3_4), .I1(n76_C1o2g_1), .I2(n83_C1o3g_2), .I3(n119_C2o1g_1), .I4(n121_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u92 (.O6(n152_ch1_17_p), .O5(n153_ch1_17_m),
    .I0(n119_C2o1g_1), .I1(n121_C2o1g_1), .I2(n52_R3x3_0), .I3(n123_C2o1g_1), .I4(n125_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u93 (.O6(n154_ch1_18_p), .O5(n155_ch1_18_m),
    .I0(n52_R3x3_0), .I1(n123_C2o1g_1), .I2(n125_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h0000000000000000)) u94 (.O6(n156_ch1_19_p), .O5(n157_ch1_19_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969600000000)) u95 (.O6(n184_ch1_5_p), .O5(n185_ch1_5_m),
    .I0(n87_C2o1g_1), .I1(n88_C2o1g_0), .I2(n90_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u96 (.O6(n186_ch1_6_p), .O5(n187_ch1_6_m),
    .I0(n87_C2o1g_1), .I1(n88_C2o1g_0), .I2(n90_C2o1g_0), .I3(n89_C2o1g_1), .I4(n91_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u97 (.O6(n188_ch1_7_p), .O5(n189_ch1_7_m),
    .I0(n89_C2o1g_1), .I1(n91_C2o1g_1), .I2(n95_C2o1g_1), .I3(n96_C2o1g_0), .I4(n98_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u98 (.O6(n190_ch1_8_p), .O5(n191_ch1_8_m),
    .I0(n95_C2o1g_1), .I1(n96_C2o1g_0), .I2(n98_C2o1g_0), .I3(n100_C2o1g_0), .I4(n102_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u99 (.O6(n192_ch1_9_p), .O5(n193_ch1_9_m),
    .I0(n100_C2o1g_0), .I1(n102_C2o1g_0), .I2(n105_C2o1g_1), .I3(n106_C2o1g_0), .I4(n108_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u100 (.O6(n194_ch1_10_p), .O5(n195_ch1_10_m),
    .I0(n105_C2o1g_1), .I1(n106_C2o1g_0), .I2(n108_C2o1g_0), .I3(n109_C2o1g_1), .I4(n110_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u101 (.O6(n196_ch1_11_p), .O5(n197_ch1_11_m),
    .I0(n109_C2o1g_1), .I1(n110_C2o1g_0), .I2(n111_C2o1g_1), .I3(n113_C2o1g_1), .I4(n114_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u102 (.O6(n198_ch1_12_p), .O5(n199_ch1_12_m),
    .I0(n111_C2o1g_1), .I1(n113_C2o1g_1), .I2(n114_C2o1g_0), .I3(n69_C1o2g_0), .I4(n71_C1o2g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u103 (.O6(n200_ch1_13_p), .O5(n201_ch1_13_m),
    .I0(n69_C1o2g_0), .I1(n71_C1o2g_0), .I2(n72_C1o2g_1), .I3(n73_C1o2g_0), .I4(n81_C1o3g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u104 (.O6(n202_ch1_14_p), .O5(n203_ch1_14_m),
    .I0(n72_C1o2g_1), .I1(n73_C1o2g_0), .I2(n81_C1o3g_0), .I3(n75_C1o2g_0), .I4(n82_C1o3g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u105 (.O6(n204_ch1_15_p), .O5(n205_ch1_15_m),
    .I0(n75_C1o2g_0), .I1(n82_C1o3g_1), .I2(n117_C2o1g_1), .I3(n118_C2o1g_0), .I4(n120_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u106 (.O6(n206_ch1_16_p), .O5(n207_ch1_16_m),
    .I0(n117_C2o1g_1), .I1(n118_C2o1g_0), .I2(n120_C2o1g_0), .I3(n122_C2o1g_0), .I4(n124_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u107 (.O6(n208_ch1_17_p), .O5(n209_ch1_17_m),
    .I0(n122_C2o1g_0), .I1(n124_C2o1g_0), .I2(n127_C2o1g_1), .I3(n128_C2o1g_0), .I4(n130_C2o1g_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u108 (.O6(n210_ch1_18_p), .O5(n211_ch1_18_m),
    .I0(n127_C2o1g_1), .I1(n128_C2o1g_0), .I2(n130_C2o1g_0), .I3(n77_C1o2g_0), .I4(n129_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u109 (.O6(n212_ch1_19_p), .O5(n213_ch1_19_m),
    .I0(n77_C1o2g_0), .I1(n129_C2o1g_1), .I2(n10_R2x2_2), .I3(n54_R3x3_2), .I4(n78_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u110 (.O6(n214_ch1_20_p), .O5(n215_ch1_20_m),
    .I0(n10_R2x2_2), .I1(n54_R3x3_2), .I2(n78_C1o2g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h0000000000000000)) u111 (.O6(n216_ch1_21_p), .O5(n217_ch1_21_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u112 (.O6(n252_C0o3g_0), .O5(n253_C0o3g_1),
    .I0(n2_R1x2_0), .I1(n56_R3x3_4), .I2(n80_C1o2g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u113 (.O6(n254_C1o2g_0), .O5(n255_C1o2g_1),
    .I0(a[4]), .I1(b[0]), .I2(n26_R3x3_4), .I3(n85_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h6666666600000000)) u114 (.O6(n256_ch2_4_p), .O5(n257_ch2_4_m),
    .I0(n86_C2o1g_0), .I1(n254_C1o2g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877888888888)) u115 (.O6(n258_ch2_5_p), .O5(n259_ch2_5_m),
    .I0(n86_C2o1g_0), .I1(n254_C1o2g_0), .I2(n218_sum1_5), .I3(n255_C1o2g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u116 (.O6(n260_ch2_6_p), .O5(n261_ch2_6_m),
    .I0(n218_sum1_5), .I1(n255_C1o2g_1), .I2(n92_C2o1g_0), .I3(n94_C2o1g_0), .I4(n220_sum1_6), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u117 (.O6(n262_ch2_7_p), .O5(n263_ch2_7_m),
    .I0(n92_C2o1g_0), .I1(n94_C2o1g_0), .I2(n220_sum1_6), .I3(n158_sum1_7), .I4(n222_sum1_7), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u118 (.O6(n264_ch2_8_p), .O5(n265_ch2_8_m),
    .I0(n158_sum1_7), .I1(n222_sum1_7), .I2(n104_C2o1g_0), .I3(n160_sum1_8), .I4(n224_sum1_8), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u119 (.O6(n266_ch2_9_p), .O5(n267_ch2_9_m),
    .I0(n104_C2o1g_0), .I1(n160_sum1_8), .I2(n224_sum1_8), .I3(n162_sum1_9), .I4(n226_sum1_9), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u120 (.O6(n268_ch2_10_p), .O5(n269_ch2_10_m),
    .I0(n162_sum1_9), .I1(n226_sum1_9), .I2(n112_C2o1g_0), .I3(n164_sum1_10), .I4(n228_sum1_10), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u121 (.O6(n270_ch2_11_p), .O5(n271_ch2_11_m),
    .I0(n112_C2o1g_0), .I1(n164_sum1_10), .I2(n228_sum1_10), .I3(n166_sum1_11), .I4(n230_sum1_11), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u122 (.O6(n272_ch2_12_p), .O5(n273_ch2_12_m),
    .I0(n166_sum1_11), .I1(n230_sum1_11), .I2(n115_C2o1g_1), .I3(n168_sum1_12), .I4(n232_sum1_12), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u123 (.O6(n274_ch2_13_p), .O5(n275_ch2_13_m),
    .I0(n115_C2o1g_1), .I1(n168_sum1_12), .I2(n232_sum1_12), .I3(n170_sum1_13), .I4(n234_sum1_13), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u124 (.O6(n276_ch2_14_p), .O5(n277_ch2_14_m),
    .I0(n170_sum1_13), .I1(n234_sum1_13), .I2(n116_C2o1g_0), .I3(n172_sum1_14), .I4(n236_sum1_14), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u125 (.O6(n278_ch2_15_p), .O5(n279_ch2_15_m),
    .I0(n116_C2o1g_0), .I1(n172_sum1_14), .I2(n236_sum1_14), .I3(n174_sum1_15), .I4(n238_sum1_15), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u126 (.O6(n280_ch2_16_p), .O5(n281_ch2_16_m),
    .I0(n174_sum1_15), .I1(n238_sum1_15), .I2(n126_C2o1g_0), .I3(n176_sum1_16), .I4(n240_sum1_16), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u127 (.O6(n282_ch2_17_p), .O5(n283_ch2_17_m),
    .I0(n126_C2o1g_0), .I1(n176_sum1_16), .I2(n240_sum1_16), .I3(n178_sum1_17), .I4(n242_sum1_17), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u128 (.O6(n284_ch2_18_p), .O5(n285_ch2_18_m),
    .I0(n178_sum1_17), .I1(n242_sum1_17), .I2(n131_C2o1g_1), .I3(n180_sum1_18), .I4(n244_sum1_18), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u129 (.O6(n286_ch2_19_p), .O5(n287_ch2_19_m),
    .I0(n131_C2o1g_1), .I1(n180_sum1_18), .I2(n244_sum1_18), .I3(n182_sum1_19), .I4(n246_sum1_19), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877888888888)) u130 (.O6(n288_ch2_20_p), .O5(n289_ch2_20_m),
    .I0(n182_sum1_19), .I1(n246_sum1_19), .I2(n79_C1o2g_0), .I3(n248_sum1_20), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877888888888)) u131 (.O6(n290_ch2_21_p), .O5(n291_ch2_21_m),
    .I0(n79_C1o2g_0), .I1(n248_sum1_20), .I2(n250_sum1_21), .I3(n252_C0o3g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u132 (.O6(n292_ch2_22_p), .O5(n293_ch2_22_m),
    .I0(n250_sum1_21), .I1(n252_C0o3g_0), .I2(n3_R1x2_1), .I3(n57_R3x3_5), .I4(n253_C0o3g_1), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u133 (.O6(n294_ch2_23_p), .O5(n295_ch2_23_m),
    .I0(n3_R1x2_1), .I1(n57_R3x3_5), .I2(n253_C0o3g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_7_11_0 (
    .CO({n173_co1_14,n171_co1_13,n169_co1_12,n167_co1_11,n165_co1_10,n163_co1_9,n161_co1_8,n159_co1_7}), .O({n172_sum1_14,n170_sum1_13,n168_sum1_12,n166_sum1_11,n164_sum1_10,n162_sum1_9,n160_sum1_8,n158_sum1_7}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n147_ch1_14_m,n145_ch1_13_m,n143_ch1_12_m,n141_ch1_11_m,n139_ch1_10_m,n137_ch1_9_m,n135_ch1_8_m,n133_ch1_7_m}), .S({n146_ch1_14_p,n144_ch1_13_p,n142_ch1_12_p,n140_ch1_11_p,n138_ch1_10_p,n136_ch1_9_p,n134_ch1_8_p,n132_ch1_7_p}));
  wire cy_1_7_11_8_pad_o5, cy_1_7_11_8_pad_c5;
  wire cy_1_7_11_8_pad_o6, cy_1_7_11_8_pad_c6;
  wire cy_1_7_11_8_pad_o7, cy_1_7_11_8_pad_c7;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_7_11_8 (
    .CO({cy_1_7_11_8_pad_c7,cy_1_7_11_8_pad_c6,cy_1_7_11_8_pad_c5,n183_co1_19,n181_co1_18,n179_co1_17,n177_co1_16,n175_co1_15}), .O({cy_1_7_11_8_pad_o7,cy_1_7_11_8_pad_o6,cy_1_7_11_8_pad_o5,n182_sum1_19,n180_sum1_18,n178_sum1_17,n176_sum1_16,n174_sum1_15}),
    .CI(n173_co1_14), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,n157_ch1_19_m,n155_ch1_18_m,n153_ch1_17_m,n151_ch1_16_m,n149_ch1_15_m}), .S({n4_R2x1_0,n2_R1x2_0,n1_R1x1_0,n156_ch1_19_p,n154_ch1_18_p,n152_ch1_17_p,n150_ch1_16_p,n148_ch1_15_p}));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_5_15_0 (
    .CO({n233_co1_12,n231_co1_11,n229_co1_10,n227_co1_9,n225_co1_8,n223_co1_7,n221_co1_6,n219_co1_5}), .O({n232_sum1_12,n230_sum1_11,n228_sum1_10,n226_sum1_9,n224_sum1_8,n222_sum1_7,n220_sum1_6,n218_sum1_5}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n199_ch1_12_m,n197_ch1_11_m,n195_ch1_10_m,n193_ch1_9_m,n191_ch1_8_m,n189_ch1_7_m,n187_ch1_6_m,n185_ch1_5_m}), .S({n198_ch1_12_p,n196_ch1_11_p,n194_ch1_10_p,n192_ch1_9_p,n190_ch1_8_p,n188_ch1_7_p,n186_ch1_6_p,n184_ch1_5_p}));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_5_15_8 (
    .CO({n249_co1_20,n247_co1_19,n245_co1_18,n243_co1_17,n241_co1_16,n239_co1_15,n237_co1_14,n235_co1_13}), .O({n248_sum1_20,n246_sum1_19,n244_sum1_18,n242_sum1_17,n240_sum1_16,n238_sum1_15,n236_sum1_14,n234_sum1_13}),
    .CI(n233_co1_12), .CI_TOP(1'b0), .DI({n215_ch1_20_m,n213_ch1_19_m,n211_ch1_18_m,n209_ch1_17_m,n207_ch1_16_m,n205_ch1_15_m,n203_ch1_14_m,n201_ch1_13_m}), .S({n214_ch1_20_p,n212_ch1_19_p,n210_ch1_18_p,n208_ch1_17_p,n206_ch1_16_p,n204_ch1_15_p,n202_ch1_14_p,n200_ch1_13_p}));
  wire cy_1_5_15_16_pad_o1, cy_1_5_15_16_pad_c1;
  wire cy_1_5_15_16_pad_o2, cy_1_5_15_16_pad_c2;
  wire cy_1_5_15_16_pad_o3, cy_1_5_15_16_pad_c3;
  wire cy_1_5_15_16_pad_o4, cy_1_5_15_16_pad_c4;
  wire cy_1_5_15_16_pad_o5, cy_1_5_15_16_pad_c5;
  wire cy_1_5_15_16_pad_o6, cy_1_5_15_16_pad_c6;
  wire cy_1_5_15_16_pad_o7, cy_1_5_15_16_pad_c7;
  (* RLOC = "X0Y4", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_5_15_16 (
    .CO({cy_1_5_15_16_pad_c7,cy_1_5_15_16_pad_c6,cy_1_5_15_16_pad_c5,cy_1_5_15_16_pad_c4,cy_1_5_15_16_pad_c3,cy_1_5_15_16_pad_c2,cy_1_5_15_16_pad_c1,n251_co1_21}), .O({cy_1_5_15_16_pad_o7,cy_1_5_15_16_pad_o6,cy_1_5_15_16_pad_o5,cy_1_5_15_16_pad_o4,cy_1_5_15_16_pad_o3,cy_1_5_15_16_pad_o2,cy_1_5_15_16_pad_o1,n250_sum1_21}),
    .CI(n249_co1_20), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,n217_ch1_21_m}), .S({n17_R3x2_0,n16_R3x2_4,n14_R3x2_2,n12_R3x2_0,n10_R2x2_2,n8_R2x2_0,n6_R2x1_0,n216_ch1_21_p}));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_19_0 (
    .CO({n311_co2_11,n309_co2_10,n307_co2_9,n305_co2_8,n303_co2_7,n301_co2_6,n299_co2_5,n297_co2_4}), .O({n310_sum2_11,n308_sum2_10,n306_sum2_9,n304_sum2_8,n302_sum2_7,n300_sum2_6,n298_sum2_5,n296_sum2_4}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n271_ch2_11_m,n269_ch2_10_m,n267_ch2_9_m,n265_ch2_8_m,n263_ch2_7_m,n261_ch2_6_m,n259_ch2_5_m,n257_ch2_4_m}), .S({n270_ch2_11_p,n268_ch2_10_p,n266_ch2_9_p,n264_ch2_8_p,n262_ch2_7_p,n260_ch2_6_p,n258_ch2_5_p,n256_ch2_4_p}));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_19_8 (
    .CO({n327_co2_19,n325_co2_18,n323_co2_17,n321_co2_16,n319_co2_15,n317_co2_14,n315_co2_13,n313_co2_12}), .O({n326_sum2_19,n324_sum2_18,n322_sum2_17,n320_sum2_16,n318_sum2_15,n316_sum2_14,n314_sum2_13,n312_sum2_12}),
    .CI(n311_co2_11), .CI_TOP(1'b0), .DI({n287_ch2_19_m,n285_ch2_18_m,n283_ch2_17_m,n281_ch2_16_m,n279_ch2_15_m,n277_ch2_14_m,n275_ch2_13_m,n273_ch2_12_m}), .S({n286_ch2_19_p,n284_ch2_18_p,n282_ch2_17_p,n280_ch2_16_p,n278_ch2_15_p,n276_ch2_14_p,n274_ch2_13_p,n272_ch2_12_p}));
  wire cy_2_4_19_16_pad_o4, cy_2_4_19_16_pad_c4;
  wire cy_2_4_19_16_pad_o5, cy_2_4_19_16_pad_c5;
  wire cy_2_4_19_16_pad_o6, cy_2_4_19_16_pad_c6;
  wire cy_2_4_19_16_pad_o7, cy_2_4_19_16_pad_c7;
  (* RLOC = "X0Y7", U_SET = "sffu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_19_16 (
    .CO({cy_2_4_19_16_pad_c7,cy_2_4_19_16_pad_c6,cy_2_4_19_16_pad_c5,cy_2_4_19_16_pad_c4,n335_co2_23,n333_co2_22,n331_co2_21,n329_co2_20}), .O({cy_2_4_19_16_pad_o7,cy_2_4_19_16_pad_o6,cy_2_4_19_16_pad_o5,cy_2_4_19_16_pad_o4,n334_sum2_23,n332_sum2_22,n330_sum2_21,n328_sum2_20}),
    .CI(n327_co2_19), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,n295_ch2_23_m,n293_ch2_22_m,n291_ch2_21_m,n289_ch2_20_m}), .S({n24_R3x3_2,n22_R3x3_0,n21_R3x2_4,n19_R3x2_2,n294_ch2_23_p,n292_ch2_22_p,n290_ch2_21_p,n288_ch2_20_p}));
  assign r[0] = n22_R3x3_0;
  assign r[1] = n23_R3x3_1;
  assign r[2] = n24_R3x3_2;
  assign r[3] = n84_C2o1g_0;
  assign r[4] = n296_sum2_4;
  assign r[5] = n298_sum2_5;
  assign r[6] = n300_sum2_6;
  assign r[7] = n302_sum2_7;
  assign r[8] = n304_sum2_8;
  assign r[9] = n306_sum2_9;
  assign r[10] = n308_sum2_10;
  assign r[11] = n310_sum2_11;
  assign r[12] = n312_sum2_12;
  assign r[13] = n314_sum2_13;
  assign r[14] = n316_sum2_14;
  assign r[15] = n318_sum2_15;
  assign r[16] = n320_sum2_16;
  assign r[17] = n322_sum2_17;
  assign r[18] = n324_sum2_18;
  assign r[19] = n326_sum2_19;
  assign r[20] = n328_sum2_20;
  assign r[21] = n330_sum2_21;
  assign r[22] = n332_sum2_22;
  assign r[23] = n334_sum2_23;
endmodule
