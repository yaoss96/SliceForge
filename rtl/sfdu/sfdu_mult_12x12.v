// SliceForge: ILP-based slice-granular multiplier
// 12 x 12, 101 LUT sites, 11 CARRY8
module sfdu_mult_12x12 (
  input  wire [11:0] a,
  input  wire [11:0] b,
  output wire [23:0] r);
  wire n1_R2x3_0;
  wire n2_R2x3_1;
  wire n3_R2x3_2;
  wire n4_R2x3_3;
  wire n5_R2x3_4;
  wire n6_R3x2_0;
  wire n7_R3x2_1;
  wire n8_R3x2_2;
  wire n9_R3x2_3;
  wire n10_R3x2_4;
  wire n11_R3x3_0;
  wire n12_R3x3_1;
  wire n13_R3x3_2;
  wire n14_R3x3_3;
  wire n15_R3x3_4;
  wire n16_R3x3_5;
  wire n17_ch0_8_p;
  wire n18_ch0_8_m;
  wire n19_ch0_9_p;
  wire n20_ch0_9_m;
  wire n21_ch0_10_p;
  wire n22_ch0_10_m;
  wire n23_ch0_11_p;
  wire n24_ch0_11_m;
  wire n25_ch0_12_p;
  wire n26_ch0_12_m;
  wire n27_ch0_13_p;
  wire n28_ch0_13_m;
  wire n29_ch0_14_p;
  wire n30_ch0_14_m;
  wire n31_ch0_15_p;
  wire n48_ch0_5_p;
  wire n49_ch0_5_m;
  wire n50_ch0_6_p;
  wire n51_ch0_6_m;
  wire n52_ch0_7_p;
  wire n53_ch0_7_m;
  wire n54_ch0_8_p;
  wire n55_ch0_8_m;
  wire n56_ch0_9_p;
  wire n57_ch0_9_m;
  wire n58_ch0_10_p;
  wire n59_ch0_10_m;
  wire n60_ch0_11_p;
  wire n61_ch0_11_m;
  wire n62_ch0_12_p;
  wire n63_ch0_12_m;
  wire n64_ch0_13_p;
  wire n65_ch0_13_m;
  wire n66_ch0_14_p;
  wire n67_ch0_14_m;
  wire n68_ch0_15_p;
  wire n69_ch0_15_m;
  wire n70_ch0_16_p;
  wire n71_ch0_16_m;
  wire n72_ch0_17_p;
  wire n73_ch0_17_m;
  wire n74_ch0_18_p;
  wire n75_ch0_18_m;
  wire n76_ch0_19_p;
  wire n77_ch0_19_m;
  wire n78_ch0_20_p;
  wire n111_C2o0g_0;
  wire n112_C2o0g_1;
  wire n113_C2o0g_0;
  wire n114_C2o0g_1;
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
  wire n131_ch1_6_p;
  wire n132_ch1_6_m;
  wire n133_ch1_7_p;
  wire n134_ch1_7_m;
  wire n135_ch1_8_p;
  wire n136_ch1_8_m;
  wire n137_ch1_9_p;
  wire n138_ch1_9_m;
  wire n139_ch1_10_p;
  wire n140_ch1_10_m;
  wire n141_ch1_11_p;
  wire n142_ch1_11_m;
  wire n143_ch1_12_p;
  wire n144_ch1_12_m;
  wire n145_ch1_13_p;
  wire n146_ch1_13_m;
  wire n147_ch1_14_p;
  wire n148_ch1_14_m;
  wire n149_ch1_15_p;
  wire n150_ch1_15_m;
  wire n151_ch1_16_p;
  wire n152_ch1_16_m;
  wire n153_ch1_17_p;
  wire n178_ch1_0_p;
  wire n179_ch1_0_m;
  wire n180_ch1_1_p;
  wire n181_ch1_1_m;
  wire n182_ch1_2_p;
  wire n183_ch1_2_m;
  wire n184_ch1_3_p;
  wire n185_ch1_3_m;
  wire n186_ch1_4_p;
  wire n187_ch1_4_m;
  wire n188_ch1_5_p;
  wire n189_ch1_5_m;
  wire n190_ch1_6_p;
  wire n191_ch1_6_m;
  wire n192_ch1_7_p;
  wire n193_ch1_7_m;
  wire n194_ch1_8_p;
  wire n195_ch1_8_m;
  wire n196_ch1_9_p;
  wire n197_ch1_9_m;
  wire n198_ch1_10_p;
  wire n199_ch1_10_m;
  wire n200_ch1_11_p;
  wire n201_ch1_11_m;
  wire n202_ch1_12_p;
  wire n203_ch1_12_m;
  wire n204_ch1_13_p;
  wire n205_ch1_13_m;
  wire n206_ch1_14_p;
  wire n207_ch1_14_m;
  wire n208_ch1_15_p;
  wire n209_ch1_15_m;
  wire n210_ch1_16_p;
  wire n211_ch1_16_m;
  wire n212_ch1_17_p;
  wire n213_ch1_17_m;
  wire n214_ch1_18_p;
  wire n215_ch1_18_m;
  wire n216_ch1_19_p;
  wire n217_ch1_19_m;
  wire n218_ch1_20_p;
  wire n219_ch1_20_m;
  wire n220_ch1_21_p;
  wire n265_ch2_2_p;
  wire n266_ch2_2_m;
  wire n267_ch2_3_p;
  wire n268_ch2_3_m;
  wire n269_ch2_4_p;
  wire n270_ch2_4_m;
  wire n271_ch2_5_p;
  wire n272_ch2_5_m;
  wire n273_ch2_6_p;
  wire n274_ch2_6_m;
  wire n275_ch2_7_p;
  wire n276_ch2_7_m;
  wire n277_ch2_8_p;
  wire n278_ch2_8_m;
  wire n279_ch2_9_p;
  wire n280_ch2_9_m;
  wire n281_ch2_10_p;
  wire n282_ch2_10_m;
  wire n283_ch2_11_p;
  wire n284_ch2_11_m;
  wire n285_ch2_12_p;
  wire n286_ch2_12_m;
  wire n287_ch2_13_p;
  wire n288_ch2_13_m;
  wire n289_ch2_14_p;
  wire n290_ch2_14_m;
  wire n291_ch2_15_p;
  wire n292_ch2_15_m;
  wire n293_ch2_16_p;
  wire n294_ch2_16_m;
  wire n295_ch2_17_p;
  wire n296_ch2_17_m;
  wire n297_ch2_18_p;
  wire n298_ch2_18_m;
  wire n299_ch2_19_p;
  wire n300_ch2_19_m;
  wire n301_ch2_20_p;
  wire n302_ch2_20_m;
  wire n303_ch2_21_p;
  wire n304_ch2_21_m;
  wire n305_ch2_22_p;
  wire n306_ch2_22_m;
  wire n307_ch2_23_p;
  wire n32_sum0_8;
  wire n33_co0_8;
  wire n34_sum0_9;
  wire n35_co0_9;
  wire n36_sum0_10;
  wire n37_co0_10;
  wire n38_sum0_11;
  wire n39_co0_11;
  wire n40_sum0_12;
  wire n41_co0_12;
  wire n42_sum0_13;
  wire n43_co0_13;
  wire n44_sum0_14;
  wire n45_co0_14;
  wire n46_sum0_15;
  wire n47_co0_15;
  wire n79_sum0_5;
  wire n80_co0_5;
  wire n81_sum0_6;
  wire n82_co0_6;
  wire n83_sum0_7;
  wire n84_co0_7;
  wire n85_sum0_8;
  wire n86_co0_8;
  wire n87_sum0_9;
  wire n88_co0_9;
  wire n89_sum0_10;
  wire n90_co0_10;
  wire n91_sum0_11;
  wire n92_co0_11;
  wire n93_sum0_12;
  wire n94_co0_12;
  wire n95_sum0_13;
  wire n96_co0_13;
  wire n97_sum0_14;
  wire n98_co0_14;
  wire n99_sum0_15;
  wire n100_co0_15;
  wire n101_sum0_16;
  wire n102_co0_16;
  wire n103_sum0_17;
  wire n104_co0_17;
  wire n105_sum0_18;
  wire n106_co0_18;
  wire n107_sum0_19;
  wire n108_co0_19;
  wire n109_sum0_20;
  wire n110_co0_20;
  wire n154_sum1_6;
  wire n155_co1_6;
  wire n156_sum1_7;
  wire n157_co1_7;
  wire n158_sum1_8;
  wire n159_co1_8;
  wire n160_sum1_9;
  wire n161_co1_9;
  wire n162_sum1_10;
  wire n163_co1_10;
  wire n164_sum1_11;
  wire n165_co1_11;
  wire n166_sum1_12;
  wire n167_co1_12;
  wire n168_sum1_13;
  wire n169_co1_13;
  wire n170_sum1_14;
  wire n171_co1_14;
  wire n172_sum1_15;
  wire n173_co1_15;
  wire n174_sum1_16;
  wire n175_co1_16;
  wire n176_sum1_17;
  wire n177_co1_17;
  wire n221_sum1_0;
  wire n222_co1_0;
  wire n223_sum1_1;
  wire n224_co1_1;
  wire n225_sum1_2;
  wire n226_co1_2;
  wire n227_sum1_3;
  wire n228_co1_3;
  wire n229_sum1_4;
  wire n230_co1_4;
  wire n231_sum1_5;
  wire n232_co1_5;
  wire n233_sum1_6;
  wire n234_co1_6;
  wire n235_sum1_7;
  wire n236_co1_7;
  wire n237_sum1_8;
  wire n238_co1_8;
  wire n239_sum1_9;
  wire n240_co1_9;
  wire n241_sum1_10;
  wire n242_co1_10;
  wire n243_sum1_11;
  wire n244_co1_11;
  wire n245_sum1_12;
  wire n246_co1_12;
  wire n247_sum1_13;
  wire n248_co1_13;
  wire n249_sum1_14;
  wire n250_co1_14;
  wire n251_sum1_15;
  wire n252_co1_15;
  wire n253_sum1_16;
  wire n254_co1_16;
  wire n255_sum1_17;
  wire n256_co1_17;
  wire n257_sum1_18;
  wire n258_co1_18;
  wire n259_sum1_19;
  wire n260_co1_19;
  wire n261_sum1_20;
  wire n262_co1_20;
  wire n263_sum1_21;
  wire n264_co1_21;
  wire n308_sum2_2;
  wire n309_co2_2;
  wire n310_sum2_3;
  wire n311_co2_3;
  wire n312_sum2_4;
  wire n313_co2_4;
  wire n314_sum2_5;
  wire n315_co2_5;
  wire n316_sum2_6;
  wire n317_co2_6;
  wire n318_sum2_7;
  wire n319_co2_7;
  wire n320_sum2_8;
  wire n321_co2_8;
  wire n322_sum2_9;
  wire n323_co2_9;
  wire n324_sum2_10;
  wire n325_co2_10;
  wire n326_sum2_11;
  wire n327_co2_11;
  wire n328_sum2_12;
  wire n329_co2_12;
  wire n330_sum2_13;
  wire n331_co2_13;
  wire n332_sum2_14;
  wire n333_co2_14;
  wire n334_sum2_15;
  wire n335_co2_15;
  wire n336_sum2_16;
  wire n337_co2_16;
  wire n338_sum2_17;
  wire n339_co2_17;
  wire n340_sum2_18;
  wire n341_co2_18;
  wire n342_sum2_19;
  wire n343_co2_19;
  wire n344_sum2_20;
  wire n345_co2_20;
  wire n346_sum2_21;
  wire n347_co2_21;
  wire n348_sum2_22;
  wire n349_co2_22;
  wire n350_sum2_23;
  wire n351_co2_23;
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u0 (.O6(n1_R2x3_0), .O5(n2_R2x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u1 (.O6(n3_R2x3_2), .O5(n4_R2x3_3),
    .I0(a[3]), .I1(a[4]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u2 (.O(n5_R2x3_4),
    .I0(a[3]), .I1(a[4]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u3 (.O6(n6_R3x2_0), .O5(n7_R3x2_1),
    .I0(a[7]), .I1(a[8]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u4 (.O6(n8_R3x2_2), .O5(n9_R3x2_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[8]), .I4(b[9]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u5 (.O(n10_R3x2_4),
    .I0(a[8]), .I1(a[9]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n11_R3x3_0), .O5(n12_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u7 (.O(n13_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u8 (.O(n14_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u9 (.O(n15_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u10 (.O(n16_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u11 (.O6(n17_ch0_8_p), .O5(n18_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u12 (.O6(n19_ch0_9_p), .O5(n20_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n18_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u13 (.O6(n21_ch0_10_p), .O5(n22_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n20_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u14 (.O6(n23_ch0_11_p), .O5(n24_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n22_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u15 (.O6(n25_ch0_12_p), .O5(n26_ch0_12_m),
    .I0(a[1]), .I1(b[11]), .I2(a[2]), .I3(b[10]), .I4(n24_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u16 (.O6(n27_ch0_13_p), .O5(n28_ch0_13_m),
    .I0(a[2]), .I1(b[11]), .I2(a[3]), .I3(b[10]), .I4(n26_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u17 (.O6(n29_ch0_14_p), .O5(n30_ch0_14_m),
    .I0(a[3]), .I1(b[11]), .I2(a[4]), .I3(b[10]), .I4(n28_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u18 (.O(n31_ch0_15_p),
    .I0(n30_ch0_14_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u19 (.O6(n48_ch0_5_p), .O5(n49_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u20 (.O6(n50_ch0_6_p), .O5(n51_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n49_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u21 (.O6(n52_ch0_7_p), .O5(n53_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n51_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u22 (.O6(n54_ch0_8_p), .O5(n55_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n53_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u23 (.O6(n56_ch0_9_p), .O5(n57_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n55_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u24 (.O6(n58_ch0_10_p), .O5(n59_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n57_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u25 (.O6(n60_ch0_11_p), .O5(n61_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(a[3]), .I3(b[8]), .I4(n59_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u26 (.O6(n62_ch0_12_p), .O5(n63_ch0_12_m),
    .I0(a[3]), .I1(b[9]), .I2(a[4]), .I3(b[8]), .I4(n61_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u27 (.O6(n64_ch0_13_p), .O5(n65_ch0_13_m),
    .I0(a[4]), .I1(b[9]), .I2(a[5]), .I3(b[8]), .I4(n63_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u28 (.O6(n66_ch0_14_p), .O5(n67_ch0_14_m),
    .I0(a[5]), .I1(b[9]), .I2(a[6]), .I3(b[8]), .I4(n65_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u29 (.O6(n68_ch0_15_p), .O5(n69_ch0_15_m),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n67_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u30 (.O6(n70_ch0_16_p), .O5(n71_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(a[6]), .I3(b[10]), .I4(n69_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u31 (.O6(n72_ch0_17_p), .O5(n73_ch0_17_m),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n71_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u32 (.O6(n74_ch0_18_p), .O5(n75_ch0_18_m),
    .I0(a[7]), .I1(b[11]), .I2(a[8]), .I3(b[10]), .I4(n73_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877880808080)) u33 (.O6(n76_ch0_19_p), .O5(n77_ch0_19_m),
    .I0(a[8]), .I1(b[11]), .I2(n10_R3x2_4), .I3(n75_ch0_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u34 (.O(n78_ch0_20_p),
    .I0(n77_ch0_19_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u35 (.O6(n111_C2o0g_0), .O5(n112_C2o0g_1),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u36 (.O6(n113_C2o0g_0), .O5(n114_C2o0g_1),
    .I0(a[10]), .I1(b[11]), .I2(a[11]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u37 (.O6(n115_C2o1g_0), .O5(n116_C2o1g_1),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n5_R2x3_4), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u38 (.O6(n117_C2o1g_0), .O5(n118_C2o1g_1),
    .I0(a[4]), .I1(b[5]), .I2(a[6]), .I3(b[3]), .I4(n11_R3x3_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u39 (.O6(n119_C2o1g_0), .O5(n120_C2o1g_1),
    .I0(a[4]), .I1(b[6]), .I2(a[7]), .I3(b[3]), .I4(n12_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u40 (.O6(n121_C2o1g_0), .O5(n122_C2o1g_1),
    .I0(a[4]), .I1(b[7]), .I2(a[8]), .I3(b[3]), .I4(n13_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u41 (.O6(n123_C2o1g_0), .O5(n124_C2o1g_1),
    .I0(a[5]), .I1(b[7]), .I2(a[8]), .I3(b[4]), .I4(n14_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u42 (.O6(n125_C2o1g_0), .O5(n126_C2o1g_1),
    .I0(a[6]), .I1(b[7]), .I2(a[8]), .I3(b[5]), .I4(n15_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u43 (.O6(n127_C2o1g_0), .O5(n128_C2o1g_1),
    .I0(a[7]), .I1(b[7]), .I2(a[8]), .I3(b[6]), .I4(n16_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u44 (.O6(n129_C2o1g_0), .O5(n130_C2o1g_1),
    .I0(a[6]), .I1(b[9]), .I2(a[8]), .I3(b[7]), .I4(n6_R3x2_0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u45 (.O6(n131_ch1_6_p), .O5(n132_ch1_6_m),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u46 (.O6(n133_ch1_7_p), .O5(n134_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n132_ch1_6_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u47 (.O6(n135_ch1_8_p), .O5(n136_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n32_sum0_8), .I3(n85_sum0_8), .I4(n134_ch1_7_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u48 (.O6(n137_ch1_9_p), .O5(n138_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n34_sum0_9), .I3(n87_sum0_9), .I4(n136_ch1_8_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u49 (.O6(n139_ch1_10_p), .O5(n140_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n36_sum0_10), .I3(n89_sum0_10), .I4(n138_ch1_9_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u50 (.O6(n141_ch1_11_p), .O5(n142_ch1_11_m),
    .I0(a[9]), .I1(b[2]), .I2(n38_sum0_11), .I3(n91_sum0_11), .I4(n140_ch1_10_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u51 (.O6(n143_ch1_12_p), .O5(n144_ch1_12_m),
    .I0(a[9]), .I1(b[3]), .I2(n40_sum0_12), .I3(n93_sum0_12), .I4(n142_ch1_11_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u52 (.O6(n145_ch1_13_p), .O5(n146_ch1_13_m),
    .I0(a[9]), .I1(b[4]), .I2(n42_sum0_13), .I3(n95_sum0_13), .I4(n144_ch1_12_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u53 (.O6(n147_ch1_14_p), .O5(n148_ch1_14_m),
    .I0(a[9]), .I1(b[5]), .I2(n44_sum0_14), .I3(n97_sum0_14), .I4(n146_ch1_13_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u54 (.O6(n149_ch1_15_p), .O5(n150_ch1_15_m),
    .I0(a[9]), .I1(b[6]), .I2(n46_sum0_15), .I3(n99_sum0_15), .I4(n148_ch1_14_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u55 (.O6(n151_ch1_16_p), .O5(n152_ch1_16_m),
    .I0(a[9]), .I1(b[7]), .I2(n7_R3x2_1), .I3(n47_co0_15), .I4(n150_ch1_15_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u56 (.O(n153_ch1_17_p),
    .I0(n152_ch1_16_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8888888800000000)) u57 (.O6(n178_ch1_0_p), .O5(n179_ch1_0_m),
    .I0(a[0]), .I1(b[0]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u58 (.O6(n180_ch1_1_p), .O5(n181_ch1_1_m),
    .I0(a[0]), .I1(b[1]), .I2(a[1]), .I3(b[0]), .I4(n179_ch1_0_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u59 (.O6(n182_ch1_2_p), .O5(n183_ch1_2_m),
    .I0(a[0]), .I1(b[2]), .I2(a[1]), .I3(b[1]), .I4(n181_ch1_1_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u60 (.O6(n184_ch1_3_p), .O5(n185_ch1_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(n183_ch1_2_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u61 (.O6(n186_ch1_4_p), .O5(n187_ch1_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n185_ch1_3_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877880808080)) u62 (.O6(n188_ch1_5_p), .O5(n189_ch1_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n3_R2x3_2), .I3(n187_ch1_4_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u63 (.O6(n190_ch1_6_p), .O5(n191_ch1_6_m),
    .I0(a[5]), .I1(b[1]), .I2(n4_R2x3_3), .I3(n81_sum0_6), .I4(n189_ch1_5_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u64 (.O6(n192_ch1_7_p), .O5(n193_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n83_sum0_7), .I3(n115_C2o1g_0), .I4(n191_ch1_6_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u65 (.O6(n194_ch1_8_p), .O5(n195_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n111_C2o0g_0), .I3(n116_C2o1g_1), .I4(n193_ch1_7_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u66 (.O6(n196_ch1_9_p), .O5(n197_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n112_C2o0g_1), .I3(n117_C2o1g_0), .I4(n195_ch1_8_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u67 (.O6(n198_ch1_10_p), .O5(n199_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n118_C2o1g_1), .I3(n119_C2o1g_0), .I4(n197_ch1_9_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u68 (.O6(n200_ch1_11_p), .O5(n201_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n120_C2o1g_1), .I3(n121_C2o1g_0), .I4(n199_ch1_10_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u69 (.O6(n202_ch1_12_p), .O5(n203_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n122_C2o1g_1), .I3(n123_C2o1g_0), .I4(n201_ch1_11_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u70 (.O6(n204_ch1_13_p), .O5(n205_ch1_13_m),
    .I0(a[10]), .I1(b[3]), .I2(n124_C2o1g_1), .I3(n125_C2o1g_0), .I4(n203_ch1_12_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u71 (.O6(n206_ch1_14_p), .O5(n207_ch1_14_m),
    .I0(a[10]), .I1(b[4]), .I2(n126_C2o1g_1), .I3(n127_C2o1g_0), .I4(n205_ch1_13_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u72 (.O6(n208_ch1_15_p), .O5(n209_ch1_15_m),
    .I0(a[10]), .I1(b[5]), .I2(n128_C2o1g_1), .I3(n129_C2o1g_0), .I4(n207_ch1_14_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n210_ch1_16_p), .O5(n211_ch1_16_m),
    .I0(a[10]), .I1(b[6]), .I2(n101_sum0_16), .I3(n130_C2o1g_1), .I4(n209_ch1_15_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n212_ch1_17_p), .O5(n213_ch1_17_m),
    .I0(a[10]), .I1(b[7]), .I2(n8_R3x2_2), .I3(n103_sum0_17), .I4(n211_ch1_16_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u75 (.O6(n214_ch1_18_p), .O5(n215_ch1_18_m),
    .I0(a[10]), .I1(b[8]), .I2(n9_R3x2_3), .I3(n105_sum0_18), .I4(n213_ch1_17_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u76 (.O6(n216_ch1_19_p), .O5(n217_ch1_19_m),
    .I0(a[9]), .I1(b[10]), .I2(a[10]), .I3(b[9]), .I4(n215_ch1_18_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u77 (.O6(n218_ch1_20_p), .O5(n219_ch1_20_m),
    .I0(a[9]), .I1(b[11]), .I2(a[10]), .I3(b[10]), .I4(n217_ch1_19_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u78 (.O(n220_ch1_21_p),
    .I0(n219_ch1_20_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h7878787880808080)) u79 (.O6(n265_ch2_2_p), .O5(n266_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n225_sum1_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u80 (.O6(n267_ch2_3_p), .O5(n268_ch2_3_m),
    .I0(a[2]), .I1(b[1]), .I2(n1_R2x3_0), .I3(n227_sum1_3), .I4(n266_ch2_2_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u81 (.O6(n269_ch2_4_p), .O5(n270_ch2_4_m),
    .I0(a[2]), .I1(b[2]), .I2(n2_R2x3_1), .I3(n229_sum1_4), .I4(n268_ch2_3_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u82 (.O6(n271_ch2_5_p), .O5(n272_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n79_sum0_5), .I3(n231_sum1_5), .I4(n270_ch2_4_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u83 (.O6(n273_ch2_6_p), .O5(n274_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n154_sum1_6), .I3(n233_sum1_6), .I4(n272_ch2_5_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u84 (.O6(n275_ch2_7_p), .O5(n276_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n156_sum1_7), .I3(n235_sum1_7), .I4(n274_ch2_6_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u85 (.O6(n277_ch2_8_p), .O5(n278_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n158_sum1_8), .I3(n237_sum1_8), .I4(n276_ch2_7_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u86 (.O6(n279_ch2_9_p), .O5(n280_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n160_sum1_9), .I3(n239_sum1_9), .I4(n278_ch2_8_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u87 (.O6(n281_ch2_10_p), .O5(n282_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n162_sum1_10), .I3(n241_sum1_10), .I4(n280_ch2_9_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u88 (.O6(n283_ch2_11_p), .O5(n284_ch2_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n164_sum1_11), .I3(n243_sum1_11), .I4(n282_ch2_10_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u89 (.O6(n285_ch2_12_p), .O5(n286_ch2_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n166_sum1_12), .I3(n245_sum1_12), .I4(n284_ch2_11_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u90 (.O6(n287_ch2_13_p), .O5(n288_ch2_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n168_sum1_13), .I3(n247_sum1_13), .I4(n286_ch2_12_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u91 (.O6(n289_ch2_14_p), .O5(n290_ch2_14_m),
    .I0(a[11]), .I1(b[3]), .I2(n170_sum1_14), .I3(n249_sum1_14), .I4(n288_ch2_13_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u92 (.O6(n291_ch2_15_p), .O5(n292_ch2_15_m),
    .I0(a[11]), .I1(b[4]), .I2(n172_sum1_15), .I3(n251_sum1_15), .I4(n290_ch2_14_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u93 (.O6(n293_ch2_16_p), .O5(n294_ch2_16_m),
    .I0(a[11]), .I1(b[5]), .I2(n174_sum1_16), .I3(n253_sum1_16), .I4(n292_ch2_15_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u94 (.O6(n295_ch2_17_p), .O5(n296_ch2_17_m),
    .I0(a[11]), .I1(b[6]), .I2(n176_sum1_17), .I3(n255_sum1_17), .I4(n294_ch2_16_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u95 (.O6(n297_ch2_18_p), .O5(n298_ch2_18_m),
    .I0(a[11]), .I1(b[7]), .I2(n177_co1_17), .I3(n257_sum1_18), .I4(n296_ch2_17_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u96 (.O6(n299_ch2_19_p), .O5(n300_ch2_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n107_sum0_19), .I3(n259_sum1_19), .I4(n298_ch2_18_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u97 (.O6(n301_ch2_20_p), .O5(n302_ch2_20_m),
    .I0(a[11]), .I1(b[9]), .I2(n109_sum0_20), .I3(n261_sum1_20), .I4(n300_ch2_19_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u98 (.O6(n303_ch2_21_p), .O5(n304_ch2_21_m),
    .I0(n110_co0_20), .I1(n113_C2o0g_0), .I2(n263_sum1_21), .I3(n302_ch2_20_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u99 (.O6(n305_ch2_22_p), .O5(n306_ch2_22_m),
    .I0(a[11]), .I1(b[11]), .I2(n114_C2o0g_1), .I3(n264_co1_21), .I4(n304_ch2_21_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u100 (.O(n307_ch2_23_p),
    .I0(n306_ch2_22_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_8_7_0 (
    .CO({n47_co0_15,n45_co0_14,n43_co0_13,n41_co0_12,n39_co0_11,n37_co0_10,n35_co0_9,n33_co0_8}), .O({n46_sum0_15,n44_sum0_14,n42_sum0_13,n40_sum0_12,n38_sum0_11,n36_sum0_10,n34_sum0_9,n32_sum0_8}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n30_ch0_14_m,n28_ch0_13_m,n26_ch0_12_m,n24_ch0_11_m,n22_ch0_10_m,n20_ch0_9_m,n18_ch0_8_m,1'b0}), .S({n31_ch0_15_p,n29_ch0_14_p,n27_ch0_13_p,n25_ch0_12_p,n23_ch0_11_p,n21_ch0_10_p,n19_ch0_9_p,n17_ch0_8_p}));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_5_15_0 (
    .CO({n94_co0_12,n92_co0_11,n90_co0_10,n88_co0_9,n86_co0_8,n84_co0_7,n82_co0_6,n80_co0_5}), .O({n93_sum0_12,n91_sum0_11,n89_sum0_10,n87_sum0_9,n85_sum0_8,n83_sum0_7,n81_sum0_6,n79_sum0_5}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n61_ch0_11_m,n59_ch0_10_m,n57_ch0_9_m,n55_ch0_8_m,n53_ch0_7_m,n51_ch0_6_m,n49_ch0_5_m,1'b0}), .S({n62_ch0_12_p,n60_ch0_11_p,n58_ch0_10_p,n56_ch0_9_p,n54_ch0_8_p,n52_ch0_7_p,n50_ch0_6_p,n48_ch0_5_p}));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_5_15_8 (
    .CO({n110_co0_20,n108_co0_19,n106_co0_18,n104_co0_17,n102_co0_16,n100_co0_15,n98_co0_14,n96_co0_13}), .O({n109_sum0_20,n107_sum0_19,n105_sum0_18,n103_sum0_17,n101_sum0_16,n99_sum0_15,n97_sum0_14,n95_sum0_13}),
    .CI(n94_co0_12), .CI_TOP(1'b0), .DI({n77_ch0_19_m,n75_ch0_18_m,n73_ch0_17_m,n71_ch0_16_m,n69_ch0_15_m,n67_ch0_14_m,n65_ch0_13_m,n63_ch0_12_m}), .S({n78_ch0_20_p,n76_ch0_19_p,n74_ch0_18_p,n72_ch0_17_p,n70_ch0_16_p,n68_ch0_15_p,n66_ch0_14_p,n64_ch0_13_p}));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_6_11_0 (
    .CO({n169_co1_13,n167_co1_12,n165_co1_11,n163_co1_10,n161_co1_9,n159_co1_8,n157_co1_7,n155_co1_6}), .O({n168_sum1_13,n166_sum1_12,n164_sum1_11,n162_sum1_10,n160_sum1_9,n158_sum1_8,n156_sum1_7,n154_sum1_6}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n144_ch1_12_m,n142_ch1_11_m,n140_ch1_10_m,n138_ch1_9_m,n136_ch1_8_m,n134_ch1_7_m,n132_ch1_6_m,1'b0}), .S({n145_ch1_13_p,n143_ch1_12_p,n141_ch1_11_p,n139_ch1_10_p,n137_ch1_9_p,n135_ch1_8_p,n133_ch1_7_p,n131_ch1_6_p}));
  wire cy_1_6_11_8_pad_o4, cy_1_6_11_8_pad_c4;
  wire cy_1_6_11_8_pad_o5, cy_1_6_11_8_pad_c5;
  wire cy_1_6_11_8_pad_o6, cy_1_6_11_8_pad_c6;
  wire cy_1_6_11_8_pad_o7, cy_1_6_11_8_pad_c7;
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_6_11_8 (
    .CO({cy_1_6_11_8_pad_c7,cy_1_6_11_8_pad_c6,cy_1_6_11_8_pad_c5,cy_1_6_11_8_pad_c4,n177_co1_17,n175_co1_16,n173_co1_15,n171_co1_14}), .O({cy_1_6_11_8_pad_o7,cy_1_6_11_8_pad_o6,cy_1_6_11_8_pad_o5,cy_1_6_11_8_pad_o4,n176_sum1_17,n174_sum1_16,n172_sum1_15,n170_sum1_14}),
    .CI(n169_co1_13), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,n152_ch1_16_m,n150_ch1_15_m,n148_ch1_14_m,n146_ch1_13_m}), .S({n6_R3x2_0,n5_R2x3_4,n3_R2x3_2,n1_R2x3_0,n153_ch1_17_p,n151_ch1_16_p,n149_ch1_15_p,n147_ch1_14_p}));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_0_21_0 (
    .CO({n236_co1_7,n234_co1_6,n232_co1_5,n230_co1_4,n228_co1_3,n226_co1_2,n224_co1_1,n222_co1_0}), .O({n235_sum1_7,n233_sum1_6,n231_sum1_5,n229_sum1_4,n227_sum1_3,n225_sum1_2,n223_sum1_1,n221_sum1_0}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n191_ch1_6_m,n189_ch1_5_m,n187_ch1_4_m,n185_ch1_3_m,n183_ch1_2_m,n181_ch1_1_m,n179_ch1_0_m,1'b0}), .S({n192_ch1_7_p,n190_ch1_6_p,n188_ch1_5_p,n186_ch1_4_p,n184_ch1_3_p,n182_ch1_2_p,n180_ch1_1_p,n178_ch1_0_p}));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_0_21_8 (
    .CO({n252_co1_15,n250_co1_14,n248_co1_13,n246_co1_12,n244_co1_11,n242_co1_10,n240_co1_9,n238_co1_8}), .O({n251_sum1_15,n249_sum1_14,n247_sum1_13,n245_sum1_12,n243_sum1_11,n241_sum1_10,n239_sum1_9,n237_sum1_8}),
    .CI(n236_co1_7), .CI_TOP(1'b0), .DI({n207_ch1_14_m,n205_ch1_13_m,n203_ch1_12_m,n201_ch1_11_m,n199_ch1_10_m,n197_ch1_9_m,n195_ch1_8_m,n193_ch1_7_m}), .S({n208_ch1_15_p,n206_ch1_14_p,n204_ch1_13_p,n202_ch1_12_p,n200_ch1_11_p,n198_ch1_10_p,n196_ch1_9_p,n194_ch1_8_p}));
  wire cy_1_0_21_16_pad_o6, cy_1_0_21_16_pad_c6;
  wire cy_1_0_21_16_pad_o7, cy_1_0_21_16_pad_c7;
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_0_21_16 (
    .CO({cy_1_0_21_16_pad_c7,cy_1_0_21_16_pad_c6,n264_co1_21,n262_co1_20,n260_co1_19,n258_co1_18,n256_co1_17,n254_co1_16}), .O({cy_1_0_21_16_pad_o7,cy_1_0_21_16_pad_o6,n263_sum1_21,n261_sum1_20,n259_sum1_19,n257_sum1_18,n255_sum1_17,n253_sum1_16}),
    .CI(n252_co1_15), .CI_TOP(1'b0), .DI({1'b0,1'b0,n219_ch1_20_m,n217_ch1_19_m,n215_ch1_18_m,n213_ch1_17_m,n211_ch1_16_m,n209_ch1_15_m}), .S({n10_R3x2_4,n8_R3x2_2,n220_ch1_21_p,n218_ch1_20_p,n216_ch1_19_p,n214_ch1_18_p,n212_ch1_17_p,n210_ch1_16_p}));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_21_0 (
    .CO({n323_co2_9,n321_co2_8,n319_co2_7,n317_co2_6,n315_co2_5,n313_co2_4,n311_co2_3,n309_co2_2}), .O({n322_sum2_9,n320_sum2_8,n318_sum2_7,n316_sum2_6,n314_sum2_5,n312_sum2_4,n310_sum2_3,n308_sum2_2}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n278_ch2_8_m,n276_ch2_7_m,n274_ch2_6_m,n272_ch2_5_m,n270_ch2_4_m,n268_ch2_3_m,n266_ch2_2_m,1'b0}), .S({n279_ch2_9_p,n277_ch2_8_p,n275_ch2_7_p,n273_ch2_6_p,n271_ch2_5_p,n269_ch2_4_p,n267_ch2_3_p,n265_ch2_2_p}));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_21_8 (
    .CO({n339_co2_17,n337_co2_16,n335_co2_15,n333_co2_14,n331_co2_13,n329_co2_12,n327_co2_11,n325_co2_10}), .O({n338_sum2_17,n336_sum2_16,n334_sum2_15,n332_sum2_14,n330_sum2_13,n328_sum2_12,n326_sum2_11,n324_sum2_10}),
    .CI(n323_co2_9), .CI_TOP(1'b0), .DI({n294_ch2_16_m,n292_ch2_15_m,n290_ch2_14_m,n288_ch2_13_m,n286_ch2_12_m,n284_ch2_11_m,n282_ch2_10_m,n280_ch2_9_m}), .S({n295_ch2_17_p,n293_ch2_16_p,n291_ch2_15_p,n289_ch2_14_p,n287_ch2_13_p,n285_ch2_12_p,n283_ch2_11_p,n281_ch2_10_p}));
  wire cy_2_2_21_16_pad_o6, cy_2_2_21_16_pad_c6;
  wire cy_2_2_21_16_pad_o7, cy_2_2_21_16_pad_c7;
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_12x12" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_21_16 (
    .CO({cy_2_2_21_16_pad_c7,cy_2_2_21_16_pad_c6,n351_co2_23,n349_co2_22,n347_co2_21,n345_co2_20,n343_co2_19,n341_co2_18}), .O({cy_2_2_21_16_pad_o7,cy_2_2_21_16_pad_o6,n350_sum2_23,n348_sum2_22,n346_sum2_21,n344_sum2_20,n342_sum2_19,n340_sum2_18}),
    .CI(n339_co2_17), .CI_TOP(1'b0), .DI({1'b0,1'b0,n306_ch2_22_m,n304_ch2_21_m,n302_ch2_20_m,n300_ch2_19_m,n298_ch2_18_m,n296_ch2_17_m}), .S({n13_R3x3_2,n11_R3x3_0,n307_ch2_23_p,n305_ch2_22_p,n303_ch2_21_p,n301_ch2_20_p,n299_ch2_19_p,n297_ch2_18_p}));
  assign r[0] = n221_sum1_0;
  assign r[1] = n223_sum1_1;
  assign r[2] = n308_sum2_2;
  assign r[3] = n310_sum2_3;
  assign r[4] = n312_sum2_4;
  assign r[5] = n314_sum2_5;
  assign r[6] = n316_sum2_6;
  assign r[7] = n318_sum2_7;
  assign r[8] = n320_sum2_8;
  assign r[9] = n322_sum2_9;
  assign r[10] = n324_sum2_10;
  assign r[11] = n326_sum2_11;
  assign r[12] = n328_sum2_12;
  assign r[13] = n330_sum2_13;
  assign r[14] = n332_sum2_14;
  assign r[15] = n334_sum2_15;
  assign r[16] = n336_sum2_16;
  assign r[17] = n338_sum2_17;
  assign r[18] = n340_sum2_18;
  assign r[19] = n342_sum2_19;
  assign r[20] = n344_sum2_20;
  assign r[21] = n346_sum2_21;
  assign r[22] = n348_sum2_22;
  assign r[23] = n350_sum2_23;
endmodule
