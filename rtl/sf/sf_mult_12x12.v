// SliceForge: ILP-based slice-granular multiplier
// 12 x 12, 135 LUT sites, 14 CARRY4
module sf_mult_12x12 (
  input  wire [11:0] a,
  input  wire [11:0] b,
  output wire [23:0] r);
  wire n1_R1x3_0;
  wire n2_R1x3_1;
  wire n3_R1x3_2;
  wire n4_R2x1_0;
  wire n5_R2x1_1;
  wire n6_R2x1_0;
  wire n7_R2x1_1;
  wire n8_R2x1_0;
  wire n9_R2x1_1;
  wire n10_R2x1_0;
  wire n11_R2x1_1;
  wire n12_R2x3_0;
  wire n13_R2x3_1;
  wire n14_R2x3_2;
  wire n15_R2x3_3;
  wire n16_R2x3_4;
  wire n17_R3x2_0;
  wire n18_R3x2_1;
  wire n19_R3x2_2;
  wire n20_R3x2_3;
  wire n21_R3x2_4;
  wire n22_R3x2_0;
  wire n23_R3x2_1;
  wire n24_R3x2_2;
  wire n25_R3x2_3;
  wire n26_R3x2_4;
  wire n27_R3x3_0;
  wire n28_R3x3_1;
  wire n29_R3x3_2;
  wire n30_R3x3_3;
  wire n31_R3x3_4;
  wire n32_R3x3_5;
  wire n33_R3x3_0;
  wire n34_R3x3_1;
  wire n35_R3x3_2;
  wire n36_R3x3_3;
  wire n37_R3x3_4;
  wire n38_R3x3_5;
  wire n39_R3x3_0;
  wire n40_R3x3_1;
  wire n41_R3x3_2;
  wire n42_R3x3_3;
  wire n43_R3x3_4;
  wire n44_R3x3_5;
  wire n45_R3x3_0;
  wire n46_R3x3_1;
  wire n47_R3x3_2;
  wire n48_R3x3_3;
  wire n49_R3x3_4;
  wire n50_R3x3_5;
  wire n51_R3x3_0;
  wire n52_R3x3_1;
  wire n53_R3x3_2;
  wire n54_R3x3_3;
  wire n55_R3x3_4;
  wire n56_R3x3_5;
  wire n57_R3x3_0;
  wire n58_R3x3_1;
  wire n59_R3x3_2;
  wire n60_R3x3_3;
  wire n61_R3x3_4;
  wire n62_R3x3_5;
  wire n63_R3x3_0;
  wire n64_R3x3_1;
  wire n65_R3x3_2;
  wire n66_R3x3_3;
  wire n67_R3x3_4;
  wire n68_R3x3_5;
  wire n69_C0o2g_0;
  wire n70_C0o2g_1;
  wire n71_C1o1g_0;
  wire n72_C1o1g_1;
  wire n73_C1o1g_0;
  wire n74_C1o1g_1;
  wire n75_C1o2g_0;
  wire n76_C1o2g_1;
  wire n77_C1o2g_0;
  wire n78_C1o2g_1;
  wire n79_C1o2g_0;
  wire n80_C1o2g_1;
  wire n81_C1o2g_0;
  wire n82_C1o2g_1;
  wire n83_C1o2g_0;
  wire n84_C1o2g_1;
  wire n85_C1o2g_0;
  wire n86_C1o2g_1;
  wire n87_C1o2g_0;
  wire n88_C1o2g_1;
  wire n89_C1o2g_0;
  wire n90_C1o2g_1;
  wire n91_C1o2g_0;
  wire n92_C1o2g_1;
  wire n93_C1o2g_0;
  wire n94_C1o2g_1;
  wire n95_C1o2g_0;
  wire n96_C1o2g_1;
  wire n97_C1o2g_0;
  wire n98_C1o2g_1;
  wire n99_C2o1g_0;
  wire n100_C2o1g_1;
  wire n101_C2o1g_0;
  wire n102_C2o1g_1;
  wire n103_C2o1g_0;
  wire n104_C2o1g_1;
  wire n105_C2o1g_0;
  wire n106_C2o1g_1;
  wire n107_C2o1g_0;
  wire n108_C2o1g_1;
  wire n109_C2o1g_0;
  wire n110_C2o1g_1;
  wire n111_C2o1g_0;
  wire n112_C2o1g_1;
  wire n113_C2o1g_0;
  wire n114_C2o1g_1;
  wire n115_C2o1g_0;
  wire n116_C2o1g_1;
  wire n117_C2o1g_0;
  wire n118_C2o1g_1;
  wire n119_C2o1g_0;
  wire n120_C2o1g_1;
  wire n121_C2o1g_0;
  wire n122_C2o1g_1;
  wire n123_C2o1g_0;
  wire n124_C2o1g_1;
  wire n125_C2o1g_0;
  wire n126_C2o1g_1;
  wire n127_C2o1g_0;
  wire n128_C2o1g_1;
  wire n129_C2o1g_0;
  wire n130_C2o1g_1;
  wire n131_C2o1g_0;
  wire n132_C2o1g_1;
  wire n133_C2o1g_0;
  wire n134_C2o1g_1;
  wire n135_C2o1g_0;
  wire n136_C2o1g_1;
  wire n137_ch1_7_p;
  wire n138_ch1_7_m;
  wire n139_ch1_8_p;
  wire n140_ch1_8_m;
  wire n141_ch1_9_p;
  wire n142_ch1_9_m;
  wire n143_ch1_10_p;
  wire n144_ch1_10_m;
  wire n145_ch1_11_p;
  wire n146_ch1_11_m;
  wire n147_ch1_12_p;
  wire n148_ch1_12_m;
  wire n149_ch1_13_p;
  wire n150_ch1_13_m;
  wire n151_ch1_14_p;
  wire n152_ch1_14_m;
  wire n153_ch1_15_p;
  wire n154_ch1_15_m;
  wire n155_ch1_16_p;
  wire n156_ch1_16_m;
  wire n157_ch1_17_p;
  wire n158_ch1_17_m;
  wire n159_ch1_18_p;
  wire n160_ch1_18_m;
  wire n161_ch1_19_p;
  wire n162_ch1_19_m;
  wire n189_ch1_5_p;
  wire n190_ch1_5_m;
  wire n191_ch1_6_p;
  wire n192_ch1_6_m;
  wire n193_ch1_7_p;
  wire n194_ch1_7_m;
  wire n195_ch1_8_p;
  wire n196_ch1_8_m;
  wire n197_ch1_9_p;
  wire n198_ch1_9_m;
  wire n199_ch1_10_p;
  wire n200_ch1_10_m;
  wire n201_ch1_11_p;
  wire n202_ch1_11_m;
  wire n203_ch1_12_p;
  wire n204_ch1_12_m;
  wire n205_ch1_13_p;
  wire n206_ch1_13_m;
  wire n207_ch1_14_p;
  wire n208_ch1_14_m;
  wire n209_ch1_15_p;
  wire n210_ch1_15_m;
  wire n211_ch1_16_p;
  wire n212_ch1_16_m;
  wire n213_ch1_17_p;
  wire n214_ch1_17_m;
  wire n215_ch1_18_p;
  wire n216_ch1_18_m;
  wire n217_ch1_19_p;
  wire n218_ch1_19_m;
  wire n219_ch1_20_p;
  wire n220_ch1_20_m;
  wire n221_ch1_21_p;
  wire n222_ch1_21_m;
  wire n257_C0o3g_0;
  wire n258_C0o3g_1;
  wire n259_ch2_4_p;
  wire n260_ch2_4_m;
  wire n261_ch2_5_p;
  wire n262_ch2_5_m;
  wire n263_ch2_6_p;
  wire n264_ch2_6_m;
  wire n265_ch2_7_p;
  wire n266_ch2_7_m;
  wire n267_ch2_8_p;
  wire n268_ch2_8_m;
  wire n269_ch2_9_p;
  wire n270_ch2_9_m;
  wire n271_ch2_10_p;
  wire n272_ch2_10_m;
  wire n273_ch2_11_p;
  wire n274_ch2_11_m;
  wire n275_ch2_12_p;
  wire n276_ch2_12_m;
  wire n277_ch2_13_p;
  wire n278_ch2_13_m;
  wire n279_ch2_14_p;
  wire n280_ch2_14_m;
  wire n281_ch2_15_p;
  wire n282_ch2_15_m;
  wire n283_ch2_16_p;
  wire n284_ch2_16_m;
  wire n285_ch2_17_p;
  wire n286_ch2_17_m;
  wire n287_ch2_18_p;
  wire n288_ch2_18_m;
  wire n289_ch2_19_p;
  wire n290_ch2_19_m;
  wire n291_ch2_20_p;
  wire n292_ch2_20_m;
  wire n293_ch2_21_p;
  wire n294_ch2_21_m;
  wire n295_ch2_22_p;
  wire n296_ch2_22_m;
  wire n297_ch2_23_p;
  wire n298_ch2_23_m;
  wire n163_sum1_7;
  wire n164_co1_7;
  wire n165_sum1_8;
  wire n166_co1_8;
  wire n167_sum1_9;
  wire n168_co1_9;
  wire n169_sum1_10;
  wire n170_co1_10;
  wire n171_sum1_11;
  wire n172_co1_11;
  wire n173_sum1_12;
  wire n174_co1_12;
  wire n175_sum1_13;
  wire n176_co1_13;
  wire n177_sum1_14;
  wire n178_co1_14;
  wire n179_sum1_15;
  wire n180_co1_15;
  wire n181_sum1_16;
  wire n182_co1_16;
  wire n183_sum1_17;
  wire n184_co1_17;
  wire n185_sum1_18;
  wire n186_co1_18;
  wire n187_sum1_19;
  wire n188_co1_19;
  wire n223_sum1_5;
  wire n224_co1_5;
  wire n225_sum1_6;
  wire n226_co1_6;
  wire n227_sum1_7;
  wire n228_co1_7;
  wire n229_sum1_8;
  wire n230_co1_8;
  wire n231_sum1_9;
  wire n232_co1_9;
  wire n233_sum1_10;
  wire n234_co1_10;
  wire n235_sum1_11;
  wire n236_co1_11;
  wire n237_sum1_12;
  wire n238_co1_12;
  wire n239_sum1_13;
  wire n240_co1_13;
  wire n241_sum1_14;
  wire n242_co1_14;
  wire n243_sum1_15;
  wire n244_co1_15;
  wire n245_sum1_16;
  wire n246_co1_16;
  wire n247_sum1_17;
  wire n248_co1_17;
  wire n249_sum1_18;
  wire n250_co1_18;
  wire n251_sum1_19;
  wire n252_co1_19;
  wire n253_sum1_20;
  wire n254_co1_20;
  wire n255_sum1_21;
  wire n256_co1_21;
  wire n299_sum2_4;
  wire n300_co2_4;
  wire n301_sum2_5;
  wire n302_co2_5;
  wire n303_sum2_6;
  wire n304_co2_6;
  wire n305_sum2_7;
  wire n306_co2_7;
  wire n307_sum2_8;
  wire n308_co2_8;
  wire n309_sum2_9;
  wire n310_co2_9;
  wire n311_sum2_10;
  wire n312_co2_10;
  wire n313_sum2_11;
  wire n314_co2_11;
  wire n315_sum2_12;
  wire n316_co2_12;
  wire n317_sum2_13;
  wire n318_co2_13;
  wire n319_sum2_14;
  wire n320_co2_14;
  wire n321_sum2_15;
  wire n322_co2_15;
  wire n323_sum2_16;
  wire n324_co2_16;
  wire n325_sum2_17;
  wire n326_co2_17;
  wire n327_sum2_18;
  wire n328_co2_18;
  wire n329_sum2_19;
  wire n330_co2_19;
  wire n331_sum2_20;
  wire n332_co2_20;
  wire n333_sum2_21;
  wire n334_co2_21;
  wire n335_sum2_22;
  wire n336_co2_22;
  wire n337_sum2_23;
  wire n338_co2_23;
  (* RLOC = "X0Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x3_0), .O5(n2_R1x3_1),
    .I0(a[2]), .I1(b[5]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h8888888888888888)) u1 (.O(n3_R1x3_2),
    .I0(a[2]), .I1(b[7]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n4_R2x1_0), .O5(n5_R2x1_1),
    .I0(a[0]), .I1(a[1]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u3 (.O6(n6_R2x1_0), .O5(n7_R2x1_1),
    .I0(a[2]), .I1(a[3]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u4 (.O6(n8_R2x1_0), .O5(n9_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u5 (.O6(n10_R2x1_0), .O5(n11_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[11]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n12_R2x3_0), .O5(n13_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u7 (.O6(n14_R2x3_2), .O5(n15_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(b[6]), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u8 (.O(n16_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n17_R3x2_0), .O5(n18_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u10 (.O6(n19_R3x2_2), .O5(n20_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u11 (.O(n21_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u12 (.O6(n22_R3x2_0), .O5(n23_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u13 (.O6(n24_R3x2_2), .O5(n25_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[9]), .I4(b[10]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u14 (.O(n26_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u15 (.O6(n27_R3x3_0), .O5(n28_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u16 (.O(n29_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u17 (.O(n30_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u18 (.O(n31_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u19 (.O(n32_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u20 (.O6(n33_R3x3_0), .O5(n34_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u21 (.O(n35_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u22 (.O(n36_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u23 (.O(n37_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u24 (.O(n38_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u25 (.O6(n39_R3x3_0), .O5(n40_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u26 (.O(n41_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u27 (.O(n42_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u28 (.O(n43_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u29 (.O(n44_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u30 (.O6(n45_R3x3_0), .O5(n46_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u31 (.O(n47_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u32 (.O(n48_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u33 (.O(n49_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u34 (.O(n50_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u35 (.O6(n51_R3x3_0), .O5(n52_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u36 (.O(n53_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y5", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u37 (.O(n54_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u38 (.O(n55_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u39 (.O(n56_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u40 (.O6(n57_R3x3_0), .O5(n58_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u41 (.O(n59_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u42 (.O(n60_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u43 (.O(n61_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u44 (.O(n62_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u45 (.O6(n63_R3x3_0), .O5(n64_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u46 (.O(n65_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y0", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u47 (.O(n66_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y0", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u48 (.O(n67_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y0", U_SET = "sf_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u49 (.O(n68_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h6666666688888888)) u50 (.O6(n69_C0o2g_0), .O5(n70_C0o2g_1),
    .I0(n36_R3x3_3), .I1(n44_R3x3_5), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7878787880808080)) u51 (.O6(n71_C1o1g_0), .O5(n72_C1o1g_1),
    .I0(a[1]), .I1(b[3]), .I2(n12_R2x3_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7878787880808080)) u52 (.O6(n73_C1o1g_0), .O5(n74_C1o1g_1),
    .I0(a[11]), .I1(b[10]), .I2(n10_R2x1_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u53 (.O6(n75_C1o2g_0), .O5(n76_C1o2g_1),
    .I0(a[3]), .I1(b[2]), .I2(n6_R2x1_0), .I3(n13_R2x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u54 (.O6(n77_C1o2g_0), .O5(n78_C1o2g_1),
    .I0(a[0]), .I1(b[8]), .I2(n2_R1x3_1), .I3(n5_R2x1_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u55 (.O6(n79_C1o2g_0), .O5(n80_C1o2g_1),
    .I0(a[5]), .I1(b[3]), .I2(n16_R2x3_4), .I3(n40_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u56 (.O6(n81_C1o2g_0), .O5(n82_C1o2g_1),
    .I0(a[1]), .I1(b[8]), .I2(n3_R1x3_2), .I3(n33_R3x3_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u57 (.O6(n83_C1o2g_0), .O5(n84_C1o2g_1),
    .I0(a[2]), .I1(b[8]), .I2(n34_R3x3_1), .I3(n42_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u58 (.O6(n85_C1o2g_0), .O5(n86_C1o2g_1),
    .I0(a[3]), .I1(b[8]), .I2(n35_R3x3_2), .I3(n43_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u59 (.O6(n87_C1o2g_0), .O5(n88_C1o2g_1),
    .I0(a[3]), .I1(b[9]), .I2(n46_R3x3_1), .I3(n53_R3x3_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u60 (.O6(n89_C1o2g_0), .O5(n90_C1o2g_1),
    .I0(a[11]), .I1(b[1]), .I2(n61_R3x3_4), .I3(n63_R3x3_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u61 (.O6(n91_C1o2g_0), .O5(n92_C1o2g_1),
    .I0(a[3]), .I1(b[10]), .I2(n37_R3x3_4), .I3(n47_R3x3_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u62 (.O6(n93_C1o2g_0), .O5(n94_C1o2g_1),
    .I0(a[11]), .I1(b[2]), .I2(n54_R3x3_3), .I3(n62_R3x3_5), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u63 (.O6(n95_C1o2g_0), .O5(n96_C1o2g_1),
    .I0(a[3]), .I1(b[11]), .I2(n38_R3x3_5), .I3(n48_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u64 (.O6(n97_C1o2g_0), .O5(n98_C1o2g_1),
    .I0(a[5]), .I1(b[11]), .I2(n8_R2x1_0), .I3(n18_R3x2_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u65 (.O6(n99_C2o1g_0), .O5(n100_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n30_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u66 (.O6(n101_C2o1g_0), .O5(n102_C2o1g_1),
    .I0(a[3]), .I1(b[1]), .I2(a[4]), .I3(b[0]), .I4(n31_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u67 (.O6(n103_C2o1g_0), .O5(n104_C2o1g_1),
    .I0(a[4]), .I1(b[1]), .I2(a[5]), .I3(b[0]), .I4(n32_R3x3_5), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u68 (.O6(n105_C2o1g_0), .O5(n106_C2o1g_1),
    .I0(a[2]), .I1(b[4]), .I2(a[4]), .I3(b[2]), .I4(n7_R2x1_1), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u69 (.O6(n107_C2o1g_0), .O5(n108_C2o1g_1),
    .I0(a[5]), .I1(b[1]), .I2(a[6]), .I3(b[0]), .I4(n14_R2x3_2), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u70 (.O6(n109_C2o1g_0), .O5(n110_C2o1g_1),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n1_R1x3_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u71 (.O6(n111_C2o1g_0), .O5(n112_C2o1g_1),
    .I0(a[6]), .I1(b[1]), .I2(a[7]), .I3(b[0]), .I4(n4_R2x1_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u72 (.O6(n113_C2o1g_0), .O5(n114_C2o1g_1),
    .I0(a[6]), .I1(b[2]), .I2(a[7]), .I3(b[1]), .I4(n57_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u73 (.O6(n115_C2o1g_0), .O5(n116_C2o1g_1),
    .I0(a[6]), .I1(b[3]), .I2(a[7]), .I3(b[2]), .I4(n41_R3x3_2), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u74 (.O6(n117_C2o1g_0), .O5(n118_C2o1g_1),
    .I0(a[3]), .I1(b[7]), .I2(a[7]), .I3(b[3]), .I4(n51_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u75 (.O6(n119_C2o1g_0), .O5(n120_C2o1g_1),
    .I0(a[8]), .I1(b[3]), .I2(a[11]), .I3(b[0]), .I4(n45_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u76 (.O6(n121_C2o1g_0), .O5(n122_C2o1g_1),
    .I0(a[4]), .I1(b[10]), .I2(a[7]), .I3(b[7]), .I4(n55_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u77 (.O6(n123_C2o1g_0), .O5(n124_C2o1g_1),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n17_R3x2_0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u78 (.O6(n125_C2o1g_0), .O5(n126_C2o1g_1),
    .I0(a[7]), .I1(b[8]), .I2(a[9]), .I3(b[6]), .I4(n49_R3x3_4), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u79 (.O6(n127_C2o1g_0), .O5(n128_C2o1g_1),
    .I0(a[6]), .I1(b[10]), .I2(a[7]), .I3(b[9]), .I4(n50_R3x3_5), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u80 (.O6(n129_C2o1g_0), .O5(n130_C2o1g_1),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n9_R2x1_1), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u81 (.O6(n131_C2o1g_0), .O5(n132_C2o1g_1),
    .I0(a[7]), .I1(b[11]), .I2(a[11]), .I3(b[7]), .I4(n20_R3x2_3), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u82 (.O6(n133_C2o1g_0), .O5(n134_C2o1g_1),
    .I0(a[8]), .I1(b[11]), .I2(a[11]), .I3(b[8]), .I4(n21_R3x2_4), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u83 (.O6(n135_C2o1g_0), .O5(n136_C2o1g_1),
    .I0(a[9]), .I1(b[11]), .I2(a[11]), .I3(b[9]), .I4(n25_R3x2_3), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969600000000)) u84 (.O6(n137_ch1_7_p), .O5(n138_ch1_7_m),
    .I0(n15_R2x3_3), .I1(n39_R3x3_0), .I2(n106_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u85 (.O6(n139_ch1_8_p), .O5(n140_ch1_8_m),
    .I0(n15_R2x3_3), .I1(n39_R3x3_0), .I2(n106_C2o1g_1), .I3(n77_C1o2g_0), .I4(n79_C1o2g_0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u86 (.O6(n141_ch1_9_p), .O5(n142_ch1_9_m),
    .I0(n77_C1o2g_0), .I1(n79_C1o2g_0), .I2(n58_R3x3_1), .I3(n78_C1o2g_1), .I4(n80_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u87 (.O6(n143_ch1_10_p), .O5(n144_ch1_10_m),
    .I0(n58_R3x3_1), .I1(n78_C1o2g_1), .I2(n80_C1o2g_1), .I3(n59_R3x3_2), .I4(n82_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u88 (.O6(n145_ch1_11_p), .O5(n146_ch1_11_m),
    .I0(n59_R3x3_2), .I1(n82_C1o2g_1), .I2(n52_R3x3_1), .I3(n60_R3x3_3), .I4(n84_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u89 (.O6(n147_ch1_12_p), .O5(n148_ch1_12_m),
    .I0(n52_R3x3_1), .I1(n60_R3x3_3), .I2(n84_C1o2g_1), .I3(n69_C0o2g_0), .I4(n86_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u90 (.O6(n149_ch1_13_p), .O5(n150_ch1_13_m),
    .I0(n69_C0o2g_0), .I1(n86_C1o2g_1), .I2(n64_R3x3_1), .I3(n70_C0o2g_1), .I4(n88_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u91 (.O6(n151_ch1_14_p), .O5(n152_ch1_14_m),
    .I0(n64_R3x3_1), .I1(n70_C0o2g_1), .I2(n88_C1o2g_1), .I3(n65_R3x3_2), .I4(n92_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u92 (.O6(n153_ch1_15_p), .O5(n154_ch1_15_m),
    .I0(n65_R3x3_2), .I1(n92_C1o2g_1), .I2(n56_R3x3_5), .I3(n66_R3x3_3), .I4(n96_C1o2g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u93 (.O6(n155_ch1_16_p), .O5(n156_ch1_16_m),
    .I0(n56_R3x3_5), .I1(n66_R3x3_3), .I2(n96_C1o2g_1), .I3(n67_R3x3_4), .I4(n97_C1o2g_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u94 (.O6(n157_ch1_17_p), .O5(n158_ch1_17_m),
    .I0(n67_R3x3_4), .I1(n97_C1o2g_0), .I2(n19_R3x2_2), .I3(n22_R3x2_0), .I4(n68_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u95 (.O6(n159_ch1_18_p), .O5(n160_ch1_18_m),
    .I0(n19_R3x2_2), .I1(n22_R3x2_0), .I2(n68_R3x3_5), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h0000000000000000)) u96 (.O6(n161_ch1_19_p), .O5(n162_ch1_19_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969600000000)) u97 (.O6(n189_ch1_5_p), .O5(n190_ch1_5_m),
    .I0(n72_C1o1g_1), .I1(n75_C1o2g_0), .I2(n102_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u98 (.O6(n191_ch1_6_p), .O5(n192_ch1_6_m),
    .I0(n72_C1o1g_1), .I1(n75_C1o2g_0), .I2(n102_C2o1g_1), .I3(n76_C1o2g_1), .I4(n104_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u99 (.O6(n193_ch1_7_p), .O5(n194_ch1_7_m),
    .I0(n76_C1o2g_1), .I1(n104_C2o1g_1), .I2(n108_C2o1g_1), .I3(n109_C2o1g_0), .I4(n111_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u100 (.O6(n195_ch1_8_p), .O5(n196_ch1_8_m),
    .I0(n108_C2o1g_1), .I1(n109_C2o1g_0), .I2(n111_C2o1g_0), .I3(n110_C2o1g_1), .I4(n112_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u101 (.O6(n197_ch1_9_p), .O5(n198_ch1_9_m),
    .I0(n110_C2o1g_1), .I1(n112_C2o1g_1), .I2(n81_C1o2g_0), .I3(n114_C2o1g_1), .I4(n115_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u102 (.O6(n199_ch1_10_p), .O5(n200_ch1_10_m),
    .I0(n81_C1o2g_0), .I1(n114_C2o1g_1), .I2(n115_C2o1g_0), .I3(n83_C1o2g_0), .I4(n116_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u103 (.O6(n201_ch1_11_p), .O5(n202_ch1_11_m),
    .I0(n83_C1o2g_0), .I1(n116_C2o1g_1), .I2(n85_C1o2g_0), .I3(n118_C2o1g_1), .I4(n119_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u104 (.O6(n203_ch1_12_p), .O5(n204_ch1_12_m),
    .I0(n85_C1o2g_0), .I1(n118_C2o1g_1), .I2(n119_C2o1g_0), .I3(n87_C1o2g_0), .I4(n89_C1o2g_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u105 (.O6(n205_ch1_13_p), .O5(n206_ch1_13_m),
    .I0(n87_C1o2g_0), .I1(n89_C1o2g_0), .I2(n90_C1o2g_1), .I3(n91_C1o2g_0), .I4(n93_C1o2g_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u106 (.O6(n207_ch1_14_p), .O5(n208_ch1_14_m),
    .I0(n90_C1o2g_1), .I1(n91_C1o2g_0), .I2(n93_C1o2g_0), .I3(n94_C1o2g_1), .I4(n95_C1o2g_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u107 (.O6(n209_ch1_15_p), .O5(n210_ch1_15_m),
    .I0(n94_C1o2g_1), .I1(n95_C1o2g_0), .I2(n122_C2o1g_1), .I3(n123_C2o1g_0), .I4(n125_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u108 (.O6(n211_ch1_16_p), .O5(n212_ch1_16_m),
    .I0(n122_C2o1g_1), .I1(n123_C2o1g_0), .I2(n125_C2o1g_0), .I3(n124_C2o1g_1), .I4(n126_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u109 (.O6(n213_ch1_17_p), .O5(n214_ch1_17_m),
    .I0(n124_C2o1g_1), .I1(n126_C2o1g_1), .I2(n98_C1o2g_1), .I3(n128_C2o1g_1), .I4(n129_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u110 (.O6(n215_ch1_18_p), .O5(n216_ch1_18_m),
    .I0(n98_C1o2g_1), .I1(n128_C2o1g_1), .I2(n129_C2o1g_0), .I3(n23_R3x2_1), .I4(n130_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u111 (.O6(n217_ch1_19_p), .O5(n218_ch1_19_m),
    .I0(n23_R3x2_1), .I1(n130_C2o1g_1), .I2(n24_R3x2_2), .I3(n132_C2o1g_1), .I4(n133_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u112 (.O6(n219_ch1_20_p), .O5(n220_ch1_20_m),
    .I0(n24_R3x2_2), .I1(n132_C2o1g_1), .I2(n133_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h0000000000000000)) u113 (.O6(n221_ch1_21_p), .O5(n222_ch1_21_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u114 (.O6(n257_C0o3g_0), .O5(n258_C0o3g_1),
    .I0(n26_R3x2_4), .I1(n73_C1o1g_0), .I2(n136_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969600000000)) u115 (.O6(n259_ch2_4_p), .O5(n260_ch2_4_m),
    .I0(n71_C1o1g_0), .I1(n100_C2o1g_1), .I2(n101_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u116 (.O6(n261_ch2_5_p), .O5(n262_ch2_5_m),
    .I0(n71_C1o1g_0), .I1(n100_C2o1g_1), .I2(n101_C2o1g_0), .I3(n103_C2o1g_0), .I4(n223_sum1_5), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u117 (.O6(n263_ch2_6_p), .O5(n264_ch2_6_m),
    .I0(n103_C2o1g_0), .I1(n223_sum1_5), .I2(n105_C2o1g_0), .I3(n107_C2o1g_0), .I4(n225_sum1_6), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u118 (.O6(n265_ch2_7_p), .O5(n266_ch2_7_m),
    .I0(n105_C2o1g_0), .I1(n107_C2o1g_0), .I2(n225_sum1_6), .I3(n163_sum1_7), .I4(n227_sum1_7), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u119 (.O6(n267_ch2_8_p), .O5(n268_ch2_8_m),
    .I0(n163_sum1_7), .I1(n227_sum1_7), .I2(n113_C2o1g_0), .I3(n165_sum1_8), .I4(n229_sum1_8), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u120 (.O6(n269_ch2_9_p), .O5(n270_ch2_9_m),
    .I0(n113_C2o1g_0), .I1(n165_sum1_8), .I2(n229_sum1_8), .I3(n167_sum1_9), .I4(n231_sum1_9), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u121 (.O6(n271_ch2_10_p), .O5(n272_ch2_10_m),
    .I0(n167_sum1_9), .I1(n231_sum1_9), .I2(n117_C2o1g_0), .I3(n169_sum1_10), .I4(n233_sum1_10), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u122 (.O6(n273_ch2_11_p), .O5(n274_ch2_11_m),
    .I0(n117_C2o1g_0), .I1(n169_sum1_10), .I2(n233_sum1_10), .I3(n171_sum1_11), .I4(n235_sum1_11), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u123 (.O6(n275_ch2_12_p), .O5(n276_ch2_12_m),
    .I0(n171_sum1_11), .I1(n235_sum1_11), .I2(n120_C2o1g_1), .I3(n173_sum1_12), .I4(n237_sum1_12), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u124 (.O6(n277_ch2_13_p), .O5(n278_ch2_13_m),
    .I0(n120_C2o1g_1), .I1(n173_sum1_12), .I2(n237_sum1_12), .I3(n175_sum1_13), .I4(n239_sum1_13), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u125 (.O6(n279_ch2_14_p), .O5(n280_ch2_14_m),
    .I0(n175_sum1_13), .I1(n239_sum1_13), .I2(n121_C2o1g_0), .I3(n177_sum1_14), .I4(n241_sum1_14), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u126 (.O6(n281_ch2_15_p), .O5(n282_ch2_15_m),
    .I0(n121_C2o1g_0), .I1(n177_sum1_14), .I2(n241_sum1_14), .I3(n179_sum1_15), .I4(n243_sum1_15), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u127 (.O6(n283_ch2_16_p), .O5(n284_ch2_16_m),
    .I0(n179_sum1_15), .I1(n243_sum1_15), .I2(n127_C2o1g_0), .I3(n181_sum1_16), .I4(n245_sum1_16), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u128 (.O6(n285_ch2_17_p), .O5(n286_ch2_17_m),
    .I0(n127_C2o1g_0), .I1(n181_sum1_16), .I2(n245_sum1_16), .I3(n183_sum1_17), .I4(n247_sum1_17), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u129 (.O6(n287_ch2_18_p), .O5(n288_ch2_18_m),
    .I0(n183_sum1_17), .I1(n247_sum1_17), .I2(n131_C2o1g_0), .I3(n185_sum1_18), .I4(n249_sum1_18), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u130 (.O6(n289_ch2_19_p), .O5(n290_ch2_19_m),
    .I0(n131_C2o1g_0), .I1(n185_sum1_18), .I2(n249_sum1_18), .I3(n187_sum1_19), .I4(n251_sum1_19), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u131 (.O6(n291_ch2_20_p), .O5(n292_ch2_20_m),
    .I0(n187_sum1_19), .I1(n251_sum1_19), .I2(n134_C2o1g_1), .I3(n135_C2o1g_0), .I4(n253_sum1_20), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u132 (.O6(n293_ch2_21_p), .O5(n294_ch2_21_m),
    .I0(n134_C2o1g_1), .I1(n135_C2o1g_0), .I2(n253_sum1_20), .I3(n255_sum1_21), .I4(n257_C0o3g_0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'h7887877888888888)) u133 (.O6(n295_ch2_22_p), .O5(n296_ch2_22_m),
    .I0(n255_sum1_21), .I1(n257_C0o3g_0), .I2(n11_R2x1_1), .I3(n74_C1o1g_1), .I4(n258_C0o3g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_12x12" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u134 (.O6(n297_ch2_23_p), .O5(n298_ch2_23_m),
    .I0(n11_R2x1_1), .I1(n74_C1o1g_1), .I2(n258_C0o3g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_7_11_0 (
    .CO({n170_co1_10,n168_co1_9,n166_co1_8,n164_co1_7}), .O({n169_sum1_10,n167_sum1_9,n165_sum1_8,n163_sum1_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n144_ch1_10_m,n142_ch1_9_m,n140_ch1_8_m,n138_ch1_7_m}), .S({n143_ch1_10_p,n141_ch1_9_p,n139_ch1_8_p,n137_ch1_7_p}));
  (* RLOC = "X0Y1", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_7_11_4 (
    .CO({n178_co1_14,n176_co1_13,n174_co1_12,n172_co1_11}), .O({n177_sum1_14,n175_sum1_13,n173_sum1_12,n171_sum1_11}),
    .CI(n170_co1_10), .CYINIT(1'b0), .DI({n152_ch1_14_m,n150_ch1_13_m,n148_ch1_12_m,n146_ch1_11_m}), .S({n151_ch1_14_p,n149_ch1_13_p,n147_ch1_12_p,n145_ch1_11_p}));
  (* RLOC = "X0Y2", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_7_11_8 (
    .CO({n186_co1_18,n184_co1_17,n182_co1_16,n180_co1_15}), .O({n185_sum1_18,n183_sum1_17,n181_sum1_16,n179_sum1_15}),
    .CI(n178_co1_14), .CYINIT(1'b0), .DI({n160_ch1_18_m,n158_ch1_17_m,n156_ch1_16_m,n154_ch1_15_m}), .S({n159_ch1_18_p,n157_ch1_17_p,n155_ch1_16_p,n153_ch1_15_p}));
  wire cy_1_7_11_12_pad_o1, cy_1_7_11_12_pad_c1;
  wire cy_1_7_11_12_pad_o2, cy_1_7_11_12_pad_c2;
  wire cy_1_7_11_12_pad_o3, cy_1_7_11_12_pad_c3;
  (* RLOC = "X0Y3", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_7_11_12 (
    .CO({cy_1_7_11_12_pad_c3,cy_1_7_11_12_pad_c2,cy_1_7_11_12_pad_c1,n188_co1_19}), .O({cy_1_7_11_12_pad_o3,cy_1_7_11_12_pad_o2,cy_1_7_11_12_pad_o1,n187_sum1_19}),
    .CI(n186_co1_18), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n162_ch1_19_m}), .S({n4_R2x1_0,n3_R1x3_2,n1_R1x3_0,n161_ch1_19_p}));
  (* RLOC = "X1Y0", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_5_15_0 (
    .CO({n230_co1_8,n228_co1_7,n226_co1_6,n224_co1_5}), .O({n229_sum1_8,n227_sum1_7,n225_sum1_6,n223_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n196_ch1_8_m,n194_ch1_7_m,n192_ch1_6_m,n190_ch1_5_m}), .S({n195_ch1_8_p,n193_ch1_7_p,n191_ch1_6_p,n189_ch1_5_p}));
  (* RLOC = "X1Y1", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_5_15_4 (
    .CO({n238_co1_12,n236_co1_11,n234_co1_10,n232_co1_9}), .O({n237_sum1_12,n235_sum1_11,n233_sum1_10,n231_sum1_9}),
    .CI(n230_co1_8), .CYINIT(1'b0), .DI({n204_ch1_12_m,n202_ch1_11_m,n200_ch1_10_m,n198_ch1_9_m}), .S({n203_ch1_12_p,n201_ch1_11_p,n199_ch1_10_p,n197_ch1_9_p}));
  (* RLOC = "X1Y2", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_5_15_8 (
    .CO({n246_co1_16,n244_co1_15,n242_co1_14,n240_co1_13}), .O({n245_sum1_16,n243_sum1_15,n241_sum1_14,n239_sum1_13}),
    .CI(n238_co1_12), .CYINIT(1'b0), .DI({n212_ch1_16_m,n210_ch1_15_m,n208_ch1_14_m,n206_ch1_13_m}), .S({n211_ch1_16_p,n209_ch1_15_p,n207_ch1_14_p,n205_ch1_13_p}));
  (* RLOC = "X1Y3", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_5_15_12 (
    .CO({n254_co1_20,n252_co1_19,n250_co1_18,n248_co1_17}), .O({n253_sum1_20,n251_sum1_19,n249_sum1_18,n247_sum1_17}),
    .CI(n246_co1_16), .CYINIT(1'b0), .DI({n220_ch1_20_m,n218_ch1_19_m,n216_ch1_18_m,n214_ch1_17_m}), .S({n219_ch1_20_p,n217_ch1_19_p,n215_ch1_18_p,n213_ch1_17_p}));
  wire cy_1_5_15_16_pad_o1, cy_1_5_15_16_pad_c1;
  wire cy_1_5_15_16_pad_o2, cy_1_5_15_16_pad_c2;
  wire cy_1_5_15_16_pad_o3, cy_1_5_15_16_pad_c3;
  (* RLOC = "X1Y4", U_SET = "sf_mult_12x12" *) CARRY4 cy_1_5_15_16 (
    .CO({cy_1_5_15_16_pad_c3,cy_1_5_15_16_pad_c2,cy_1_5_15_16_pad_c1,n256_co1_21}), .O({cy_1_5_15_16_pad_o3,cy_1_5_15_16_pad_o2,cy_1_5_15_16_pad_o1,n255_sum1_21}),
    .CI(n254_co1_20), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n222_ch1_21_m}), .S({n10_R2x1_0,n8_R2x1_0,n6_R2x1_0,n221_ch1_21_p}));
  (* RLOC = "X2Y0", U_SET = "sf_mult_12x12" *) CARRY4 cy_2_4_19_0 (
    .CO({n306_co2_7,n304_co2_6,n302_co2_5,n300_co2_4}), .O({n305_sum2_7,n303_sum2_6,n301_sum2_5,n299_sum2_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n266_ch2_7_m,n264_ch2_6_m,n262_ch2_5_m,n260_ch2_4_m}), .S({n265_ch2_7_p,n263_ch2_6_p,n261_ch2_5_p,n259_ch2_4_p}));
  (* RLOC = "X2Y1", U_SET = "sf_mult_12x12" *) CARRY4 cy_2_4_19_4 (
    .CO({n314_co2_11,n312_co2_10,n310_co2_9,n308_co2_8}), .O({n313_sum2_11,n311_sum2_10,n309_sum2_9,n307_sum2_8}),
    .CI(n306_co2_7), .CYINIT(1'b0), .DI({n274_ch2_11_m,n272_ch2_10_m,n270_ch2_9_m,n268_ch2_8_m}), .S({n273_ch2_11_p,n271_ch2_10_p,n269_ch2_9_p,n267_ch2_8_p}));
  (* RLOC = "X2Y2", U_SET = "sf_mult_12x12" *) CARRY4 cy_2_4_19_8 (
    .CO({n322_co2_15,n320_co2_14,n318_co2_13,n316_co2_12}), .O({n321_sum2_15,n319_sum2_14,n317_sum2_13,n315_sum2_12}),
    .CI(n314_co2_11), .CYINIT(1'b0), .DI({n282_ch2_15_m,n280_ch2_14_m,n278_ch2_13_m,n276_ch2_12_m}), .S({n281_ch2_15_p,n279_ch2_14_p,n277_ch2_13_p,n275_ch2_12_p}));
  (* RLOC = "X2Y3", U_SET = "sf_mult_12x12" *) CARRY4 cy_2_4_19_12 (
    .CO({n330_co2_19,n328_co2_18,n326_co2_17,n324_co2_16}), .O({n329_sum2_19,n327_sum2_18,n325_sum2_17,n323_sum2_16}),
    .CI(n322_co2_15), .CYINIT(1'b0), .DI({n290_ch2_19_m,n288_ch2_18_m,n286_ch2_17_m,n284_ch2_16_m}), .S({n289_ch2_19_p,n287_ch2_18_p,n285_ch2_17_p,n283_ch2_16_p}));
  (* RLOC = "X2Y4", U_SET = "sf_mult_12x12" *) CARRY4 cy_2_4_19_16 (
    .CO({n338_co2_23,n336_co2_22,n334_co2_21,n332_co2_20}), .O({n337_sum2_23,n335_sum2_22,n333_sum2_21,n331_sum2_20}),
    .CI(n330_co2_19), .CYINIT(1'b0), .DI({n298_ch2_23_m,n296_ch2_22_m,n294_ch2_21_m,n292_ch2_20_m}), .S({n297_ch2_23_p,n295_ch2_22_p,n293_ch2_21_p,n291_ch2_20_p}));
  assign r[0] = n27_R3x3_0;
  assign r[1] = n28_R3x3_1;
  assign r[2] = n29_R3x3_2;
  assign r[3] = n99_C2o1g_0;
  assign r[4] = n299_sum2_4;
  assign r[5] = n301_sum2_5;
  assign r[6] = n303_sum2_6;
  assign r[7] = n305_sum2_7;
  assign r[8] = n307_sum2_8;
  assign r[9] = n309_sum2_9;
  assign r[10] = n311_sum2_10;
  assign r[11] = n313_sum2_11;
  assign r[12] = n315_sum2_12;
  assign r[13] = n317_sum2_13;
  assign r[14] = n319_sum2_14;
  assign r[15] = n321_sum2_15;
  assign r[16] = n323_sum2_16;
  assign r[17] = n325_sum2_17;
  assign r[18] = n327_sum2_18;
  assign r[19] = n329_sum2_19;
  assign r[20] = n331_sum2_20;
  assign r[21] = n333_sum2_21;
  assign r[22] = n335_sum2_22;
  assign r[23] = n337_sum2_23;
endmodule
