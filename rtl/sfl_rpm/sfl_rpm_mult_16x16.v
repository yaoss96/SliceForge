// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 181 LUT sites, 30 CARRY4
module sfl_rpm_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R2x1_0;
  wire n6_R2x1_1;
  wire n7_R2x2_0;
  wire n8_R2x2_1;
  wire n9_R2x2_2;
  wire n10_R2x2_3;
  wire n11_R2x3_0;
  wire n12_R2x3_1;
  wire n13_R2x3_2;
  wire n14_R2x3_3;
  wire n15_R2x3_4;
  wire n16_R3x3_0;
  wire n17_R3x3_1;
  wire n18_R3x3_2;
  wire n19_R3x3_3;
  wire n20_R3x3_4;
  wire n21_R3x3_5;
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
  wire n58_ch0_4_p;
  wire n59_ch0_4_m;
  wire n60_ch0_5_p;
  wire n61_ch0_5_m;
  wire n62_ch0_6_p;
  wire n63_ch0_6_m;
  wire n64_ch0_7_p;
  wire n65_ch0_7_m;
  wire n66_ch0_8_p;
  wire n67_ch0_8_m;
  wire n68_ch0_9_p;
  wire n69_ch0_9_m;
  wire n70_ch0_10_p;
  wire n71_ch0_10_m;
  wire n72_ch0_11_p;
  wire n73_ch0_11_m;
  wire n74_ch0_12_p;
  wire n75_ch0_12_m;
  wire n76_ch0_13_p;
  wire n77_ch0_13_m;
  wire n78_ch0_14_p;
  wire n79_ch0_14_m;
  wire n80_ch0_15_p;
  wire n81_ch0_15_m;
  wire n82_ch0_16_p;
  wire n83_ch0_16_m;
  wire n84_ch0_17_p;
  wire n85_ch0_17_m;
  wire n86_ch0_18_p;
  wire n87_ch0_18_m;
  wire n88_ch0_19_p;
  wire n89_ch0_19_m;
  wire n90_ch0_20_p;
  wire n91_ch0_20_m;
  wire n92_ch0_21_p;
  wire n93_ch0_21_m;
  wire n94_ch0_22_p;
  wire n95_ch0_22_m;
  wire n96_ch0_23_p;
  wire n137_ch0_5_p;
  wire n138_ch0_5_m;
  wire n139_ch0_6_p;
  wire n140_ch0_6_m;
  wire n141_ch0_7_p;
  wire n142_ch0_7_m;
  wire n143_ch0_8_p;
  wire n144_ch0_8_m;
  wire n145_ch0_9_p;
  wire n146_ch0_9_m;
  wire n147_ch0_10_p;
  wire n148_ch0_10_m;
  wire n149_ch0_11_p;
  wire n150_ch0_11_m;
  wire n151_ch0_12_p;
  wire n152_ch0_12_m;
  wire n153_ch0_13_p;
  wire n154_ch0_13_m;
  wire n155_ch0_14_p;
  wire n156_ch0_14_m;
  wire n157_ch0_15_p;
  wire n158_ch0_15_m;
  wire n159_ch0_16_p;
  wire n160_ch0_16_m;
  wire n161_ch0_17_p;
  wire n162_ch0_17_m;
  wire n163_ch0_18_p;
  wire n164_ch0_18_m;
  wire n165_ch0_19_p;
  wire n166_ch0_19_m;
  wire n167_ch0_20_p;
  wire n168_ch0_20_m;
  wire n169_ch0_21_p;
  wire n170_ch0_21_m;
  wire n171_ch0_22_p;
  wire n172_ch0_22_m;
  wire n173_ch0_23_p;
  wire n174_ch0_23_m;
  wire n175_ch0_24_p;
  wire n176_ch0_24_m;
  wire n177_ch0_25_p;
  wire n178_ch0_25_m;
  wire n179_ch0_26_p;
  wire n180_ch0_26_m;
  wire n181_ch0_27_p;
  wire n182_ch0_27_m;
  wire n183_ch0_28_p;
  wire n232_C2o0g_0;
  wire n233_C2o0g_1;
  wire n234_C2o1g_0;
  wire n235_C2o1g_1;
  wire n236_C2o1g_0;
  wire n237_C2o1g_1;
  wire n238_C2o1g_0;
  wire n239_C2o1g_1;
  wire n240_C2o1g_0;
  wire n241_C2o1g_1;
  wire n242_C2o1g_0;
  wire n243_C2o1g_1;
  wire n244_C2o1g_0;
  wire n245_C2o1g_1;
  wire n246_C2o1g_0;
  wire n247_C2o1g_1;
  wire n248_C2o1g_0;
  wire n249_C2o1g_1;
  wire n250_C2o1g_0;
  wire n251_C2o1g_1;
  wire n252_C2o1g_0;
  wire n253_C2o1g_1;
  wire n254_C2o1g_0;
  wire n255_C2o1g_1;
  wire n256_C2o1g_0;
  wire n257_C2o1g_1;
  wire n258_C2o1g_0;
  wire n259_C2o1g_1;
  wire n260_C2o1g_0;
  wire n261_C2o1g_1;
  wire n262_C2o1g_0;
  wire n263_C2o1g_1;
  wire n264_C2o1g_0;
  wire n265_C2o1g_1;
  wire n266_ch1_6_p;
  wire n267_ch1_6_m;
  wire n268_ch1_7_p;
  wire n269_ch1_7_m;
  wire n270_ch1_8_p;
  wire n271_ch1_8_m;
  wire n272_ch1_9_p;
  wire n273_ch1_9_m;
  wire n274_ch1_10_p;
  wire n275_ch1_10_m;
  wire n276_ch1_11_p;
  wire n277_ch1_11_m;
  wire n278_ch1_12_p;
  wire n279_ch1_12_m;
  wire n280_ch1_13_p;
  wire n281_ch1_13_m;
  wire n282_ch1_14_p;
  wire n283_ch1_14_m;
  wire n284_ch1_15_p;
  wire n285_ch1_15_m;
  wire n286_ch1_16_p;
  wire n287_ch1_16_m;
  wire n288_ch1_17_p;
  wire n289_ch1_17_m;
  wire n290_ch1_18_p;
  wire n291_ch1_18_m;
  wire n292_ch1_19_p;
  wire n293_ch1_19_m;
  wire n294_ch1_20_p;
  wire n295_ch1_20_m;
  wire n296_ch1_21_p;
  wire n297_ch1_21_m;
  wire n298_ch1_22_p;
  wire n299_ch1_22_m;
  wire n300_ch1_23_p;
  wire n301_ch1_23_m;
  wire n302_ch1_24_p;
  wire n303_ch1_24_m;
  wire n304_ch1_25_p;
  wire n345_ch1_6_p;
  wire n346_ch1_6_m;
  wire n347_ch1_7_p;
  wire n348_ch1_7_m;
  wire n349_ch1_8_p;
  wire n350_ch1_8_m;
  wire n351_ch1_9_p;
  wire n352_ch1_9_m;
  wire n353_ch1_10_p;
  wire n354_ch1_10_m;
  wire n355_ch1_11_p;
  wire n356_ch1_11_m;
  wire n357_ch1_12_p;
  wire n358_ch1_12_m;
  wire n359_ch1_13_p;
  wire n360_ch1_13_m;
  wire n361_ch1_14_p;
  wire n362_ch1_14_m;
  wire n363_ch1_15_p;
  wire n364_ch1_15_m;
  wire n365_ch1_16_p;
  wire n366_ch1_16_m;
  wire n367_ch1_17_p;
  wire n368_ch1_17_m;
  wire n369_ch1_18_p;
  wire n370_ch1_18_m;
  wire n371_ch1_19_p;
  wire n372_ch1_19_m;
  wire n373_ch1_20_p;
  wire n374_ch1_20_m;
  wire n375_ch1_21_p;
  wire n376_ch1_21_m;
  wire n377_ch1_22_p;
  wire n378_ch1_22_m;
  wire n379_ch1_23_p;
  wire n380_ch1_23_m;
  wire n381_ch1_24_p;
  wire n382_ch1_24_m;
  wire n383_ch1_25_p;
  wire n384_ch1_25_m;
  wire n385_ch1_26_p;
  wire n386_ch1_26_m;
  wire n387_ch1_27_p;
  wire n388_ch1_27_m;
  wire n389_ch1_28_p;
  wire n390_ch1_28_m;
  wire n391_ch1_29_p;
  wire n440_C2o1g_0;
  wire n441_C2o1g_1;
  wire n442_C2o1g_0;
  wire n443_C2o1g_1;
  wire n444_C2o1g_0;
  wire n445_C2o1g_1;
  wire n446_ch2_2_p;
  wire n447_ch2_2_m;
  wire n448_ch2_3_p;
  wire n449_ch2_3_m;
  wire n450_ch2_4_p;
  wire n451_ch2_4_m;
  wire n452_ch2_5_p;
  wire n453_ch2_5_m;
  wire n454_ch2_6_p;
  wire n455_ch2_6_m;
  wire n456_ch2_7_p;
  wire n457_ch2_7_m;
  wire n458_ch2_8_p;
  wire n459_ch2_8_m;
  wire n460_ch2_9_p;
  wire n461_ch2_9_m;
  wire n462_ch2_10_p;
  wire n463_ch2_10_m;
  wire n464_ch2_11_p;
  wire n465_ch2_11_m;
  wire n466_ch2_12_p;
  wire n467_ch2_12_m;
  wire n468_ch2_13_p;
  wire n469_ch2_13_m;
  wire n470_ch2_14_p;
  wire n471_ch2_14_m;
  wire n472_ch2_15_p;
  wire n473_ch2_15_m;
  wire n474_ch2_16_p;
  wire n475_ch2_16_m;
  wire n476_ch2_17_p;
  wire n477_ch2_17_m;
  wire n478_ch2_18_p;
  wire n479_ch2_18_m;
  wire n480_ch2_19_p;
  wire n481_ch2_19_m;
  wire n482_ch2_20_p;
  wire n483_ch2_20_m;
  wire n484_ch2_21_p;
  wire n485_ch2_21_m;
  wire n486_ch2_22_p;
  wire n487_ch2_22_m;
  wire n488_ch2_23_p;
  wire n489_ch2_23_m;
  wire n490_ch2_24_p;
  wire n491_ch2_24_m;
  wire n492_ch2_25_p;
  wire n493_ch2_25_m;
  wire n494_ch2_26_p;
  wire n495_ch2_26_m;
  wire n496_ch2_27_p;
  wire n497_ch2_27_m;
  wire n498_ch2_28_p;
  wire n499_ch2_28_m;
  wire n500_ch2_29_p;
  wire n501_ch2_29_m;
  wire n502_ch2_30_p;
  wire n503_ch2_30_m;
  wire n504_ch2_31_p;
  wire n97_sum0_4;
  wire n98_co0_4;
  wire n99_sum0_5;
  wire n100_co0_5;
  wire n101_sum0_6;
  wire n102_co0_6;
  wire n103_sum0_7;
  wire n104_co0_7;
  wire n105_sum0_8;
  wire n106_co0_8;
  wire n107_sum0_9;
  wire n108_co0_9;
  wire n109_sum0_10;
  wire n110_co0_10;
  wire n111_sum0_11;
  wire n112_co0_11;
  wire n113_sum0_12;
  wire n114_co0_12;
  wire n115_sum0_13;
  wire n116_co0_13;
  wire n117_sum0_14;
  wire n118_co0_14;
  wire n119_sum0_15;
  wire n120_co0_15;
  wire n121_sum0_16;
  wire n122_co0_16;
  wire n123_sum0_17;
  wire n124_co0_17;
  wire n125_sum0_18;
  wire n126_co0_18;
  wire n127_sum0_19;
  wire n128_co0_19;
  wire n129_sum0_20;
  wire n130_co0_20;
  wire n131_sum0_21;
  wire n132_co0_21;
  wire n133_sum0_22;
  wire n134_co0_22;
  wire n135_sum0_23;
  wire n136_co0_23;
  wire n184_sum0_5;
  wire n185_co0_5;
  wire n186_sum0_6;
  wire n187_co0_6;
  wire n188_sum0_7;
  wire n189_co0_7;
  wire n190_sum0_8;
  wire n191_co0_8;
  wire n192_sum0_9;
  wire n193_co0_9;
  wire n194_sum0_10;
  wire n195_co0_10;
  wire n196_sum0_11;
  wire n197_co0_11;
  wire n198_sum0_12;
  wire n199_co0_12;
  wire n200_sum0_13;
  wire n201_co0_13;
  wire n202_sum0_14;
  wire n203_co0_14;
  wire n204_sum0_15;
  wire n205_co0_15;
  wire n206_sum0_16;
  wire n207_co0_16;
  wire n208_sum0_17;
  wire n209_co0_17;
  wire n210_sum0_18;
  wire n211_co0_18;
  wire n212_sum0_19;
  wire n213_co0_19;
  wire n214_sum0_20;
  wire n215_co0_20;
  wire n216_sum0_21;
  wire n217_co0_21;
  wire n218_sum0_22;
  wire n219_co0_22;
  wire n220_sum0_23;
  wire n221_co0_23;
  wire n222_sum0_24;
  wire n223_co0_24;
  wire n224_sum0_25;
  wire n225_co0_25;
  wire n226_sum0_26;
  wire n227_co0_26;
  wire n228_sum0_27;
  wire n229_co0_27;
  wire n230_sum0_28;
  wire n231_co0_28;
  wire n305_sum1_6;
  wire n306_co1_6;
  wire n307_sum1_7;
  wire n308_co1_7;
  wire n309_sum1_8;
  wire n310_co1_8;
  wire n311_sum1_9;
  wire n312_co1_9;
  wire n313_sum1_10;
  wire n314_co1_10;
  wire n315_sum1_11;
  wire n316_co1_11;
  wire n317_sum1_12;
  wire n318_co1_12;
  wire n319_sum1_13;
  wire n320_co1_13;
  wire n321_sum1_14;
  wire n322_co1_14;
  wire n323_sum1_15;
  wire n324_co1_15;
  wire n325_sum1_16;
  wire n326_co1_16;
  wire n327_sum1_17;
  wire n328_co1_17;
  wire n329_sum1_18;
  wire n330_co1_18;
  wire n331_sum1_19;
  wire n332_co1_19;
  wire n333_sum1_20;
  wire n334_co1_20;
  wire n335_sum1_21;
  wire n336_co1_21;
  wire n337_sum1_22;
  wire n338_co1_22;
  wire n339_sum1_23;
  wire n340_co1_23;
  wire n341_sum1_24;
  wire n342_co1_24;
  wire n343_sum1_25;
  wire n344_co1_25;
  wire n392_sum1_6;
  wire n393_co1_6;
  wire n394_sum1_7;
  wire n395_co1_7;
  wire n396_sum1_8;
  wire n397_co1_8;
  wire n398_sum1_9;
  wire n399_co1_9;
  wire n400_sum1_10;
  wire n401_co1_10;
  wire n402_sum1_11;
  wire n403_co1_11;
  wire n404_sum1_12;
  wire n405_co1_12;
  wire n406_sum1_13;
  wire n407_co1_13;
  wire n408_sum1_14;
  wire n409_co1_14;
  wire n410_sum1_15;
  wire n411_co1_15;
  wire n412_sum1_16;
  wire n413_co1_16;
  wire n414_sum1_17;
  wire n415_co1_17;
  wire n416_sum1_18;
  wire n417_co1_18;
  wire n418_sum1_19;
  wire n419_co1_19;
  wire n420_sum1_20;
  wire n421_co1_20;
  wire n422_sum1_21;
  wire n423_co1_21;
  wire n424_sum1_22;
  wire n425_co1_22;
  wire n426_sum1_23;
  wire n427_co1_23;
  wire n428_sum1_24;
  wire n429_co1_24;
  wire n430_sum1_25;
  wire n431_co1_25;
  wire n432_sum1_26;
  wire n433_co1_26;
  wire n434_sum1_27;
  wire n435_co1_27;
  wire n436_sum1_28;
  wire n437_co1_28;
  wire n438_sum1_29;
  wire n439_co1_29;
  wire n505_sum2_2;
  wire n506_co2_2;
  wire n507_sum2_3;
  wire n508_co2_3;
  wire n509_sum2_4;
  wire n510_co2_4;
  wire n511_sum2_5;
  wire n512_co2_5;
  wire n513_sum2_6;
  wire n514_co2_6;
  wire n515_sum2_7;
  wire n516_co2_7;
  wire n517_sum2_8;
  wire n518_co2_8;
  wire n519_sum2_9;
  wire n520_co2_9;
  wire n521_sum2_10;
  wire n522_co2_10;
  wire n523_sum2_11;
  wire n524_co2_11;
  wire n525_sum2_12;
  wire n526_co2_12;
  wire n527_sum2_13;
  wire n528_co2_13;
  wire n529_sum2_14;
  wire n530_co2_14;
  wire n531_sum2_15;
  wire n532_co2_15;
  wire n533_sum2_16;
  wire n534_co2_16;
  wire n535_sum2_17;
  wire n536_co2_17;
  wire n537_sum2_18;
  wire n538_co2_18;
  wire n539_sum2_19;
  wire n540_co2_19;
  wire n541_sum2_20;
  wire n542_co2_20;
  wire n543_sum2_21;
  wire n544_co2_21;
  wire n545_sum2_22;
  wire n546_co2_22;
  wire n547_sum2_23;
  wire n548_co2_23;
  wire n549_sum2_24;
  wire n550_co2_24;
  wire n551_sum2_25;
  wire n552_co2_25;
  wire n553_sum2_26;
  wire n554_co2_26;
  wire n555_sum2_27;
  wire n556_co2_27;
  wire n557_sum2_28;
  wire n558_co2_28;
  wire n559_sum2_29;
  wire n560_co2_29;
  wire n561_sum2_30;
  wire n562_co2_30;
  wire n563_sum2_31;
  wire n564_co2_31;
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[0]), .I1(b[2]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[5]), .I1(a[6]), .I2(b[15]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n5_R2x1_0), .O5(n6_R2x1_1),
    .I0(a[12]), .I1(a[13]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u3 (.O6(n7_R2x2_0), .O5(n8_R2x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u4 (.O6(n9_R2x2_2), .O5(n10_R2x2_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u5 (.O6(n11_R2x3_0), .O5(n12_R2x3_1),
    .I0(a[14]), .I1(a[15]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u6 (.O6(n13_R2x3_2), .O5(n14_R2x3_3),
    .I0(a[14]), .I1(a[15]), .I2(b[9]), .I3(b[10]), .I4(b[11]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u7 (.O(n15_R2x3_4),
    .I0(a[14]), .I1(a[15]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u8 (.O6(n16_R3x3_0), .O5(n17_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u9 (.O(n18_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u10 (.O(n19_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u11 (.O(n20_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u12 (.O(n21_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u13 (.O6(n22_R3x3_0), .O5(n23_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u14 (.O(n24_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u15 (.O(n25_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u16 (.O(n26_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u17 (.O(n27_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u18 (.O6(n28_R3x3_0), .O5(n29_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u19 (.O(n30_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u20 (.O(n31_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u21 (.O(n32_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u22 (.O(n33_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u23 (.O6(n34_R3x3_0), .O5(n35_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u24 (.O(n36_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u25 (.O(n37_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u26 (.O(n38_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u27 (.O(n39_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u28 (.O6(n40_R3x3_0), .O5(n41_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u29 (.O(n42_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u30 (.O(n43_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u31 (.O(n44_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u32 (.O(n45_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u33 (.O6(n46_R3x3_0), .O5(n47_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u34 (.O(n48_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u35 (.O(n49_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u36 (.O(n50_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u37 (.O(n51_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u38 (.O6(n52_R3x3_0), .O5(n53_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u39 (.O(n54_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u40 (.O(n55_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u41 (.O(n56_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u42 (.O(n57_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u43 (.O6(n58_ch0_4_p), .O5(n59_ch0_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u44 (.O6(n60_ch0_5_p), .O5(n61_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n59_ch0_4_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u45 (.O6(n62_ch0_6_p), .O5(n63_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n61_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u46 (.O6(n64_ch0_7_p), .O5(n65_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n63_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u47 (.O6(n66_ch0_8_p), .O5(n67_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(n65_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u48 (.O6(n68_ch0_9_p), .O5(n69_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n67_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u49 (.O6(n70_ch0_10_p), .O5(n71_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n69_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u50 (.O6(n72_ch0_11_p), .O5(n73_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n71_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u51 (.O6(n74_ch0_12_p), .O5(n75_ch0_12_m),
    .I0(a[0]), .I1(b[12]), .I2(a[1]), .I3(b[11]), .I4(n73_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u52 (.O6(n76_ch0_13_p), .O5(n77_ch0_13_m),
    .I0(a[0]), .I1(b[13]), .I2(n24_R3x3_2), .I3(n32_R3x3_4), .I4(n75_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u53 (.O6(n78_ch0_14_p), .O5(n79_ch0_14_m),
    .I0(a[0]), .I1(b[14]), .I2(n16_R3x3_0), .I3(n25_R3x3_3), .I4(n77_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u54 (.O6(n80_ch0_15_p), .O5(n81_ch0_15_m),
    .I0(a[0]), .I1(b[15]), .I2(n17_R3x3_1), .I3(n26_R3x3_4), .I4(n79_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u55 (.O6(n82_ch0_16_p), .O5(n83_ch0_16_m),
    .I0(a[4]), .I1(b[12]), .I2(n18_R3x3_2), .I3(n27_R3x3_5), .I4(n81_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u56 (.O6(n84_ch0_17_p), .O5(n85_ch0_17_m),
    .I0(a[4]), .I1(b[13]), .I2(n19_R3x3_3), .I3(n38_R3x3_4), .I4(n83_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u57 (.O6(n86_ch0_18_p), .O5(n87_ch0_18_m),
    .I0(a[4]), .I1(b[14]), .I2(n5_R2x1_0), .I3(n20_R3x3_4), .I4(n85_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u58 (.O6(n88_ch0_19_p), .O5(n89_ch0_19_m),
    .I0(a[4]), .I1(b[15]), .I2(n6_R2x1_1), .I3(n21_R3x3_5), .I4(n87_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u59 (.O6(n90_ch0_20_p), .O5(n91_ch0_20_m),
    .I0(a[6]), .I1(b[14]), .I2(a[7]), .I3(b[13]), .I4(n89_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u60 (.O6(n92_ch0_21_p), .O5(n93_ch0_21_m),
    .I0(a[7]), .I1(b[14]), .I2(a[8]), .I3(b[13]), .I4(n91_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u61 (.O6(n94_ch0_22_p), .O5(n95_ch0_22_m),
    .I0(a[7]), .I1(b[15]), .I2(a[8]), .I3(b[14]), .I4(n93_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u62 (.O(n96_ch0_23_p),
    .I0(n95_ch0_22_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u63 (.O6(n137_ch0_5_p), .O5(n138_ch0_5_m),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u64 (.O6(n139_ch0_6_p), .O5(n140_ch0_6_m),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(n138_ch0_5_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u65 (.O6(n141_ch0_7_p), .O5(n142_ch0_7_m),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n140_ch0_6_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u66 (.O6(n143_ch0_8_p), .O5(n144_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n142_ch0_7_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u67 (.O6(n145_ch0_9_p), .O5(n146_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n144_ch0_8_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u68 (.O6(n147_ch0_10_p), .O5(n148_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n146_ch0_9_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u69 (.O6(n149_ch0_11_p), .O5(n150_ch0_11_m),
    .I0(a[3]), .I1(b[8]), .I2(n22_R3x3_0), .I3(n148_ch0_10_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u70 (.O6(n151_ch0_12_p), .O5(n152_ch0_12_m),
    .I0(a[4]), .I1(b[8]), .I2(n23_R3x3_1), .I3(n31_R3x3_3), .I4(n150_ch0_11_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u71 (.O6(n153_ch0_13_p), .O5(n154_ch0_13_m),
    .I0(a[1]), .I1(b[12]), .I2(n34_R3x3_0), .I3(n152_ch0_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u72 (.O6(n155_ch0_14_p), .O5(n156_ch0_14_m),
    .I0(a[2]), .I1(b[12]), .I2(n33_R3x3_5), .I3(n35_R3x3_1), .I4(n154_ch0_13_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n157_ch0_15_p), .O5(n158_ch0_15_m),
    .I0(a[3]), .I1(b[12]), .I2(n36_R3x3_2), .I3(n49_R3x3_3), .I4(n156_ch0_14_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n159_ch0_16_p), .O5(n160_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(n37_R3x3_3), .I3(n50_R3x3_4), .I4(n158_ch0_15_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u75 (.O6(n161_ch0_17_p), .O5(n162_ch0_17_m),
    .I0(a[5]), .I1(b[12]), .I2(n40_R3x3_0), .I3(n51_R3x3_5), .I4(n160_ch0_16_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u76 (.O6(n163_ch0_18_p), .O5(n164_ch0_18_m),
    .I0(a[5]), .I1(b[13]), .I2(n39_R3x3_5), .I3(n41_R3x3_1), .I4(n162_ch0_17_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u77 (.O6(n165_ch0_19_p), .O5(n166_ch0_19_m),
    .I0(a[5]), .I1(b[14]), .I2(n42_R3x3_2), .I3(n164_ch0_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u78 (.O6(n167_ch0_20_p), .O5(n168_ch0_20_m),
    .I0(a[10]), .I1(b[10]), .I2(n3_R2x1_0), .I3(n43_R3x3_3), .I4(n166_ch0_19_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u79 (.O6(n169_ch0_21_p), .O5(n170_ch0_21_m),
    .I0(a[10]), .I1(b[11]), .I2(n4_R2x1_1), .I3(n168_ch0_20_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u80 (.O6(n171_ch0_22_p), .O5(n172_ch0_22_m),
    .I0(a[9]), .I1(b[13]), .I2(a[10]), .I3(b[12]), .I4(n170_ch0_21_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u81 (.O6(n173_ch0_23_p), .O5(n174_ch0_23_m),
    .I0(a[8]), .I1(b[15]), .I2(a[9]), .I3(b[14]), .I4(n172_ch0_22_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u82 (.O6(n175_ch0_24_p), .O5(n176_ch0_24_m),
    .I0(a[9]), .I1(b[15]), .I2(a[10]), .I3(b[14]), .I4(n174_ch0_23_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u83 (.O6(n177_ch0_25_p), .O5(n178_ch0_25_m),
    .I0(a[10]), .I1(b[15]), .I2(a[11]), .I3(b[14]), .I4(n176_ch0_24_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u84 (.O6(n179_ch0_26_p), .O5(n180_ch0_26_m),
    .I0(a[11]), .I1(b[15]), .I2(a[12]), .I3(b[14]), .I4(n178_ch0_25_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u85 (.O6(n181_ch0_27_p), .O5(n182_ch0_27_m),
    .I0(a[12]), .I1(b[15]), .I2(a[13]), .I3(b[14]), .I4(n180_ch0_26_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u86 (.O(n183_ch0_28_p),
    .I0(n182_ch0_27_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u87 (.O6(n232_C2o0g_0), .O5(n233_C2o0g_1),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u88 (.O6(n234_C2o1g_0), .O5(n235_C2o1g_1),
    .I0(a[1]), .I1(b[2]), .I2(a[2]), .I3(b[1]), .I4(n2_R1x2_1), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u89 (.O6(n236_C2o1g_0), .O5(n237_C2o1g_1),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n28_R3x3_0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u90 (.O6(n238_C2o1g_0), .O5(n239_C2o1g_1),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n29_R3x3_1), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u91 (.O6(n240_C2o1g_0), .O5(n241_C2o1g_1),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n30_R3x3_2), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u92 (.O6(n242_C2o1g_0), .O5(n243_C2o1g_1),
    .I0(a[5]), .I1(b[7]), .I2(a[6]), .I3(b[6]), .I4(n46_R3x3_0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u93 (.O6(n244_C2o1g_0), .O5(n245_C2o1g_1),
    .I0(a[5]), .I1(b[8]), .I2(a[7]), .I3(b[6]), .I4(n47_R3x3_1), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u94 (.O6(n246_C2o1g_0), .O5(n247_C2o1g_1),
    .I0(a[5]), .I1(b[9]), .I2(a[8]), .I3(b[6]), .I4(n48_R3x3_2), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u95 (.O6(n248_C2o1g_0), .O5(n249_C2o1g_1),
    .I0(a[5]), .I1(b[10]), .I2(a[9]), .I3(b[6]), .I4(n52_R3x3_0), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u96 (.O6(n250_C2o1g_0), .O5(n251_C2o1g_1),
    .I0(a[6]), .I1(b[10]), .I2(a[9]), .I3(b[7]), .I4(n53_R3x3_1), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u97 (.O6(n252_C2o1g_0), .O5(n253_C2o1g_1),
    .I0(a[6]), .I1(b[11]), .I2(a[9]), .I3(b[8]), .I4(n54_R3x3_2), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u98 (.O6(n254_C2o1g_0), .O5(n255_C2o1g_1),
    .I0(a[6]), .I1(b[12]), .I2(a[9]), .I3(b[9]), .I4(n55_R3x3_3), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u99 (.O6(n256_C2o1g_0), .O5(n257_C2o1g_1),
    .I0(a[6]), .I1(b[13]), .I2(a[10]), .I3(b[9]), .I4(n56_R3x3_4), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u100 (.O6(n258_C2o1g_0), .O5(n259_C2o1g_1),
    .I0(a[11]), .I1(b[9]), .I2(a[12]), .I3(b[8]), .I4(n57_R3x3_5), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u101 (.O6(n260_C2o1g_0), .O5(n261_C2o1g_1),
    .I0(a[11]), .I1(b[10]), .I2(a[12]), .I3(b[9]), .I4(n44_R3x3_4), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u102 (.O6(n262_C2o1g_0), .O5(n263_C2o1g_1),
    .I0(a[11]), .I1(b[11]), .I2(a[12]), .I3(b[10]), .I4(n45_R3x3_5), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u103 (.O6(n264_C2o1g_0), .O5(n265_C2o1g_1),
    .I0(a[10]), .I1(b[13]), .I2(a[11]), .I3(b[12]), .I4(n11_R2x3_0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u104 (.O6(n266_ch1_6_p), .O5(n267_ch1_6_m),
    .I0(a[4]), .I1(b[2]), .I2(a[5]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u105 (.O6(n268_ch1_7_p), .O5(n269_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n267_ch1_6_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u106 (.O6(n270_ch1_8_p), .O5(n271_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n105_sum0_8), .I3(n190_sum0_8), .I4(n269_ch1_7_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u107 (.O6(n272_ch1_9_p), .O5(n273_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n107_sum0_9), .I3(n192_sum0_9), .I4(n271_ch1_8_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u108 (.O6(n274_ch1_10_p), .O5(n275_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n109_sum0_10), .I3(n194_sum0_10), .I4(n273_ch1_9_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u109 (.O6(n276_ch1_11_p), .O5(n277_ch1_11_m),
    .I0(a[9]), .I1(b[2]), .I2(n111_sum0_11), .I3(n196_sum0_11), .I4(n275_ch1_10_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u110 (.O6(n278_ch1_12_p), .O5(n279_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n113_sum0_12), .I3(n198_sum0_12), .I4(n277_ch1_11_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u111 (.O6(n280_ch1_13_p), .O5(n281_ch1_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n115_sum0_13), .I3(n200_sum0_13), .I4(n279_ch1_12_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u112 (.O6(n282_ch1_14_p), .O5(n283_ch1_14_m),
    .I0(a[12]), .I1(b[2]), .I2(n117_sum0_14), .I3(n202_sum0_14), .I4(n281_ch1_13_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u113 (.O6(n284_ch1_15_p), .O5(n285_ch1_15_m),
    .I0(a[13]), .I1(b[2]), .I2(n119_sum0_15), .I3(n204_sum0_15), .I4(n283_ch1_14_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u114 (.O6(n286_ch1_16_p), .O5(n287_ch1_16_m),
    .I0(a[10]), .I1(b[6]), .I2(n121_sum0_16), .I3(n206_sum0_16), .I4(n285_ch1_15_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u115 (.O6(n288_ch1_17_p), .O5(n289_ch1_17_m),
    .I0(a[10]), .I1(b[7]), .I2(n123_sum0_17), .I3(n208_sum0_17), .I4(n287_ch1_16_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u116 (.O6(n290_ch1_18_p), .O5(n291_ch1_18_m),
    .I0(a[10]), .I1(b[8]), .I2(n125_sum0_18), .I3(n210_sum0_18), .I4(n289_ch1_17_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u117 (.O6(n292_ch1_19_p), .O5(n293_ch1_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n127_sum0_19), .I3(n212_sum0_19), .I4(n291_ch1_18_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u118 (.O6(n294_ch1_20_p), .O5(n295_ch1_20_m),
    .I0(a[13]), .I1(b[7]), .I2(n129_sum0_20), .I3(n214_sum0_20), .I4(n293_ch1_19_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u119 (.O6(n296_ch1_21_p), .O5(n297_ch1_21_m),
    .I0(a[13]), .I1(b[8]), .I2(n131_sum0_21), .I3(n216_sum0_21), .I4(n295_ch1_20_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u120 (.O6(n298_ch1_22_p), .O5(n299_ch1_22_m),
    .I0(a[13]), .I1(b[9]), .I2(n133_sum0_22), .I3(n218_sum0_22), .I4(n297_ch1_21_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u121 (.O6(n300_ch1_23_p), .O5(n301_ch1_23_m),
    .I0(a[12]), .I1(b[11]), .I2(n135_sum0_23), .I3(n220_sum0_23), .I4(n299_ch1_22_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u122 (.O6(n302_ch1_24_p), .O5(n303_ch1_24_m),
    .I0(a[11]), .I1(b[13]), .I2(n12_R2x3_1), .I3(n136_co0_23), .I4(n301_ch1_23_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u123 (.O(n304_ch1_25_p),
    .I0(n303_ch1_24_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u124 (.O6(n345_ch1_6_p), .O5(n346_ch1_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n101_sum0_6), .I3(n186_sum0_6), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u125 (.O6(n347_ch1_7_p), .O5(n348_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n103_sum0_7), .I3(n188_sum0_7), .I4(n346_ch1_6_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u126 (.O6(n349_ch1_8_p), .O5(n350_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n232_C2o0g_0), .I3(n348_ch1_7_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u127 (.O6(n351_ch1_9_p), .O5(n352_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n233_C2o0g_1), .I3(n236_C2o1g_0), .I4(n350_ch1_8_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u128 (.O6(n353_ch1_10_p), .O5(n354_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n237_C2o1g_1), .I3(n238_C2o1g_0), .I4(n352_ch1_9_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u129 (.O6(n355_ch1_11_p), .O5(n356_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n239_C2o1g_1), .I3(n240_C2o1g_0), .I4(n354_ch1_10_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u130 (.O6(n357_ch1_12_p), .O5(n358_ch1_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n241_C2o1g_1), .I3(n242_C2o1g_0), .I4(n356_ch1_11_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u131 (.O6(n359_ch1_13_p), .O5(n360_ch1_13_m),
    .I0(a[12]), .I1(b[1]), .I2(n243_C2o1g_1), .I3(n244_C2o1g_0), .I4(n358_ch1_12_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u132 (.O6(n361_ch1_14_p), .O5(n362_ch1_14_m),
    .I0(a[13]), .I1(b[1]), .I2(n245_C2o1g_1), .I3(n246_C2o1g_0), .I4(n360_ch1_13_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u133 (.O6(n363_ch1_15_p), .O5(n364_ch1_15_m),
    .I0(a[14]), .I1(b[1]), .I2(n247_C2o1g_1), .I3(n248_C2o1g_0), .I4(n362_ch1_14_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u134 (.O6(n365_ch1_16_p), .O5(n366_ch1_16_m),
    .I0(a[14]), .I1(b[2]), .I2(n249_C2o1g_1), .I3(n250_C2o1g_0), .I4(n364_ch1_15_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u135 (.O6(n367_ch1_17_p), .O5(n368_ch1_17_m),
    .I0(a[11]), .I1(b[6]), .I2(n251_C2o1g_1), .I3(n252_C2o1g_0), .I4(n366_ch1_16_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u136 (.O6(n369_ch1_18_p), .O5(n370_ch1_18_m),
    .I0(a[11]), .I1(b[7]), .I2(n253_C2o1g_1), .I3(n254_C2o1g_0), .I4(n368_ch1_17_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u137 (.O6(n371_ch1_19_p), .O5(n372_ch1_19_m),
    .I0(a[12]), .I1(b[7]), .I2(n255_C2o1g_1), .I3(n256_C2o1g_0), .I4(n370_ch1_18_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u138 (.O6(n373_ch1_20_p), .O5(n374_ch1_20_m),
    .I0(a[14]), .I1(b[6]), .I2(n257_C2o1g_1), .I3(n258_C2o1g_0), .I4(n372_ch1_19_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u139 (.O6(n375_ch1_21_p), .O5(n376_ch1_21_m),
    .I0(a[14]), .I1(b[7]), .I2(n259_C2o1g_1), .I3(n260_C2o1g_0), .I4(n374_ch1_20_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u140 (.O6(n377_ch1_22_p), .O5(n378_ch1_22_m),
    .I0(a[14]), .I1(b[8]), .I2(n261_C2o1g_1), .I3(n262_C2o1g_0), .I4(n376_ch1_21_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u141 (.O6(n379_ch1_23_p), .O5(n380_ch1_23_m),
    .I0(a[13]), .I1(b[10]), .I2(n263_C2o1g_1), .I3(n264_C2o1g_0), .I4(n378_ch1_22_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u142 (.O6(n381_ch1_24_p), .O5(n382_ch1_24_m),
    .I0(a[12]), .I1(b[12]), .I2(n222_sum0_24), .I3(n265_C2o1g_1), .I4(n380_ch1_23_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u143 (.O6(n383_ch1_25_p), .O5(n384_ch1_25_m),
    .I0(a[12]), .I1(b[13]), .I2(n13_R2x3_2), .I3(n224_sum0_25), .I4(n382_ch1_24_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u144 (.O6(n385_ch1_26_p), .O5(n386_ch1_26_m),
    .I0(a[13]), .I1(b[13]), .I2(n14_R2x3_3), .I3(n226_sum0_26), .I4(n384_ch1_25_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u145 (.O6(n387_ch1_27_p), .O5(n388_ch1_27_m),
    .I0(a[14]), .I1(b[13]), .I2(n15_R2x3_4), .I3(n386_ch1_26_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u146 (.O6(n389_ch1_28_p), .O5(n390_ch1_28_m),
    .I0(a[13]), .I1(b[15]), .I2(a[14]), .I3(b[14]), .I4(n388_ch1_27_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u147 (.O(n391_ch1_29_p),
    .I0(n390_ch1_28_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u148 (.O6(n440_C2o1g_0), .O5(n441_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n97_sum0_4), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n442_C2o1g_0), .O5(n443_C2o1g_1),
    .I0(a[4]), .I1(b[1]), .I2(a[5]), .I3(b[0]), .I4(n99_sum0_5), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n444_C2o1g_0), .O5(n445_C2o1g_1),
    .I0(a[14]), .I1(b[15]), .I2(a[15]), .I3(b[14]), .I4(n231_co0_28), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u151 (.O6(n446_ch2_2_p), .O5(n447_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n1_R1x2_0), .I3(n9_R2x2_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u152 (.O6(n448_ch2_3_p), .O5(n449_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n10_R2x2_3), .I3(n234_C2o1g_0), .I4(n447_ch2_2_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u153 (.O6(n450_ch2_4_p), .O5(n451_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n235_C2o1g_1), .I3(n440_C2o1g_0), .I4(n449_ch2_3_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u154 (.O6(n452_ch2_5_p), .O5(n453_ch2_5_m),
    .I0(n184_sum0_5), .I1(n441_C2o1g_1), .I2(n442_C2o1g_0), .I3(n451_ch2_4_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u155 (.O6(n454_ch2_6_p), .O5(n455_ch2_6_m),
    .I0(n305_sum1_6), .I1(n392_sum1_6), .I2(n443_C2o1g_1), .I3(n453_ch2_5_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u156 (.O6(n456_ch2_7_p), .O5(n457_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n307_sum1_7), .I3(n394_sum1_7), .I4(n455_ch2_6_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u157 (.O6(n458_ch2_8_p), .O5(n459_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n309_sum1_8), .I3(n396_sum1_8), .I4(n457_ch2_7_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u158 (.O6(n460_ch2_9_p), .O5(n461_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n311_sum1_9), .I3(n398_sum1_9), .I4(n459_ch2_8_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u159 (.O6(n462_ch2_10_p), .O5(n463_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n313_sum1_10), .I3(n400_sum1_10), .I4(n461_ch2_9_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u160 (.O6(n464_ch2_11_p), .O5(n465_ch2_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n315_sum1_11), .I3(n402_sum1_11), .I4(n463_ch2_10_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u161 (.O6(n466_ch2_12_p), .O5(n467_ch2_12_m),
    .I0(a[12]), .I1(b[0]), .I2(n317_sum1_12), .I3(n404_sum1_12), .I4(n465_ch2_11_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u162 (.O6(n468_ch2_13_p), .O5(n469_ch2_13_m),
    .I0(a[13]), .I1(b[0]), .I2(n319_sum1_13), .I3(n406_sum1_13), .I4(n467_ch2_12_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u163 (.O6(n470_ch2_14_p), .O5(n471_ch2_14_m),
    .I0(a[14]), .I1(b[0]), .I2(n321_sum1_14), .I3(n408_sum1_14), .I4(n469_ch2_13_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u164 (.O6(n472_ch2_15_p), .O5(n473_ch2_15_m),
    .I0(a[15]), .I1(b[0]), .I2(n323_sum1_15), .I3(n410_sum1_15), .I4(n471_ch2_14_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u165 (.O6(n474_ch2_16_p), .O5(n475_ch2_16_m),
    .I0(a[15]), .I1(b[1]), .I2(n325_sum1_16), .I3(n412_sum1_16), .I4(n473_ch2_15_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u166 (.O6(n476_ch2_17_p), .O5(n477_ch2_17_m),
    .I0(a[15]), .I1(b[2]), .I2(n327_sum1_17), .I3(n414_sum1_17), .I4(n475_ch2_16_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u167 (.O6(n478_ch2_18_p), .O5(n479_ch2_18_m),
    .I0(a[15]), .I1(b[3]), .I2(n329_sum1_18), .I3(n416_sum1_18), .I4(n477_ch2_17_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u168 (.O6(n480_ch2_19_p), .O5(n481_ch2_19_m),
    .I0(a[15]), .I1(b[4]), .I2(n331_sum1_19), .I3(n418_sum1_19), .I4(n479_ch2_18_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u169 (.O6(n482_ch2_20_p), .O5(n483_ch2_20_m),
    .I0(a[15]), .I1(b[5]), .I2(n333_sum1_20), .I3(n420_sum1_20), .I4(n481_ch2_19_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u170 (.O6(n484_ch2_21_p), .O5(n485_ch2_21_m),
    .I0(a[15]), .I1(b[6]), .I2(n335_sum1_21), .I3(n422_sum1_21), .I4(n483_ch2_20_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u171 (.O6(n486_ch2_22_p), .O5(n487_ch2_22_m),
    .I0(a[15]), .I1(b[7]), .I2(n337_sum1_22), .I3(n424_sum1_22), .I4(n485_ch2_21_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u172 (.O6(n488_ch2_23_p), .O5(n489_ch2_23_m),
    .I0(a[15]), .I1(b[8]), .I2(n339_sum1_23), .I3(n426_sum1_23), .I4(n487_ch2_22_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u173 (.O6(n490_ch2_24_p), .O5(n491_ch2_24_m),
    .I0(a[13]), .I1(b[11]), .I2(n341_sum1_24), .I3(n428_sum1_24), .I4(n489_ch2_23_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u174 (.O6(n492_ch2_25_p), .O5(n493_ch2_25_m),
    .I0(a[13]), .I1(b[12]), .I2(n343_sum1_25), .I3(n430_sum1_25), .I4(n491_ch2_24_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u175 (.O6(n494_ch2_26_p), .O5(n495_ch2_26_m),
    .I0(a[14]), .I1(b[12]), .I2(n344_co1_25), .I3(n432_sum1_26), .I4(n493_ch2_25_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u176 (.O6(n496_ch2_27_p), .O5(n497_ch2_27_m),
    .I0(a[15]), .I1(b[12]), .I2(n228_sum0_27), .I3(n434_sum1_27), .I4(n495_ch2_26_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u177 (.O6(n498_ch2_28_p), .O5(n499_ch2_28_m),
    .I0(a[15]), .I1(b[13]), .I2(n230_sum0_28), .I3(n436_sum1_28), .I4(n497_ch2_27_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969688888888)) u178 (.O6(n500_ch2_29_p), .O5(n501_ch2_29_m),
    .I0(n438_sum1_29), .I1(n444_C2o1g_0), .I2(n499_ch2_28_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u179 (.O6(n502_ch2_30_p), .O5(n503_ch2_30_m),
    .I0(a[15]), .I1(b[15]), .I2(n439_co1_29), .I3(n445_C2o1g_1), .I4(n501_ch2_29_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u180 (.O(n504_ch2_31_p),
    .I0(n503_ch2_30_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_4_19_0 (
    .CO({n104_co0_7,n102_co0_6,n100_co0_5,n98_co0_4}), .O({n103_sum0_7,n101_sum0_6,n99_sum0_5,n97_sum0_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n63_ch0_6_m,n61_ch0_5_m,n59_ch0_4_m,1'b0}), .S({n64_ch0_7_p,n62_ch0_6_p,n60_ch0_5_p,n58_ch0_4_p}));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_4_19_4 (
    .CO({n112_co0_11,n110_co0_10,n108_co0_9,n106_co0_8}), .O({n111_sum0_11,n109_sum0_10,n107_sum0_9,n105_sum0_8}),
    .CI(n104_co0_7), .CYINIT(1'b0), .DI({n71_ch0_10_m,n69_ch0_9_m,n67_ch0_8_m,n65_ch0_7_m}), .S({n72_ch0_11_p,n70_ch0_10_p,n68_ch0_9_p,n66_ch0_8_p}));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_4_19_8 (
    .CO({n120_co0_15,n118_co0_14,n116_co0_13,n114_co0_12}), .O({n119_sum0_15,n117_sum0_14,n115_sum0_13,n113_sum0_12}),
    .CI(n112_co0_11), .CYINIT(1'b0), .DI({n79_ch0_14_m,n77_ch0_13_m,n75_ch0_12_m,n73_ch0_11_m}), .S({n80_ch0_15_p,n78_ch0_14_p,n76_ch0_13_p,n74_ch0_12_p}));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_4_19_12 (
    .CO({n128_co0_19,n126_co0_18,n124_co0_17,n122_co0_16}), .O({n127_sum0_19,n125_sum0_18,n123_sum0_17,n121_sum0_16}),
    .CI(n120_co0_15), .CYINIT(1'b0), .DI({n87_ch0_18_m,n85_ch0_17_m,n83_ch0_16_m,n81_ch0_15_m}), .S({n88_ch0_19_p,n86_ch0_18_p,n84_ch0_17_p,n82_ch0_16_p}));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_4_19_16 (
    .CO({n136_co0_23,n134_co0_22,n132_co0_21,n130_co0_20}), .O({n135_sum0_23,n133_sum0_22,n131_sum0_21,n129_sum0_20}),
    .CI(n128_co0_19), .CYINIT(1'b0), .DI({n95_ch0_22_m,n93_ch0_21_m,n91_ch0_20_m,n89_ch0_19_m}), .S({n96_ch0_23_p,n94_ch0_22_p,n92_ch0_21_p,n90_ch0_20_p}));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_0 (
    .CO({n191_co0_8,n189_co0_7,n187_co0_6,n185_co0_5}), .O({n190_sum0_8,n188_sum0_7,n186_sum0_6,n184_sum0_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n142_ch0_7_m,n140_ch0_6_m,n138_ch0_5_m,1'b0}), .S({n143_ch0_8_p,n141_ch0_7_p,n139_ch0_6_p,n137_ch0_5_p}));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_4 (
    .CO({n199_co0_12,n197_co0_11,n195_co0_10,n193_co0_9}), .O({n198_sum0_12,n196_sum0_11,n194_sum0_10,n192_sum0_9}),
    .CI(n191_co0_8), .CYINIT(1'b0), .DI({n150_ch0_11_m,n148_ch0_10_m,n146_ch0_9_m,n144_ch0_8_m}), .S({n151_ch0_12_p,n149_ch0_11_p,n147_ch0_10_p,n145_ch0_9_p}));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_8 (
    .CO({n207_co0_16,n205_co0_15,n203_co0_14,n201_co0_13}), .O({n206_sum0_16,n204_sum0_15,n202_sum0_14,n200_sum0_13}),
    .CI(n199_co0_12), .CYINIT(1'b0), .DI({n158_ch0_15_m,n156_ch0_14_m,n154_ch0_13_m,n152_ch0_12_m}), .S({n159_ch0_16_p,n157_ch0_15_p,n155_ch0_14_p,n153_ch0_13_p}));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_12 (
    .CO({n215_co0_20,n213_co0_19,n211_co0_18,n209_co0_17}), .O({n214_sum0_20,n212_sum0_19,n210_sum0_18,n208_sum0_17}),
    .CI(n207_co0_16), .CYINIT(1'b0), .DI({n166_ch0_19_m,n164_ch0_18_m,n162_ch0_17_m,n160_ch0_16_m}), .S({n167_ch0_20_p,n165_ch0_19_p,n163_ch0_18_p,n161_ch0_17_p}));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_16 (
    .CO({n223_co0_24,n221_co0_23,n219_co0_22,n217_co0_21}), .O({n222_sum0_24,n220_sum0_23,n218_sum0_22,n216_sum0_21}),
    .CI(n215_co0_20), .CYINIT(1'b0), .DI({n174_ch0_23_m,n172_ch0_22_m,n170_ch0_21_m,n168_ch0_20_m}), .S({n175_ch0_24_p,n173_ch0_23_p,n171_ch0_22_p,n169_ch0_21_p}));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_0_5_23_20 (
    .CO({n231_co0_28,n229_co0_27,n227_co0_26,n225_co0_25}), .O({n230_sum0_28,n228_sum0_27,n226_sum0_26,n224_sum0_25}),
    .CI(n223_co0_24), .CYINIT(1'b0), .DI({n182_ch0_27_m,n180_ch0_26_m,n178_ch0_25_m,n176_ch0_24_m}), .S({n183_ch0_28_p,n181_ch0_27_p,n179_ch0_26_p,n177_ch0_25_p}));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_19_0 (
    .CO({n312_co1_9,n310_co1_8,n308_co1_7,n306_co1_6}), .O({n311_sum1_9,n309_sum1_8,n307_sum1_7,n305_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n271_ch1_8_m,n269_ch1_7_m,n267_ch1_6_m,1'b0}), .S({n272_ch1_9_p,n270_ch1_8_p,n268_ch1_7_p,n266_ch1_6_p}));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_19_4 (
    .CO({n320_co1_13,n318_co1_12,n316_co1_11,n314_co1_10}), .O({n319_sum1_13,n317_sum1_12,n315_sum1_11,n313_sum1_10}),
    .CI(n312_co1_9), .CYINIT(1'b0), .DI({n279_ch1_12_m,n277_ch1_11_m,n275_ch1_10_m,n273_ch1_9_m}), .S({n280_ch1_13_p,n278_ch1_12_p,n276_ch1_11_p,n274_ch1_10_p}));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_19_8 (
    .CO({n328_co1_17,n326_co1_16,n324_co1_15,n322_co1_14}), .O({n327_sum1_17,n325_sum1_16,n323_sum1_15,n321_sum1_14}),
    .CI(n320_co1_13), .CYINIT(1'b0), .DI({n287_ch1_16_m,n285_ch1_15_m,n283_ch1_14_m,n281_ch1_13_m}), .S({n288_ch1_17_p,n286_ch1_16_p,n284_ch1_15_p,n282_ch1_14_p}));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_19_12 (
    .CO({n336_co1_21,n334_co1_20,n332_co1_19,n330_co1_18}), .O({n335_sum1_21,n333_sum1_20,n331_sum1_19,n329_sum1_18}),
    .CI(n328_co1_17), .CYINIT(1'b0), .DI({n295_ch1_20_m,n293_ch1_19_m,n291_ch1_18_m,n289_ch1_17_m}), .S({n296_ch1_21_p,n294_ch1_20_p,n292_ch1_19_p,n290_ch1_18_p}));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_19_16 (
    .CO({n344_co1_25,n342_co1_24,n340_co1_23,n338_co1_22}), .O({n343_sum1_25,n341_sum1_24,n339_sum1_23,n337_sum1_22}),
    .CI(n336_co1_21), .CYINIT(1'b0), .DI({n303_ch1_24_m,n301_ch1_23_m,n299_ch1_22_m,n297_ch1_21_m}), .S({n304_ch1_25_p,n302_ch1_24_p,n300_ch1_23_p,n298_ch1_22_p}));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_0 (
    .CO({n399_co1_9,n397_co1_8,n395_co1_7,n393_co1_6}), .O({n398_sum1_9,n396_sum1_8,n394_sum1_7,n392_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n350_ch1_8_m,n348_ch1_7_m,n346_ch1_6_m,1'b0}), .S({n351_ch1_9_p,n349_ch1_8_p,n347_ch1_7_p,n345_ch1_6_p}));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_4 (
    .CO({n407_co1_13,n405_co1_12,n403_co1_11,n401_co1_10}), .O({n406_sum1_13,n404_sum1_12,n402_sum1_11,n400_sum1_10}),
    .CI(n399_co1_9), .CYINIT(1'b0), .DI({n358_ch1_12_m,n356_ch1_11_m,n354_ch1_10_m,n352_ch1_9_m}), .S({n359_ch1_13_p,n357_ch1_12_p,n355_ch1_11_p,n353_ch1_10_p}));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_8 (
    .CO({n415_co1_17,n413_co1_16,n411_co1_15,n409_co1_14}), .O({n414_sum1_17,n412_sum1_16,n410_sum1_15,n408_sum1_14}),
    .CI(n407_co1_13), .CYINIT(1'b0), .DI({n366_ch1_16_m,n364_ch1_15_m,n362_ch1_14_m,n360_ch1_13_m}), .S({n367_ch1_17_p,n365_ch1_16_p,n363_ch1_15_p,n361_ch1_14_p}));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_12 (
    .CO({n423_co1_21,n421_co1_20,n419_co1_19,n417_co1_18}), .O({n422_sum1_21,n420_sum1_20,n418_sum1_19,n416_sum1_18}),
    .CI(n415_co1_17), .CYINIT(1'b0), .DI({n374_ch1_20_m,n372_ch1_19_m,n370_ch1_18_m,n368_ch1_17_m}), .S({n375_ch1_21_p,n373_ch1_20_p,n371_ch1_19_p,n369_ch1_18_p}));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_16 (
    .CO({n431_co1_25,n429_co1_24,n427_co1_23,n425_co1_22}), .O({n430_sum1_25,n428_sum1_24,n426_sum1_23,n424_sum1_22}),
    .CI(n423_co1_21), .CYINIT(1'b0), .DI({n382_ch1_24_m,n380_ch1_23_m,n378_ch1_22_m,n376_ch1_21_m}), .S({n383_ch1_25_p,n381_ch1_24_p,n379_ch1_23_p,n377_ch1_22_p}));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_1_6_23_20 (
    .CO({n439_co1_29,n437_co1_28,n435_co1_27,n433_co1_26}), .O({n438_sum1_29,n436_sum1_28,n434_sum1_27,n432_sum1_26}),
    .CI(n431_co1_25), .CYINIT(1'b0), .DI({n390_ch1_28_m,n388_ch1_27_m,n386_ch1_26_m,n384_ch1_25_m}), .S({n391_ch1_29_p,n389_ch1_28_p,n387_ch1_27_p,n385_ch1_26_p}));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_0 (
    .CO({n512_co2_5,n510_co2_4,n508_co2_3,n506_co2_2}), .O({n511_sum2_5,n509_sum2_4,n507_sum2_3,n505_sum2_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n451_ch2_4_m,n449_ch2_3_m,n447_ch2_2_m,1'b0}), .S({n452_ch2_5_p,n450_ch2_4_p,n448_ch2_3_p,n446_ch2_2_p}));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_4 (
    .CO({n520_co2_9,n518_co2_8,n516_co2_7,n514_co2_6}), .O({n519_sum2_9,n517_sum2_8,n515_sum2_7,n513_sum2_6}),
    .CI(n512_co2_5), .CYINIT(1'b0), .DI({n459_ch2_8_m,n457_ch2_7_m,n455_ch2_6_m,n453_ch2_5_m}), .S({n460_ch2_9_p,n458_ch2_8_p,n456_ch2_7_p,n454_ch2_6_p}));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_8 (
    .CO({n528_co2_13,n526_co2_12,n524_co2_11,n522_co2_10}), .O({n527_sum2_13,n525_sum2_12,n523_sum2_11,n521_sum2_10}),
    .CI(n520_co2_9), .CYINIT(1'b0), .DI({n467_ch2_12_m,n465_ch2_11_m,n463_ch2_10_m,n461_ch2_9_m}), .S({n468_ch2_13_p,n466_ch2_12_p,n464_ch2_11_p,n462_ch2_10_p}));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_12 (
    .CO({n536_co2_17,n534_co2_16,n532_co2_15,n530_co2_14}), .O({n535_sum2_17,n533_sum2_16,n531_sum2_15,n529_sum2_14}),
    .CI(n528_co2_13), .CYINIT(1'b0), .DI({n475_ch2_16_m,n473_ch2_15_m,n471_ch2_14_m,n469_ch2_13_m}), .S({n476_ch2_17_p,n474_ch2_16_p,n472_ch2_15_p,n470_ch2_14_p}));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_16 (
    .CO({n544_co2_21,n542_co2_20,n540_co2_19,n538_co2_18}), .O({n543_sum2_21,n541_sum2_20,n539_sum2_19,n537_sum2_18}),
    .CI(n536_co2_17), .CYINIT(1'b0), .DI({n483_ch2_20_m,n481_ch2_19_m,n479_ch2_18_m,n477_ch2_17_m}), .S({n484_ch2_21_p,n482_ch2_20_p,n480_ch2_19_p,n478_ch2_18_p}));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_20 (
    .CO({n552_co2_25,n550_co2_24,n548_co2_23,n546_co2_22}), .O({n551_sum2_25,n549_sum2_24,n547_sum2_23,n545_sum2_22}),
    .CI(n544_co2_21), .CYINIT(1'b0), .DI({n491_ch2_24_m,n489_ch2_23_m,n487_ch2_22_m,n485_ch2_21_m}), .S({n492_ch2_25_p,n490_ch2_24_p,n488_ch2_23_p,n486_ch2_22_p}));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_24 (
    .CO({n560_co2_29,n558_co2_28,n556_co2_27,n554_co2_26}), .O({n559_sum2_29,n557_sum2_28,n555_sum2_27,n553_sum2_26}),
    .CI(n552_co2_25), .CYINIT(1'b0), .DI({n499_ch2_28_m,n497_ch2_27_m,n495_ch2_26_m,n493_ch2_25_m}), .S({n500_ch2_29_p,n498_ch2_28_p,n496_ch2_27_p,n494_ch2_26_p}));
  wire cy_2_2_29_28_pad_o2, cy_2_2_29_28_pad_c2;
  wire cy_2_2_29_28_pad_o3, cy_2_2_29_28_pad_c3;
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_16x16" *) CARRY4 cy_2_2_29_28 (
    .CO({cy_2_2_29_28_pad_c3,cy_2_2_29_28_pad_c2,n564_co2_31,n562_co2_30}), .O({cy_2_2_29_28_pad_o3,cy_2_2_29_28_pad_o2,n563_sum2_31,n561_sum2_30}),
    .CI(n560_co2_29), .CYINIT(1'b0), .DI({1'b0,1'b0,n503_ch2_30_m,n501_ch2_29_m}), .S({n3_R2x1_0,n1_R1x2_0,n504_ch2_31_p,n502_ch2_30_p}));
  assign r[0] = n7_R2x2_0;
  assign r[1] = n8_R2x2_1;
  assign r[2] = n505_sum2_2;
  assign r[3] = n507_sum2_3;
  assign r[4] = n509_sum2_4;
  assign r[5] = n511_sum2_5;
  assign r[6] = n513_sum2_6;
  assign r[7] = n515_sum2_7;
  assign r[8] = n517_sum2_8;
  assign r[9] = n519_sum2_9;
  assign r[10] = n521_sum2_10;
  assign r[11] = n523_sum2_11;
  assign r[12] = n525_sum2_12;
  assign r[13] = n527_sum2_13;
  assign r[14] = n529_sum2_14;
  assign r[15] = n531_sum2_15;
  assign r[16] = n533_sum2_16;
  assign r[17] = n535_sum2_17;
  assign r[18] = n537_sum2_18;
  assign r[19] = n539_sum2_19;
  assign r[20] = n541_sum2_20;
  assign r[21] = n543_sum2_21;
  assign r[22] = n545_sum2_22;
  assign r[23] = n547_sum2_23;
  assign r[24] = n549_sum2_24;
  assign r[25] = n551_sum2_25;
  assign r[26] = n553_sum2_26;
  assign r[27] = n555_sum2_27;
  assign r[28] = n557_sum2_28;
  assign r[29] = n559_sum2_29;
  assign r[30] = n561_sum2_30;
  assign r[31] = n563_sum2_31;
endmodule
