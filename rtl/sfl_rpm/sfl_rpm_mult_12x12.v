// SliceForge: ILP-based slice-granular multiplier
// 12 x 12, 101 LUT sites, 20 CARRY4
module sfl_rpm_mult_12x12 (
  input  wire [11:0] a,
  input  wire [11:0] b,
  output wire [23:0] r);
  wire n1_R1x1_0;
  wire n2_R2x3_0;
  wire n3_R2x3_1;
  wire n4_R2x3_2;
  wire n5_R2x3_3;
  wire n6_R2x3_4;
  wire n7_R2x3_0;
  wire n8_R2x3_1;
  wire n9_R2x3_2;
  wire n10_R2x3_3;
  wire n11_R2x3_4;
  wire n12_R3x3_0;
  wire n13_R3x3_1;
  wire n14_R3x3_2;
  wire n15_R3x3_3;
  wire n16_R3x3_4;
  wire n17_R3x3_5;
  wire n18_ch0_8_p;
  wire n19_ch0_8_m;
  wire n20_ch0_9_p;
  wire n21_ch0_9_m;
  wire n22_ch0_10_p;
  wire n23_ch0_10_m;
  wire n24_ch0_11_p;
  wire n25_ch0_11_m;
  wire n26_ch0_12_p;
  wire n27_ch0_12_m;
  wire n28_ch0_13_p;
  wire n29_ch0_13_m;
  wire n30_ch0_14_p;
  wire n31_ch0_14_m;
  wire n32_ch0_15_p;
  wire n49_ch0_2_p;
  wire n50_ch0_2_m;
  wire n51_ch0_3_p;
  wire n52_ch0_3_m;
  wire n53_ch0_4_p;
  wire n54_ch0_4_m;
  wire n55_ch0_5_p;
  wire n56_ch0_5_m;
  wire n57_ch0_6_p;
  wire n58_ch0_6_m;
  wire n59_ch0_7_p;
  wire n60_ch0_7_m;
  wire n61_ch0_8_p;
  wire n62_ch0_8_m;
  wire n63_ch0_9_p;
  wire n64_ch0_9_m;
  wire n65_ch0_10_p;
  wire n66_ch0_10_m;
  wire n67_ch0_11_p;
  wire n68_ch0_11_m;
  wire n69_ch0_12_p;
  wire n70_ch0_12_m;
  wire n71_ch0_13_p;
  wire n72_ch0_13_m;
  wire n73_ch0_14_p;
  wire n74_ch0_14_m;
  wire n75_ch0_15_p;
  wire n76_ch0_15_m;
  wire n77_ch0_16_p;
  wire n78_ch0_16_m;
  wire n79_ch0_17_p;
  wire n80_ch0_17_m;
  wire n81_ch0_18_p;
  wire n82_ch0_18_m;
  wire n83_ch0_19_p;
  wire n84_ch0_19_m;
  wire n85_ch0_20_p;
  wire n86_ch0_20_m;
  wire n87_ch0_21_p;
  wire n128_C2o0g_0;
  wire n129_C2o0g_1;
  wire n130_C2o1g_0;
  wire n131_C2o1g_1;
  wire n132_C2o1g_0;
  wire n133_C2o1g_1;
  wire n134_C2o1g_0;
  wire n135_C2o1g_1;
  wire n136_C2o1g_0;
  wire n137_C2o1g_1;
  wire n138_C2o1g_0;
  wire n139_C2o1g_1;
  wire n140_C2o1g_0;
  wire n141_C2o1g_1;
  wire n142_C2o1g_0;
  wire n143_C2o1g_1;
  wire n144_C2o1g_0;
  wire n145_C2o1g_1;
  wire n146_ch1_6_p;
  wire n147_ch1_6_m;
  wire n148_ch1_7_p;
  wire n149_ch1_7_m;
  wire n150_ch1_8_p;
  wire n151_ch1_8_m;
  wire n152_ch1_9_p;
  wire n153_ch1_9_m;
  wire n154_ch1_10_p;
  wire n155_ch1_10_m;
  wire n156_ch1_11_p;
  wire n157_ch1_11_m;
  wire n158_ch1_12_p;
  wire n159_ch1_12_m;
  wire n160_ch1_13_p;
  wire n161_ch1_13_m;
  wire n162_ch1_14_p;
  wire n163_ch1_14_m;
  wire n164_ch1_15_p;
  wire n165_ch1_15_m;
  wire n166_ch1_16_p;
  wire n167_ch1_16_m;
  wire n168_ch1_17_p;
  wire n193_ch1_5_p;
  wire n194_ch1_5_m;
  wire n195_ch1_6_p;
  wire n196_ch1_6_m;
  wire n197_ch1_7_p;
  wire n198_ch1_7_m;
  wire n199_ch1_8_p;
  wire n200_ch1_8_m;
  wire n201_ch1_9_p;
  wire n202_ch1_9_m;
  wire n203_ch1_10_p;
  wire n204_ch1_10_m;
  wire n205_ch1_11_p;
  wire n206_ch1_11_m;
  wire n207_ch1_12_p;
  wire n208_ch1_12_m;
  wire n209_ch1_13_p;
  wire n210_ch1_13_m;
  wire n211_ch1_14_p;
  wire n212_ch1_14_m;
  wire n213_ch1_15_p;
  wire n214_ch1_15_m;
  wire n215_ch1_16_p;
  wire n216_ch1_16_m;
  wire n217_ch1_17_p;
  wire n218_ch1_17_m;
  wire n219_ch1_18_p;
  wire n220_ch1_18_m;
  wire n221_ch1_19_p;
  wire n222_ch1_19_m;
  wire n223_ch1_20_p;
  wire n256_C2o1g_0;
  wire n257_C2o1g_1;
  wire n258_ch2_1_p;
  wire n259_ch2_1_m;
  wire n260_ch2_2_p;
  wire n261_ch2_2_m;
  wire n262_ch2_3_p;
  wire n263_ch2_3_m;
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
  wire n33_sum0_8;
  wire n34_co0_8;
  wire n35_sum0_9;
  wire n36_co0_9;
  wire n37_sum0_10;
  wire n38_co0_10;
  wire n39_sum0_11;
  wire n40_co0_11;
  wire n41_sum0_12;
  wire n42_co0_12;
  wire n43_sum0_13;
  wire n44_co0_13;
  wire n45_sum0_14;
  wire n46_co0_14;
  wire n47_sum0_15;
  wire n48_co0_15;
  wire n88_sum0_2;
  wire n89_co0_2;
  wire n90_sum0_3;
  wire n91_co0_3;
  wire n92_sum0_4;
  wire n93_co0_4;
  wire n94_sum0_5;
  wire n95_co0_5;
  wire n96_sum0_6;
  wire n97_co0_6;
  wire n98_sum0_7;
  wire n99_co0_7;
  wire n100_sum0_8;
  wire n101_co0_8;
  wire n102_sum0_9;
  wire n103_co0_9;
  wire n104_sum0_10;
  wire n105_co0_10;
  wire n106_sum0_11;
  wire n107_co0_11;
  wire n108_sum0_12;
  wire n109_co0_12;
  wire n110_sum0_13;
  wire n111_co0_13;
  wire n112_sum0_14;
  wire n113_co0_14;
  wire n114_sum0_15;
  wire n115_co0_15;
  wire n116_sum0_16;
  wire n117_co0_16;
  wire n118_sum0_17;
  wire n119_co0_17;
  wire n120_sum0_18;
  wire n121_co0_18;
  wire n122_sum0_19;
  wire n123_co0_19;
  wire n124_sum0_20;
  wire n125_co0_20;
  wire n126_sum0_21;
  wire n127_co0_21;
  wire n169_sum1_6;
  wire n170_co1_6;
  wire n171_sum1_7;
  wire n172_co1_7;
  wire n173_sum1_8;
  wire n174_co1_8;
  wire n175_sum1_9;
  wire n176_co1_9;
  wire n177_sum1_10;
  wire n178_co1_10;
  wire n179_sum1_11;
  wire n180_co1_11;
  wire n181_sum1_12;
  wire n182_co1_12;
  wire n183_sum1_13;
  wire n184_co1_13;
  wire n185_sum1_14;
  wire n186_co1_14;
  wire n187_sum1_15;
  wire n188_co1_15;
  wire n189_sum1_16;
  wire n190_co1_16;
  wire n191_sum1_17;
  wire n192_co1_17;
  wire n224_sum1_5;
  wire n225_co1_5;
  wire n226_sum1_6;
  wire n227_co1_6;
  wire n228_sum1_7;
  wire n229_co1_7;
  wire n230_sum1_8;
  wire n231_co1_8;
  wire n232_sum1_9;
  wire n233_co1_9;
  wire n234_sum1_10;
  wire n235_co1_10;
  wire n236_sum1_11;
  wire n237_co1_11;
  wire n238_sum1_12;
  wire n239_co1_12;
  wire n240_sum1_13;
  wire n241_co1_13;
  wire n242_sum1_14;
  wire n243_co1_14;
  wire n244_sum1_15;
  wire n245_co1_15;
  wire n246_sum1_16;
  wire n247_co1_16;
  wire n248_sum1_17;
  wire n249_co1_17;
  wire n250_sum1_18;
  wire n251_co1_18;
  wire n252_sum1_19;
  wire n253_co1_19;
  wire n254_sum1_20;
  wire n255_co1_20;
  wire n303_sum2_1;
  wire n304_co2_1;
  wire n305_sum2_2;
  wire n306_co2_2;
  wire n307_sum2_3;
  wire n308_co2_3;
  wire n309_sum2_4;
  wire n310_co2_4;
  wire n311_sum2_5;
  wire n312_co2_5;
  wire n313_sum2_6;
  wire n314_co2_6;
  wire n315_sum2_7;
  wire n316_co2_7;
  wire n317_sum2_8;
  wire n318_co2_8;
  wire n319_sum2_9;
  wire n320_co2_9;
  wire n321_sum2_10;
  wire n322_co2_10;
  wire n323_sum2_11;
  wire n324_co2_11;
  wire n325_sum2_12;
  wire n326_co2_12;
  wire n327_sum2_13;
  wire n328_co2_13;
  wire n329_sum2_14;
  wire n330_co2_14;
  wire n331_sum2_15;
  wire n332_co2_15;
  wire n333_sum2_16;
  wire n334_co2_16;
  wire n335_sum2_17;
  wire n336_co2_17;
  wire n337_sum2_18;
  wire n338_co2_18;
  wire n339_sum2_19;
  wire n340_co2_19;
  wire n341_sum2_20;
  wire n342_co2_20;
  wire n343_sum2_21;
  wire n344_co2_21;
  wire n345_sum2_22;
  wire n346_co2_22;
  wire n347_sum2_23;
  wire n348_co2_23;
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[0]), .I1(b[0]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u1 (.O6(n2_R2x3_0), .O5(n3_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u2 (.O6(n4_R2x3_2), .O5(n5_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[3]), .I3(b[4]), .I4(b[5]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u3 (.O(n6_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n7_R2x3_0), .O5(n8_R2x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u5 (.O6(n9_R2x3_2), .O5(n10_R2x3_3),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(b[9]), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h8000800080008000)) u6 (.O(n11_R2x3_4),
    .I0(a[8]), .I1(a[9]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n12_R3x3_0), .O5(n13_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u8 (.O(n14_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u9 (.O(n15_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'h983870F0C0000000)) u10 (.O(n16_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hE0C0800000000000)) u11 (.O(n17_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u12 (.O6(n18_ch0_8_p), .O5(n19_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u13 (.O6(n20_ch0_9_p), .O5(n21_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n19_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u14 (.O6(n22_ch0_10_p), .O5(n23_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n21_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u15 (.O6(n24_ch0_11_p), .O5(n25_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n23_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u16 (.O6(n26_ch0_12_p), .O5(n27_ch0_12_m),
    .I0(a[1]), .I1(b[11]), .I2(a[2]), .I3(b[10]), .I4(n25_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u17 (.O6(n28_ch0_13_p), .O5(n29_ch0_13_m),
    .I0(a[2]), .I1(b[11]), .I2(a[3]), .I3(b[10]), .I4(n27_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u18 (.O6(n30_ch0_14_p), .O5(n31_ch0_14_m),
    .I0(a[3]), .I1(b[11]), .I2(a[4]), .I3(b[10]), .I4(n29_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u19 (.O(n32_ch0_15_p),
    .I0(n31_ch0_14_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u20 (.O6(n49_ch0_2_p), .O5(n50_ch0_2_m),
    .I0(a[0]), .I1(b[2]), .I2(a[1]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u21 (.O6(n51_ch0_3_p), .O5(n52_ch0_3_m),
    .I0(a[1]), .I1(b[2]), .I2(a[2]), .I3(b[1]), .I4(n50_ch0_2_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u22 (.O6(n53_ch0_4_p), .O5(n54_ch0_4_m),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n52_ch0_3_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u23 (.O6(n55_ch0_5_p), .O5(n56_ch0_5_m),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(n54_ch0_4_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u24 (.O6(n57_ch0_6_p), .O5(n58_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[2]), .I3(b[4]), .I4(n56_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u25 (.O6(n59_ch0_7_p), .O5(n60_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n58_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u26 (.O6(n61_ch0_8_p), .O5(n62_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n60_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u27 (.O6(n63_ch0_9_p), .O5(n64_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[4]), .I3(b[5]), .I4(n62_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u28 (.O6(n65_ch0_10_p), .O5(n66_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[5]), .I3(b[5]), .I4(n64_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u29 (.O6(n67_ch0_11_p), .O5(n68_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(a[6]), .I3(b[5]), .I4(n66_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u30 (.O6(n69_ch0_12_p), .O5(n70_ch0_12_m),
    .I0(a[3]), .I1(b[9]), .I2(a[6]), .I3(b[6]), .I4(n68_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u31 (.O6(n71_ch0_13_p), .O5(n72_ch0_13_m),
    .I0(a[4]), .I1(b[9]), .I2(a[6]), .I3(b[7]), .I4(n70_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u32 (.O6(n73_ch0_14_p), .O5(n74_ch0_14_m),
    .I0(a[5]), .I1(b[9]), .I2(a[6]), .I3(b[8]), .I4(n72_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u33 (.O6(n75_ch0_15_p), .O5(n76_ch0_15_m),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n74_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u34 (.O6(n77_ch0_16_p), .O5(n78_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(a[6]), .I3(b[10]), .I4(n76_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u35 (.O6(n79_ch0_17_p), .O5(n80_ch0_17_m),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n78_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u36 (.O6(n81_ch0_18_p), .O5(n82_ch0_18_m),
    .I0(a[7]), .I1(b[11]), .I2(a[8]), .I3(b[10]), .I4(n80_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877880808080)) u37 (.O6(n83_ch0_19_p), .O5(n84_ch0_19_m),
    .I0(a[8]), .I1(b[11]), .I2(n11_R2x3_4), .I3(n82_ch0_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u38 (.O6(n85_ch0_20_p), .O5(n86_ch0_20_m),
    .I0(a[9]), .I1(b[11]), .I2(a[10]), .I3(b[10]), .I4(n84_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u39 (.O(n87_ch0_21_p),
    .I0(n86_ch0_20_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u40 (.O6(n128_C2o0g_0), .O5(n129_C2o0g_1),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u41 (.O6(n130_C2o1g_0), .O5(n131_C2o1g_1),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n6_R2x3_4), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u42 (.O6(n132_C2o1g_0), .O5(n133_C2o1g_1),
    .I0(a[5]), .I1(b[4]), .I2(a[6]), .I3(b[3]), .I4(n12_R3x3_0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u43 (.O6(n134_C2o1g_0), .O5(n135_C2o1g_1),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n13_R3x3_1), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u44 (.O6(n136_C2o1g_0), .O5(n137_C2o1g_1),
    .I0(a[7]), .I1(b[4]), .I2(a[8]), .I3(b[3]), .I4(n14_R3x3_2), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u45 (.O6(n138_C2o1g_0), .O5(n139_C2o1g_1),
    .I0(a[7]), .I1(b[5]), .I2(a[8]), .I3(b[4]), .I4(n15_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u46 (.O6(n140_C2o1g_0), .O5(n141_C2o1g_1),
    .I0(a[7]), .I1(b[6]), .I2(a[8]), .I3(b[5]), .I4(n16_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u47 (.O6(n142_C2o1g_0), .O5(n143_C2o1g_1),
    .I0(a[7]), .I1(b[7]), .I2(a[8]), .I3(b[6]), .I4(n17_R3x3_5), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u48 (.O6(n144_C2o1g_0), .O5(n145_C2o1g_1),
    .I0(a[6]), .I1(b[9]), .I2(a[7]), .I3(b[8]), .I4(n7_R2x3_0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u49 (.O6(n146_ch1_6_p), .O5(n147_ch1_6_m),
    .I0(a[3]), .I1(b[3]), .I2(a[4]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u50 (.O6(n148_ch1_7_p), .O5(n149_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n147_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u51 (.O6(n150_ch1_8_p), .O5(n151_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n33_sum0_8), .I3(n100_sum0_8), .I4(n149_ch1_7_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u52 (.O6(n152_ch1_9_p), .O5(n153_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n35_sum0_9), .I3(n102_sum0_9), .I4(n151_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u53 (.O6(n154_ch1_10_p), .O5(n155_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n37_sum0_10), .I3(n104_sum0_10), .I4(n153_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u54 (.O6(n156_ch1_11_p), .O5(n157_ch1_11_m),
    .I0(a[9]), .I1(b[2]), .I2(n39_sum0_11), .I3(n106_sum0_11), .I4(n155_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u55 (.O6(n158_ch1_12_p), .O5(n159_ch1_12_m),
    .I0(a[9]), .I1(b[3]), .I2(n41_sum0_12), .I3(n108_sum0_12), .I4(n157_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u56 (.O6(n160_ch1_13_p), .O5(n161_ch1_13_m),
    .I0(a[9]), .I1(b[4]), .I2(n43_sum0_13), .I3(n110_sum0_13), .I4(n159_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u57 (.O6(n162_ch1_14_p), .O5(n163_ch1_14_m),
    .I0(a[9]), .I1(b[5]), .I2(n45_sum0_14), .I3(n112_sum0_14), .I4(n161_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u58 (.O6(n164_ch1_15_p), .O5(n165_ch1_15_m),
    .I0(a[9]), .I1(b[6]), .I2(n47_sum0_15), .I3(n114_sum0_15), .I4(n163_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u59 (.O6(n166_ch1_16_p), .O5(n167_ch1_16_m),
    .I0(a[7]), .I1(b[9]), .I2(n8_R2x3_1), .I3(n48_co0_15), .I4(n165_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u60 (.O(n168_ch1_17_p),
    .I0(n167_ch1_16_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7878787880808080)) u61 (.O6(n193_ch1_5_p), .O5(n194_ch1_5_m),
    .I0(a[4]), .I1(b[1]), .I2(n4_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u62 (.O6(n195_ch1_6_p), .O5(n196_ch1_6_m),
    .I0(a[5]), .I1(b[1]), .I2(n5_R2x3_3), .I3(n96_sum0_6), .I4(n194_ch1_5_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u63 (.O6(n197_ch1_7_p), .O5(n198_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n98_sum0_7), .I3(n130_C2o1g_0), .I4(n196_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u64 (.O6(n199_ch1_8_p), .O5(n200_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n128_C2o0g_0), .I3(n131_C2o1g_1), .I4(n198_ch1_7_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u65 (.O6(n201_ch1_9_p), .O5(n202_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n129_C2o0g_1), .I3(n132_C2o1g_0), .I4(n200_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u66 (.O6(n203_ch1_10_p), .O5(n204_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n133_C2o1g_1), .I3(n134_C2o1g_0), .I4(n202_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u67 (.O6(n205_ch1_11_p), .O5(n206_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n135_C2o1g_1), .I3(n136_C2o1g_0), .I4(n204_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u68 (.O6(n207_ch1_12_p), .O5(n208_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n137_C2o1g_1), .I3(n138_C2o1g_0), .I4(n206_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u69 (.O6(n209_ch1_13_p), .O5(n210_ch1_13_m),
    .I0(a[10]), .I1(b[3]), .I2(n139_C2o1g_1), .I3(n140_C2o1g_0), .I4(n208_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u70 (.O6(n211_ch1_14_p), .O5(n212_ch1_14_m),
    .I0(a[10]), .I1(b[4]), .I2(n141_C2o1g_1), .I3(n142_C2o1g_0), .I4(n210_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u71 (.O6(n213_ch1_15_p), .O5(n214_ch1_15_m),
    .I0(a[10]), .I1(b[5]), .I2(n143_C2o1g_1), .I3(n144_C2o1g_0), .I4(n212_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u72 (.O6(n215_ch1_16_p), .O5(n216_ch1_16_m),
    .I0(a[10]), .I1(b[6]), .I2(n116_sum0_16), .I3(n145_C2o1g_1), .I4(n214_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n217_ch1_17_p), .O5(n218_ch1_17_m),
    .I0(a[10]), .I1(b[7]), .I2(n9_R2x3_2), .I3(n118_sum0_17), .I4(n216_ch1_16_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n219_ch1_18_p), .O5(n220_ch1_18_m),
    .I0(a[10]), .I1(b[8]), .I2(n10_R2x3_3), .I3(n120_sum0_18), .I4(n218_ch1_17_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8777788880008000)) u75 (.O6(n221_ch1_19_p), .O5(n222_ch1_19_m),
    .I0(a[9]), .I1(b[10]), .I2(a[10]), .I3(b[9]), .I4(n220_ch1_18_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u76 (.O(n223_ch1_20_p),
    .I0(n222_ch1_19_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u77 (.O6(n256_C2o1g_0), .O5(n257_C2o1g_1),
    .I0(a[10]), .I1(b[11]), .I2(a[11]), .I3(b[10]), .I4(n126_sum0_21), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h7888788880008000)) u78 (.O6(n258_ch2_1_p), .O5(n259_ch2_1_m),
    .I0(a[0]), .I1(b[1]), .I2(a[1]), .I3(b[0]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h8778877880808080)) u79 (.O6(n260_ch2_2_p), .O5(n261_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n88_sum0_2), .I3(n259_ch2_1_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u80 (.O6(n262_ch2_3_p), .O5(n263_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n2_R2x3_0), .I3(n90_sum0_3), .I4(n261_ch2_2_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u81 (.O6(n264_ch2_4_p), .O5(n265_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n3_R2x3_1), .I3(n92_sum0_4), .I4(n263_ch2_3_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u82 (.O6(n266_ch2_5_p), .O5(n267_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n94_sum0_5), .I3(n224_sum1_5), .I4(n265_ch2_4_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u83 (.O6(n268_ch2_6_p), .O5(n269_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n169_sum1_6), .I3(n226_sum1_6), .I4(n267_ch2_5_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u84 (.O6(n270_ch2_7_p), .O5(n271_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n171_sum1_7), .I3(n228_sum1_7), .I4(n269_ch2_6_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u85 (.O6(n272_ch2_8_p), .O5(n273_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n173_sum1_8), .I3(n230_sum1_8), .I4(n271_ch2_7_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u86 (.O6(n274_ch2_9_p), .O5(n275_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n175_sum1_9), .I3(n232_sum1_9), .I4(n273_ch2_8_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u87 (.O6(n276_ch2_10_p), .O5(n277_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n177_sum1_10), .I3(n234_sum1_10), .I4(n275_ch2_9_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u88 (.O6(n278_ch2_11_p), .O5(n279_ch2_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n179_sum1_11), .I3(n236_sum1_11), .I4(n277_ch2_10_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u89 (.O6(n280_ch2_12_p), .O5(n281_ch2_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n181_sum1_12), .I3(n238_sum1_12), .I4(n279_ch2_11_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u90 (.O6(n282_ch2_13_p), .O5(n283_ch2_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n183_sum1_13), .I3(n240_sum1_13), .I4(n281_ch2_12_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u91 (.O6(n284_ch2_14_p), .O5(n285_ch2_14_m),
    .I0(a[11]), .I1(b[3]), .I2(n185_sum1_14), .I3(n242_sum1_14), .I4(n283_ch2_13_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u92 (.O6(n286_ch2_15_p), .O5(n287_ch2_15_m),
    .I0(a[11]), .I1(b[4]), .I2(n187_sum1_15), .I3(n244_sum1_15), .I4(n285_ch2_14_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u93 (.O6(n288_ch2_16_p), .O5(n289_ch2_16_m),
    .I0(a[11]), .I1(b[5]), .I2(n189_sum1_16), .I3(n246_sum1_16), .I4(n287_ch2_15_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u94 (.O6(n290_ch2_17_p), .O5(n291_ch2_17_m),
    .I0(a[11]), .I1(b[6]), .I2(n191_sum1_17), .I3(n248_sum1_17), .I4(n289_ch2_16_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u95 (.O6(n292_ch2_18_p), .O5(n293_ch2_18_m),
    .I0(a[11]), .I1(b[7]), .I2(n192_co1_17), .I3(n250_sum1_18), .I4(n291_ch2_17_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u96 (.O6(n294_ch2_19_p), .O5(n295_ch2_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n122_sum0_19), .I3(n252_sum1_19), .I4(n293_ch2_18_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u97 (.O6(n296_ch2_20_p), .O5(n297_ch2_20_m),
    .I0(a[11]), .I1(b[9]), .I2(n124_sum0_20), .I3(n254_sum1_20), .I4(n295_ch2_19_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h9696969688888888)) u98 (.O6(n298_ch2_21_p), .O5(n299_ch2_21_m),
    .I0(n255_co1_20), .I1(n256_C2o1g_0), .I2(n297_ch2_20_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u99 (.O6(n300_ch2_22_p), .O5(n301_ch2_22_m),
    .I0(a[11]), .I1(b[11]), .I2(n127_co0_21), .I3(n257_C2o1g_1), .I4(n299_ch2_21_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_12x12" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u100 (.O(n302_ch2_23_p),
    .I0(n301_ch2_22_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_8_7_0 (
    .CO({n40_co0_11,n38_co0_10,n36_co0_9,n34_co0_8}), .O({n39_sum0_11,n37_sum0_10,n35_sum0_9,n33_sum0_8}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n23_ch0_10_m,n21_ch0_9_m,n19_ch0_8_m,1'b0}), .S({n24_ch0_11_p,n22_ch0_10_p,n20_ch0_9_p,n18_ch0_8_p}));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_8_7_4 (
    .CO({n48_co0_15,n46_co0_14,n44_co0_13,n42_co0_12}), .O({n47_sum0_15,n45_sum0_14,n43_sum0_13,n41_sum0_12}),
    .CI(n40_co0_11), .CYINIT(1'b0), .DI({n31_ch0_14_m,n29_ch0_13_m,n27_ch0_12_m,n25_ch0_11_m}), .S({n32_ch0_15_p,n30_ch0_14_p,n28_ch0_13_p,n26_ch0_12_p}));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_2_19_0 (
    .CO({n95_co0_5,n93_co0_4,n91_co0_3,n89_co0_2}), .O({n94_sum0_5,n92_sum0_4,n90_sum0_3,n88_sum0_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n54_ch0_4_m,n52_ch0_3_m,n50_ch0_2_m,1'b0}), .S({n55_ch0_5_p,n53_ch0_4_p,n51_ch0_3_p,n49_ch0_2_p}));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_2_19_4 (
    .CO({n103_co0_9,n101_co0_8,n99_co0_7,n97_co0_6}), .O({n102_sum0_9,n100_sum0_8,n98_sum0_7,n96_sum0_6}),
    .CI(n95_co0_5), .CYINIT(1'b0), .DI({n62_ch0_8_m,n60_ch0_7_m,n58_ch0_6_m,n56_ch0_5_m}), .S({n63_ch0_9_p,n61_ch0_8_p,n59_ch0_7_p,n57_ch0_6_p}));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_2_19_8 (
    .CO({n111_co0_13,n109_co0_12,n107_co0_11,n105_co0_10}), .O({n110_sum0_13,n108_sum0_12,n106_sum0_11,n104_sum0_10}),
    .CI(n103_co0_9), .CYINIT(1'b0), .DI({n70_ch0_12_m,n68_ch0_11_m,n66_ch0_10_m,n64_ch0_9_m}), .S({n71_ch0_13_p,n69_ch0_12_p,n67_ch0_11_p,n65_ch0_10_p}));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_2_19_12 (
    .CO({n119_co0_17,n117_co0_16,n115_co0_15,n113_co0_14}), .O({n118_sum0_17,n116_sum0_16,n114_sum0_15,n112_sum0_14}),
    .CI(n111_co0_13), .CYINIT(1'b0), .DI({n78_ch0_16_m,n76_ch0_15_m,n74_ch0_14_m,n72_ch0_13_m}), .S({n79_ch0_17_p,n77_ch0_16_p,n75_ch0_15_p,n73_ch0_14_p}));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_0_2_19_16 (
    .CO({n127_co0_21,n125_co0_20,n123_co0_19,n121_co0_18}), .O({n126_sum0_21,n124_sum0_20,n122_sum0_19,n120_sum0_18}),
    .CI(n119_co0_17), .CYINIT(1'b0), .DI({n86_ch0_20_m,n84_ch0_19_m,n82_ch0_18_m,n80_ch0_17_m}), .S({n87_ch0_21_p,n85_ch0_20_p,n83_ch0_19_p,n81_ch0_18_p}));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_6_11_0 (
    .CO({n176_co1_9,n174_co1_8,n172_co1_7,n170_co1_6}), .O({n175_sum1_9,n173_sum1_8,n171_sum1_7,n169_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n151_ch1_8_m,n149_ch1_7_m,n147_ch1_6_m,1'b0}), .S({n152_ch1_9_p,n150_ch1_8_p,n148_ch1_7_p,n146_ch1_6_p}));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_6_11_4 (
    .CO({n184_co1_13,n182_co1_12,n180_co1_11,n178_co1_10}), .O({n183_sum1_13,n181_sum1_12,n179_sum1_11,n177_sum1_10}),
    .CI(n176_co1_9), .CYINIT(1'b0), .DI({n159_ch1_12_m,n157_ch1_11_m,n155_ch1_10_m,n153_ch1_9_m}), .S({n160_ch1_13_p,n158_ch1_12_p,n156_ch1_11_p,n154_ch1_10_p}));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_6_11_8 (
    .CO({n192_co1_17,n190_co1_16,n188_co1_15,n186_co1_14}), .O({n191_sum1_17,n189_sum1_16,n187_sum1_15,n185_sum1_14}),
    .CI(n184_co1_13), .CYINIT(1'b0), .DI({n167_ch1_16_m,n165_ch1_15_m,n163_ch1_14_m,n161_ch1_13_m}), .S({n168_ch1_17_p,n166_ch1_16_p,n164_ch1_15_p,n162_ch1_14_p}));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_5_15_0 (
    .CO({n231_co1_8,n229_co1_7,n227_co1_6,n225_co1_5}), .O({n230_sum1_8,n228_sum1_7,n226_sum1_6,n224_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n198_ch1_7_m,n196_ch1_6_m,n194_ch1_5_m,1'b0}), .S({n199_ch1_8_p,n197_ch1_7_p,n195_ch1_6_p,n193_ch1_5_p}));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_5_15_4 (
    .CO({n239_co1_12,n237_co1_11,n235_co1_10,n233_co1_9}), .O({n238_sum1_12,n236_sum1_11,n234_sum1_10,n232_sum1_9}),
    .CI(n231_co1_8), .CYINIT(1'b0), .DI({n206_ch1_11_m,n204_ch1_10_m,n202_ch1_9_m,n200_ch1_8_m}), .S({n207_ch1_12_p,n205_ch1_11_p,n203_ch1_10_p,n201_ch1_9_p}));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_5_15_8 (
    .CO({n247_co1_16,n245_co1_15,n243_co1_14,n241_co1_13}), .O({n246_sum1_16,n244_sum1_15,n242_sum1_14,n240_sum1_13}),
    .CI(n239_co1_12), .CYINIT(1'b0), .DI({n214_ch1_15_m,n212_ch1_14_m,n210_ch1_13_m,n208_ch1_12_m}), .S({n215_ch1_16_p,n213_ch1_15_p,n211_ch1_14_p,n209_ch1_13_p}));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_1_5_15_12 (
    .CO({n255_co1_20,n253_co1_19,n251_co1_18,n249_co1_17}), .O({n254_sum1_20,n252_sum1_19,n250_sum1_18,n248_sum1_17}),
    .CI(n247_co1_16), .CYINIT(1'b0), .DI({n222_ch1_19_m,n220_ch1_18_m,n218_ch1_17_m,n216_ch1_16_m}), .S({n223_ch1_20_p,n221_ch1_19_p,n219_ch1_18_p,n217_ch1_17_p}));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_0 (
    .CO({n310_co2_4,n308_co2_3,n306_co2_2,n304_co2_1}), .O({n309_sum2_4,n307_sum2_3,n305_sum2_2,n303_sum2_1}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n263_ch2_3_m,n261_ch2_2_m,n259_ch2_1_m,1'b0}), .S({n264_ch2_4_p,n262_ch2_3_p,n260_ch2_2_p,n258_ch2_1_p}));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_4 (
    .CO({n318_co2_8,n316_co2_7,n314_co2_6,n312_co2_5}), .O({n317_sum2_8,n315_sum2_7,n313_sum2_6,n311_sum2_5}),
    .CI(n310_co2_4), .CYINIT(1'b0), .DI({n271_ch2_7_m,n269_ch2_6_m,n267_ch2_5_m,n265_ch2_4_m}), .S({n272_ch2_8_p,n270_ch2_7_p,n268_ch2_6_p,n266_ch2_5_p}));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_8 (
    .CO({n326_co2_12,n324_co2_11,n322_co2_10,n320_co2_9}), .O({n325_sum2_12,n323_sum2_11,n321_sum2_10,n319_sum2_9}),
    .CI(n318_co2_8), .CYINIT(1'b0), .DI({n279_ch2_11_m,n277_ch2_10_m,n275_ch2_9_m,n273_ch2_8_m}), .S({n280_ch2_12_p,n278_ch2_11_p,n276_ch2_10_p,n274_ch2_9_p}));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_12 (
    .CO({n334_co2_16,n332_co2_15,n330_co2_14,n328_co2_13}), .O({n333_sum2_16,n331_sum2_15,n329_sum2_14,n327_sum2_13}),
    .CI(n326_co2_12), .CYINIT(1'b0), .DI({n287_ch2_15_m,n285_ch2_14_m,n283_ch2_13_m,n281_ch2_12_m}), .S({n288_ch2_16_p,n286_ch2_15_p,n284_ch2_14_p,n282_ch2_13_p}));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_16 (
    .CO({n342_co2_20,n340_co2_19,n338_co2_18,n336_co2_17}), .O({n341_sum2_20,n339_sum2_19,n337_sum2_18,n335_sum2_17}),
    .CI(n334_co2_16), .CYINIT(1'b0), .DI({n295_ch2_19_m,n293_ch2_18_m,n291_ch2_17_m,n289_ch2_16_m}), .S({n296_ch2_20_p,n294_ch2_19_p,n292_ch2_18_p,n290_ch2_17_p}));
  wire cy_2_1_22_20_pad_o3, cy_2_1_22_20_pad_c3;
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_12x12" *) CARRY4 cy_2_1_22_20 (
    .CO({cy_2_1_22_20_pad_c3,n348_co2_23,n346_co2_22,n344_co2_21}), .O({cy_2_1_22_20_pad_o3,n347_sum2_23,n345_sum2_22,n343_sum2_21}),
    .CI(n342_co2_20), .CYINIT(1'b0), .DI({1'b0,n301_ch2_22_m,n299_ch2_21_m,n297_ch2_20_m}), .S({n1_R1x1_0,n302_ch2_23_p,n300_ch2_22_p,n298_ch2_21_p}));
  assign r[0] = n1_R1x1_0;
  assign r[1] = n303_sum2_1;
  assign r[2] = n305_sum2_2;
  assign r[3] = n307_sum2_3;
  assign r[4] = n309_sum2_4;
  assign r[5] = n311_sum2_5;
  assign r[6] = n313_sum2_6;
  assign r[7] = n315_sum2_7;
  assign r[8] = n317_sum2_8;
  assign r[9] = n319_sum2_9;
  assign r[10] = n321_sum2_10;
  assign r[11] = n323_sum2_11;
  assign r[12] = n325_sum2_12;
  assign r[13] = n327_sum2_13;
  assign r[14] = n329_sum2_14;
  assign r[15] = n331_sum2_15;
  assign r[16] = n333_sum2_16;
  assign r[17] = n335_sum2_17;
  assign r[18] = n337_sum2_18;
  assign r[19] = n339_sum2_19;
  assign r[20] = n341_sum2_20;
  assign r[21] = n343_sum2_21;
  assign r[22] = n345_sum2_22;
  assign r[23] = n347_sum2_23;
endmodule
