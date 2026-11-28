// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 181 LUT sites, 16 CARRY8
module sfdu_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R2x1_0;
  wire n2_R2x1_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R3x2_0;
  wire n6_R3x2_1;
  wire n7_R3x2_2;
  wire n8_R3x2_3;
  wire n9_R3x2_4;
  wire n10_R3x2_0;
  wire n11_R3x2_1;
  wire n12_R3x2_2;
  wire n13_R3x2_3;
  wire n14_R3x2_4;
  wire n15_R3x2_0;
  wire n16_R3x2_1;
  wire n17_R3x2_2;
  wire n18_R3x2_3;
  wire n19_R3x2_4;
  wire n20_R3x2_0;
  wire n21_R3x2_1;
  wire n22_R3x2_2;
  wire n23_R3x2_3;
  wire n24_R3x2_4;
  wire n25_R3x3_0;
  wire n26_R3x3_1;
  wire n27_R3x3_2;
  wire n28_R3x3_3;
  wire n29_R3x3_4;
  wire n30_R3x3_5;
  wire n31_R3x3_0;
  wire n32_R3x3_1;
  wire n33_R3x3_2;
  wire n34_R3x3_3;
  wire n35_R3x3_4;
  wire n36_R3x3_5;
  wire n37_R3x3_0;
  wire n38_R3x3_1;
  wire n39_R3x3_2;
  wire n40_R3x3_3;
  wire n41_R3x3_4;
  wire n42_R3x3_5;
  wire n43_R3x3_0;
  wire n44_R3x3_1;
  wire n45_R3x3_2;
  wire n46_R3x3_3;
  wire n47_R3x3_4;
  wire n48_R3x3_5;
  wire n49_R3x3_0;
  wire n50_R3x3_1;
  wire n51_R3x3_2;
  wire n52_R3x3_3;
  wire n53_R3x3_4;
  wire n54_R3x3_5;
  wire n55_R4x1_0;
  wire n56_R4x1_1;
  wire n57_R4x1_2;
  wire n58_R4x1_3;
  wire n59_ch0_6_p;
  wire n60_ch0_6_m;
  wire n61_ch0_7_p;
  wire n62_ch0_7_m;
  wire n63_ch0_8_p;
  wire n64_ch0_8_m;
  wire n65_ch0_9_p;
  wire n66_ch0_9_m;
  wire n67_ch0_10_p;
  wire n68_ch0_10_m;
  wire n69_ch0_11_p;
  wire n70_ch0_11_m;
  wire n71_ch0_12_p;
  wire n72_ch0_12_m;
  wire n73_ch0_13_p;
  wire n74_ch0_13_m;
  wire n75_ch0_14_p;
  wire n76_ch0_14_m;
  wire n77_ch0_15_p;
  wire n78_ch0_15_m;
  wire n79_ch0_16_p;
  wire n80_ch0_16_m;
  wire n81_ch0_17_p;
  wire n82_ch0_17_m;
  wire n83_ch0_18_p;
  wire n84_ch0_18_m;
  wire n85_ch0_19_p;
  wire n86_ch0_19_m;
  wire n87_ch0_20_p;
  wire n88_ch0_20_m;
  wire n89_ch0_21_p;
  wire n90_ch0_21_m;
  wire n91_ch0_22_p;
  wire n92_ch0_22_m;
  wire n93_ch0_23_p;
  wire n94_ch0_23_m;
  wire n95_ch0_24_p;
  wire n96_ch0_24_m;
  wire n97_ch0_25_p;
  wire n138_ch0_5_p;
  wire n139_ch0_5_m;
  wire n140_ch0_6_p;
  wire n141_ch0_6_m;
  wire n142_ch0_7_p;
  wire n143_ch0_7_m;
  wire n144_ch0_8_p;
  wire n145_ch0_8_m;
  wire n146_ch0_9_p;
  wire n147_ch0_9_m;
  wire n148_ch0_10_p;
  wire n149_ch0_10_m;
  wire n150_ch0_11_p;
  wire n151_ch0_11_m;
  wire n152_ch0_12_p;
  wire n153_ch0_12_m;
  wire n154_ch0_13_p;
  wire n155_ch0_13_m;
  wire n156_ch0_14_p;
  wire n157_ch0_14_m;
  wire n158_ch0_15_p;
  wire n159_ch0_15_m;
  wire n160_ch0_16_p;
  wire n161_ch0_16_m;
  wire n162_ch0_17_p;
  wire n163_ch0_17_m;
  wire n164_ch0_18_p;
  wire n165_ch0_18_m;
  wire n166_ch0_19_p;
  wire n167_ch0_19_m;
  wire n168_ch0_20_p;
  wire n169_ch0_20_m;
  wire n170_ch0_21_p;
  wire n171_ch0_21_m;
  wire n172_ch0_22_p;
  wire n173_ch0_22_m;
  wire n174_ch0_23_p;
  wire n175_ch0_23_m;
  wire n176_ch0_24_p;
  wire n177_ch0_24_m;
  wire n178_ch0_25_p;
  wire n179_ch0_25_m;
  wire n180_ch0_26_p;
  wire n181_ch0_26_m;
  wire n182_ch0_27_p;
  wire n183_ch0_27_m;
  wire n184_ch0_28_p;
  wire n233_C2o0g_0;
  wire n234_C2o0g_1;
  wire n235_C2o1g_0;
  wire n236_C2o1g_1;
  wire n237_C2o1g_0;
  wire n238_C2o1g_1;
  wire n239_C2o1g_0;
  wire n240_C2o1g_1;
  wire n241_C2o1g_0;
  wire n242_C2o1g_1;
  wire n243_C2o1g_0;
  wire n244_C2o1g_1;
  wire n245_C2o1g_0;
  wire n246_C2o1g_1;
  wire n247_C2o1g_0;
  wire n248_C2o1g_1;
  wire n249_C2o1g_0;
  wire n250_C2o1g_1;
  wire n251_C2o1g_0;
  wire n252_C2o1g_1;
  wire n253_C2o1g_0;
  wire n254_C2o1g_1;
  wire n255_C2o1g_0;
  wire n256_C2o1g_1;
  wire n257_C2o1g_0;
  wire n258_C2o1g_1;
  wire n259_C2o1g_0;
  wire n260_C2o1g_1;
  wire n261_C2o1g_0;
  wire n262_C2o1g_1;
  wire n263_C2o1g_0;
  wire n264_C2o1g_1;
  wire n265_ch1_3_p;
  wire n266_ch1_3_m;
  wire n267_ch1_4_p;
  wire n268_ch1_4_m;
  wire n269_ch1_5_p;
  wire n270_ch1_5_m;
  wire n271_ch1_6_p;
  wire n272_ch1_6_m;
  wire n273_ch1_7_p;
  wire n274_ch1_7_m;
  wire n275_ch1_8_p;
  wire n276_ch1_8_m;
  wire n277_ch1_9_p;
  wire n278_ch1_9_m;
  wire n279_ch1_10_p;
  wire n280_ch1_10_m;
  wire n281_ch1_11_p;
  wire n282_ch1_11_m;
  wire n283_ch1_12_p;
  wire n284_ch1_12_m;
  wire n285_ch1_13_p;
  wire n286_ch1_13_m;
  wire n287_ch1_14_p;
  wire n288_ch1_14_m;
  wire n289_ch1_15_p;
  wire n290_ch1_15_m;
  wire n291_ch1_16_p;
  wire n292_ch1_16_m;
  wire n293_ch1_17_p;
  wire n294_ch1_17_m;
  wire n295_ch1_18_p;
  wire n296_ch1_18_m;
  wire n297_ch1_19_p;
  wire n298_ch1_19_m;
  wire n299_ch1_20_p;
  wire n300_ch1_20_m;
  wire n301_ch1_21_p;
  wire n302_ch1_21_m;
  wire n303_ch1_22_p;
  wire n304_ch1_22_m;
  wire n305_ch1_23_p;
  wire n306_ch1_23_m;
  wire n307_ch1_24_p;
  wire n308_ch1_24_m;
  wire n309_ch1_25_p;
  wire n310_ch1_25_m;
  wire n311_ch1_26_p;
  wire n360_ch1_6_p;
  wire n361_ch1_6_m;
  wire n362_ch1_7_p;
  wire n363_ch1_7_m;
  wire n364_ch1_8_p;
  wire n365_ch1_8_m;
  wire n366_ch1_9_p;
  wire n367_ch1_9_m;
  wire n368_ch1_10_p;
  wire n369_ch1_10_m;
  wire n370_ch1_11_p;
  wire n371_ch1_11_m;
  wire n372_ch1_12_p;
  wire n373_ch1_12_m;
  wire n374_ch1_13_p;
  wire n375_ch1_13_m;
  wire n376_ch1_14_p;
  wire n377_ch1_14_m;
  wire n378_ch1_15_p;
  wire n379_ch1_15_m;
  wire n380_ch1_16_p;
  wire n381_ch1_16_m;
  wire n382_ch1_17_p;
  wire n383_ch1_17_m;
  wire n384_ch1_18_p;
  wire n385_ch1_18_m;
  wire n386_ch1_19_p;
  wire n387_ch1_19_m;
  wire n388_ch1_20_p;
  wire n389_ch1_20_m;
  wire n390_ch1_21_p;
  wire n391_ch1_21_m;
  wire n392_ch1_22_p;
  wire n393_ch1_22_m;
  wire n394_ch1_23_p;
  wire n395_ch1_23_m;
  wire n396_ch1_24_p;
  wire n397_ch1_24_m;
  wire n398_ch1_25_p;
  wire n399_ch1_25_m;
  wire n400_ch1_26_p;
  wire n401_ch1_26_m;
  wire n402_ch1_27_p;
  wire n403_ch1_27_m;
  wire n404_ch1_28_p;
  wire n405_ch1_28_m;
  wire n406_ch1_29_p;
  wire n455_C2o1g_0;
  wire n456_C2o1g_1;
  wire n457_C2o1g_0;
  wire n458_C2o1g_1;
  wire n459_ch2_2_p;
  wire n460_ch2_2_m;
  wire n461_ch2_3_p;
  wire n462_ch2_3_m;
  wire n463_ch2_4_p;
  wire n464_ch2_4_m;
  wire n465_ch2_5_p;
  wire n466_ch2_5_m;
  wire n467_ch2_6_p;
  wire n468_ch2_6_m;
  wire n469_ch2_7_p;
  wire n470_ch2_7_m;
  wire n471_ch2_8_p;
  wire n472_ch2_8_m;
  wire n473_ch2_9_p;
  wire n474_ch2_9_m;
  wire n475_ch2_10_p;
  wire n476_ch2_10_m;
  wire n477_ch2_11_p;
  wire n478_ch2_11_m;
  wire n479_ch2_12_p;
  wire n480_ch2_12_m;
  wire n481_ch2_13_p;
  wire n482_ch2_13_m;
  wire n483_ch2_14_p;
  wire n484_ch2_14_m;
  wire n485_ch2_15_p;
  wire n486_ch2_15_m;
  wire n487_ch2_16_p;
  wire n488_ch2_16_m;
  wire n489_ch2_17_p;
  wire n490_ch2_17_m;
  wire n491_ch2_18_p;
  wire n492_ch2_18_m;
  wire n493_ch2_19_p;
  wire n494_ch2_19_m;
  wire n495_ch2_20_p;
  wire n496_ch2_20_m;
  wire n497_ch2_21_p;
  wire n498_ch2_21_m;
  wire n499_ch2_22_p;
  wire n500_ch2_22_m;
  wire n501_ch2_23_p;
  wire n502_ch2_23_m;
  wire n503_ch2_24_p;
  wire n504_ch2_24_m;
  wire n505_ch2_25_p;
  wire n506_ch2_25_m;
  wire n507_ch2_26_p;
  wire n508_ch2_26_m;
  wire n509_ch2_27_p;
  wire n510_ch2_27_m;
  wire n511_ch2_28_p;
  wire n512_ch2_28_m;
  wire n513_ch2_29_p;
  wire n514_ch2_29_m;
  wire n515_ch2_30_p;
  wire n516_ch2_30_m;
  wire n517_ch2_31_p;
  wire n98_sum0_6;
  wire n99_co0_6;
  wire n100_sum0_7;
  wire n101_co0_7;
  wire n102_sum0_8;
  wire n103_co0_8;
  wire n104_sum0_9;
  wire n105_co0_9;
  wire n106_sum0_10;
  wire n107_co0_10;
  wire n108_sum0_11;
  wire n109_co0_11;
  wire n110_sum0_12;
  wire n111_co0_12;
  wire n112_sum0_13;
  wire n113_co0_13;
  wire n114_sum0_14;
  wire n115_co0_14;
  wire n116_sum0_15;
  wire n117_co0_15;
  wire n118_sum0_16;
  wire n119_co0_16;
  wire n120_sum0_17;
  wire n121_co0_17;
  wire n122_sum0_18;
  wire n123_co0_18;
  wire n124_sum0_19;
  wire n125_co0_19;
  wire n126_sum0_20;
  wire n127_co0_20;
  wire n128_sum0_21;
  wire n129_co0_21;
  wire n130_sum0_22;
  wire n131_co0_22;
  wire n132_sum0_23;
  wire n133_co0_23;
  wire n134_sum0_24;
  wire n135_co0_24;
  wire n136_sum0_25;
  wire n137_co0_25;
  wire n185_sum0_5;
  wire n186_co0_5;
  wire n187_sum0_6;
  wire n188_co0_6;
  wire n189_sum0_7;
  wire n190_co0_7;
  wire n191_sum0_8;
  wire n192_co0_8;
  wire n193_sum0_9;
  wire n194_co0_9;
  wire n195_sum0_10;
  wire n196_co0_10;
  wire n197_sum0_11;
  wire n198_co0_11;
  wire n199_sum0_12;
  wire n200_co0_12;
  wire n201_sum0_13;
  wire n202_co0_13;
  wire n203_sum0_14;
  wire n204_co0_14;
  wire n205_sum0_15;
  wire n206_co0_15;
  wire n207_sum0_16;
  wire n208_co0_16;
  wire n209_sum0_17;
  wire n210_co0_17;
  wire n211_sum0_18;
  wire n212_co0_18;
  wire n213_sum0_19;
  wire n214_co0_19;
  wire n215_sum0_20;
  wire n216_co0_20;
  wire n217_sum0_21;
  wire n218_co0_21;
  wire n219_sum0_22;
  wire n220_co0_22;
  wire n221_sum0_23;
  wire n222_co0_23;
  wire n223_sum0_24;
  wire n224_co0_24;
  wire n225_sum0_25;
  wire n226_co0_25;
  wire n227_sum0_26;
  wire n228_co0_26;
  wire n229_sum0_27;
  wire n230_co0_27;
  wire n231_sum0_28;
  wire n232_co0_28;
  wire n312_sum1_3;
  wire n313_co1_3;
  wire n314_sum1_4;
  wire n315_co1_4;
  wire n316_sum1_5;
  wire n317_co1_5;
  wire n318_sum1_6;
  wire n319_co1_6;
  wire n320_sum1_7;
  wire n321_co1_7;
  wire n322_sum1_8;
  wire n323_co1_8;
  wire n324_sum1_9;
  wire n325_co1_9;
  wire n326_sum1_10;
  wire n327_co1_10;
  wire n328_sum1_11;
  wire n329_co1_11;
  wire n330_sum1_12;
  wire n331_co1_12;
  wire n332_sum1_13;
  wire n333_co1_13;
  wire n334_sum1_14;
  wire n335_co1_14;
  wire n336_sum1_15;
  wire n337_co1_15;
  wire n338_sum1_16;
  wire n339_co1_16;
  wire n340_sum1_17;
  wire n341_co1_17;
  wire n342_sum1_18;
  wire n343_co1_18;
  wire n344_sum1_19;
  wire n345_co1_19;
  wire n346_sum1_20;
  wire n347_co1_20;
  wire n348_sum1_21;
  wire n349_co1_21;
  wire n350_sum1_22;
  wire n351_co1_22;
  wire n352_sum1_23;
  wire n353_co1_23;
  wire n354_sum1_24;
  wire n355_co1_24;
  wire n356_sum1_25;
  wire n357_co1_25;
  wire n358_sum1_26;
  wire n359_co1_26;
  wire n407_sum1_6;
  wire n408_co1_6;
  wire n409_sum1_7;
  wire n410_co1_7;
  wire n411_sum1_8;
  wire n412_co1_8;
  wire n413_sum1_9;
  wire n414_co1_9;
  wire n415_sum1_10;
  wire n416_co1_10;
  wire n417_sum1_11;
  wire n418_co1_11;
  wire n419_sum1_12;
  wire n420_co1_12;
  wire n421_sum1_13;
  wire n422_co1_13;
  wire n423_sum1_14;
  wire n424_co1_14;
  wire n425_sum1_15;
  wire n426_co1_15;
  wire n427_sum1_16;
  wire n428_co1_16;
  wire n429_sum1_17;
  wire n430_co1_17;
  wire n431_sum1_18;
  wire n432_co1_18;
  wire n433_sum1_19;
  wire n434_co1_19;
  wire n435_sum1_20;
  wire n436_co1_20;
  wire n437_sum1_21;
  wire n438_co1_21;
  wire n439_sum1_22;
  wire n440_co1_22;
  wire n441_sum1_23;
  wire n442_co1_23;
  wire n443_sum1_24;
  wire n444_co1_24;
  wire n445_sum1_25;
  wire n446_co1_25;
  wire n447_sum1_26;
  wire n448_co1_26;
  wire n449_sum1_27;
  wire n450_co1_27;
  wire n451_sum1_28;
  wire n452_co1_28;
  wire n453_sum1_29;
  wire n454_co1_29;
  wire n518_sum2_2;
  wire n519_co2_2;
  wire n520_sum2_3;
  wire n521_co2_3;
  wire n522_sum2_4;
  wire n523_co2_4;
  wire n524_sum2_5;
  wire n525_co2_5;
  wire n526_sum2_6;
  wire n527_co2_6;
  wire n528_sum2_7;
  wire n529_co2_7;
  wire n530_sum2_8;
  wire n531_co2_8;
  wire n532_sum2_9;
  wire n533_co2_9;
  wire n534_sum2_10;
  wire n535_co2_10;
  wire n536_sum2_11;
  wire n537_co2_11;
  wire n538_sum2_12;
  wire n539_co2_12;
  wire n540_sum2_13;
  wire n541_co2_13;
  wire n542_sum2_14;
  wire n543_co2_14;
  wire n544_sum2_15;
  wire n545_co2_15;
  wire n546_sum2_16;
  wire n547_co2_16;
  wire n548_sum2_17;
  wire n549_co2_17;
  wire n550_sum2_18;
  wire n551_co2_18;
  wire n552_sum2_19;
  wire n553_co2_19;
  wire n554_sum2_20;
  wire n555_co2_20;
  wire n556_sum2_21;
  wire n557_co2_21;
  wire n558_sum2_22;
  wire n559_co2_22;
  wire n560_sum2_23;
  wire n561_co2_23;
  wire n562_sum2_24;
  wire n563_co2_24;
  wire n564_sum2_25;
  wire n565_co2_25;
  wire n566_sum2_26;
  wire n567_co2_26;
  wire n568_sum2_27;
  wire n569_co2_27;
  wire n570_sum2_28;
  wire n571_co2_28;
  wire n572_sum2_29;
  wire n573_co2_29;
  wire n574_sum2_30;
  wire n575_co2_30;
  wire n576_sum2_31;
  wire n577_co2_31;
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u0 (.O6(n1_R2x1_0), .O5(n2_R2x1_1),
    .I0(a[2]), .I1(a[3]), .I2(b[8]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[5]), .I1(a[6]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u2 (.O6(n5_R3x2_0), .O5(n6_R3x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u3 (.O6(n7_R3x2_2), .O5(n8_R3x2_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u4 (.O(n9_R3x2_4),
    .I0(a[1]), .I1(a[2]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u5 (.O6(n10_R3x2_0), .O5(n11_R3x2_1),
    .I0(a[2]), .I1(a[3]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u6 (.O6(n12_R3x2_2), .O5(n13_R3x2_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[10]), .I4(b[11]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u7 (.O(n14_R3x2_4),
    .I0(a[3]), .I1(a[4]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u8 (.O6(n15_R3x2_0), .O5(n16_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u9 (.O6(n17_R3x2_2), .O5(n18_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[12]), .I4(b[13]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u10 (.O(n19_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u11 (.O6(n20_R3x2_0), .O5(n21_R3x2_1),
    .I0(a[13]), .I1(a[14]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u12 (.O6(n22_R3x2_2), .O5(n23_R3x2_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[4]), .I4(b[5]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u13 (.O(n24_R3x2_4),
    .I0(a[14]), .I1(a[15]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u14 (.O6(n25_R3x3_0), .O5(n26_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u15 (.O(n27_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u16 (.O(n28_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u17 (.O(n29_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u18 (.O(n30_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u19 (.O6(n31_R3x3_0), .O5(n32_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u20 (.O(n33_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X0Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u21 (.O(n34_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u22 (.O(n35_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u23 (.O(n36_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u24 (.O6(n37_R3x3_0), .O5(n38_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u25 (.O(n39_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u26 (.O(n40_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u27 (.O(n41_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u28 (.O(n42_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X1Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u29 (.O6(n43_R3x3_0), .O5(n44_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u30 (.O(n45_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u31 (.O(n46_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u32 (.O(n47_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u33 (.O(n48_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u34 (.O6(n49_R3x3_0), .O5(n50_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u35 (.O(n51_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u36 (.O(n52_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X1Y7", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u37 (.O(n53_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u38 (.O(n54_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u39 (.O6(n55_R4x1_0), .O5(n56_R4x1_1),
    .I0(a[8]), .I1(a[9]), .I2(b[0]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u40 (.O6(n57_R4x1_2), .O5(n58_R4x1_3),
    .I0(a[10]), .I1(a[11]), .I2(b[0]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u41 (.O6(n59_ch0_6_p), .O5(n60_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u42 (.O6(n61_ch0_7_p), .O5(n62_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n60_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u43 (.O6(n63_ch0_8_p), .O5(n64_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(n62_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u44 (.O6(n65_ch0_9_p), .O5(n66_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n64_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u45 (.O6(n67_ch0_10_p), .O5(n68_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n66_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u46 (.O6(n69_ch0_11_p), .O5(n70_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n68_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u47 (.O6(n71_ch0_12_p), .O5(n72_ch0_12_m),
    .I0(a[0]), .I1(b[12]), .I2(a[1]), .I3(b[11]), .I4(n70_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u48 (.O6(n73_ch0_13_p), .O5(n74_ch0_13_m),
    .I0(a[0]), .I1(b[13]), .I2(n4_R2x1_1), .I3(n11_R3x2_1), .I4(n72_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u49 (.O6(n75_ch0_14_p), .O5(n76_ch0_14_m),
    .I0(a[0]), .I1(b[14]), .I2(n12_R3x2_2), .I3(n25_R3x3_0), .I4(n74_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u50 (.O6(n77_ch0_15_p), .O5(n78_ch0_15_m),
    .I0(a[0]), .I1(b[15]), .I2(n13_R3x2_3), .I3(n26_R3x3_1), .I4(n76_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u51 (.O6(n79_ch0_16_p), .O5(n80_ch0_16_m),
    .I0(a[4]), .I1(b[12]), .I2(n14_R3x2_4), .I3(n27_R3x3_2), .I4(n78_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u52 (.O6(n81_ch0_17_p), .O5(n82_ch0_17_m),
    .I0(a[4]), .I1(b[13]), .I2(n20_R3x2_0), .I3(n28_R3x3_3), .I4(n80_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u53 (.O6(n83_ch0_18_p), .O5(n84_ch0_18_m),
    .I0(a[4]), .I1(b[14]), .I2(n21_R3x2_1), .I3(n29_R3x3_4), .I4(n82_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u54 (.O6(n85_ch0_19_p), .O5(n86_ch0_19_m),
    .I0(a[4]), .I1(b[15]), .I2(a[5]), .I3(b[14]), .I4(n84_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u55 (.O6(n87_ch0_20_p), .O5(n88_ch0_20_m),
    .I0(a[5]), .I1(b[15]), .I2(a[6]), .I3(b[14]), .I4(n86_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u56 (.O6(n89_ch0_21_p), .O5(n90_ch0_21_m),
    .I0(a[6]), .I1(b[15]), .I2(a[7]), .I3(b[14]), .I4(n88_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u57 (.O6(n91_ch0_22_p), .O5(n92_ch0_22_m),
    .I0(a[7]), .I1(b[15]), .I2(a[8]), .I3(b[14]), .I4(n90_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u58 (.O6(n93_ch0_23_p), .O5(n94_ch0_23_m),
    .I0(a[8]), .I1(b[15]), .I2(a[9]), .I3(b[14]), .I4(n92_ch0_22_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u59 (.O6(n95_ch0_24_p), .O5(n96_ch0_24_m),
    .I0(a[9]), .I1(b[15]), .I2(a[10]), .I3(b[14]), .I4(n94_ch0_23_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u60 (.O(n97_ch0_25_p),
    .I0(n96_ch0_24_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u61 (.O6(n138_ch0_5_p), .O5(n139_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u62 (.O6(n140_ch0_6_p), .O5(n141_ch0_6_m),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(n139_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u63 (.O6(n142_ch0_7_p), .O5(n143_ch0_7_m),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n141_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u64 (.O6(n144_ch0_8_p), .O5(n145_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n143_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u65 (.O6(n146_ch0_9_p), .O5(n147_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n145_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u66 (.O6(n148_ch0_10_p), .O5(n149_ch0_10_m),
    .I0(a[3]), .I1(b[7]), .I2(n1_R2x1_0), .I3(n31_R3x3_0), .I4(n147_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u67 (.O6(n150_ch0_11_p), .O5(n151_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(n2_R2x1_1), .I3(n32_R3x3_1), .I4(n149_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u68 (.O6(n152_ch0_12_p), .O5(n153_ch0_12_m),
    .I0(a[3]), .I1(b[9]), .I2(n3_R2x1_0), .I3(n10_R3x2_0), .I4(n151_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u69 (.O6(n154_ch0_13_p), .O5(n155_ch0_13_m),
    .I0(a[1]), .I1(b[12]), .I2(n34_R3x3_3), .I3(n37_R3x3_0), .I4(n153_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u70 (.O6(n156_ch0_14_p), .O5(n157_ch0_14_m),
    .I0(a[2]), .I1(b[12]), .I2(n35_R3x3_4), .I3(n38_R3x3_1), .I4(n155_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u71 (.O6(n158_ch0_15_p), .O5(n159_ch0_15_m),
    .I0(a[3]), .I1(b[12]), .I2(n36_R3x3_5), .I3(n39_R3x3_2), .I4(n157_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u72 (.O6(n160_ch0_16_p), .O5(n161_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(n40_R3x3_3), .I3(n43_R3x3_0), .I4(n159_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n162_ch0_17_p), .O5(n163_ch0_17_m),
    .I0(a[5]), .I1(b[12]), .I2(n41_R3x3_4), .I3(n44_R3x3_1), .I4(n161_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n164_ch0_18_p), .O5(n165_ch0_18_m),
    .I0(a[5]), .I1(b[13]), .I2(n42_R3x3_5), .I3(n45_R3x3_2), .I4(n163_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u75 (.O6(n166_ch0_19_p), .O5(n167_ch0_19_m),
    .I0(a[6]), .I1(b[13]), .I2(n22_R3x2_2), .I3(n30_R3x3_5), .I4(n165_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u76 (.O6(n168_ch0_20_p), .O5(n169_ch0_20_m),
    .I0(a[7]), .I1(b[13]), .I2(n15_R3x2_0), .I3(n23_R3x2_3), .I4(n167_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u77 (.O6(n170_ch0_21_p), .O5(n171_ch0_21_m),
    .I0(a[10]), .I1(b[11]), .I2(n16_R3x2_1), .I3(n24_R3x2_4), .I4(n169_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u78 (.O6(n172_ch0_22_p), .O5(n173_ch0_22_m),
    .I0(a[11]), .I1(b[11]), .I2(a[12]), .I3(b[10]), .I4(n171_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u79 (.O6(n174_ch0_23_p), .O5(n175_ch0_23_m),
    .I0(a[11]), .I1(b[12]), .I2(a[12]), .I3(b[11]), .I4(n173_ch0_22_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u80 (.O6(n176_ch0_24_p), .O5(n177_ch0_24_m),
    .I0(a[11]), .I1(b[13]), .I2(a[12]), .I3(b[12]), .I4(n175_ch0_23_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u81 (.O6(n178_ch0_25_p), .O5(n179_ch0_25_m),
    .I0(a[10]), .I1(b[15]), .I2(a[11]), .I3(b[14]), .I4(n177_ch0_24_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u82 (.O6(n180_ch0_26_p), .O5(n181_ch0_26_m),
    .I0(a[11]), .I1(b[15]), .I2(a[12]), .I3(b[14]), .I4(n179_ch0_25_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u83 (.O6(n182_ch0_27_p), .O5(n183_ch0_27_m),
    .I0(a[12]), .I1(b[15]), .I2(a[13]), .I3(b[14]), .I4(n181_ch0_26_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u84 (.O(n184_ch0_28_p),
    .I0(n183_ch0_27_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u85 (.O6(n233_C2o0g_0), .O5(n234_C2o0g_1),
    .I0(a[13]), .I1(b[13]), .I2(a[14]), .I3(b[12]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u86 (.O6(n235_C2o1g_0), .O5(n236_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n9_R3x2_4), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u87 (.O6(n237_C2o1g_0), .O5(n238_C2o1g_1),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n55_R4x1_0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u88 (.O6(n239_C2o1g_0), .O5(n240_C2o1g_1),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n56_R4x1_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u89 (.O6(n241_C2o1g_0), .O5(n242_C2o1g_1),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n57_R4x1_2), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u90 (.O6(n243_C2o1g_0), .O5(n244_C2o1g_1),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n58_R4x1_3), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u91 (.O6(n245_C2o1g_0), .O5(n246_C2o1g_1),
    .I0(a[4]), .I1(b[8]), .I2(a[6]), .I3(b[6]), .I4(n33_R3x3_2), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u92 (.O6(n247_C2o1g_0), .O5(n248_C2o1g_1),
    .I0(a[4]), .I1(b[9]), .I2(a[5]), .I3(b[8]), .I4(n49_R3x3_0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u93 (.O6(n249_C2o1g_0), .O5(n250_C2o1g_1),
    .I0(a[5]), .I1(b[9]), .I2(a[6]), .I3(b[8]), .I4(n50_R3x3_1), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u94 (.O6(n251_C2o1g_0), .O5(n252_C2o1g_1),
    .I0(a[5]), .I1(b[10]), .I2(a[6]), .I3(b[9]), .I4(n51_R3x3_2), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u95 (.O6(n253_C2o1g_0), .O5(n254_C2o1g_1),
    .I0(a[6]), .I1(b[10]), .I2(a[7]), .I3(b[9]), .I4(n52_R3x3_3), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u96 (.O6(n255_C2o1g_0), .O5(n256_C2o1g_1),
    .I0(a[6]), .I1(b[11]), .I2(a[7]), .I3(b[10]), .I4(n53_R3x3_4), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u97 (.O6(n257_C2o1g_0), .O5(n258_C2o1g_1),
    .I0(a[6]), .I1(b[12]), .I2(a[7]), .I3(b[11]), .I4(n54_R3x3_5), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u98 (.O6(n259_C2o1g_0), .O5(n260_C2o1g_1),
    .I0(a[7]), .I1(b[12]), .I2(a[8]), .I3(b[11]), .I4(n46_R3x3_3), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u99 (.O6(n261_C2o1g_0), .O5(n262_C2o1g_1),
    .I0(a[9]), .I1(b[11]), .I2(a[11]), .I3(b[9]), .I4(n47_R3x3_4), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u100 (.O6(n263_C2o1g_0), .O5(n264_C2o1g_1),
    .I0(a[11]), .I1(b[10]), .I2(a[12]), .I3(b[9]), .I4(n48_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u101 (.O6(n265_ch1_3_p), .O5(n266_ch1_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u102 (.O6(n267_ch1_4_p), .O5(n268_ch1_4_m),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n266_ch1_3_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u103 (.O6(n269_ch1_5_p), .O5(n270_ch1_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n185_sum0_5), .I3(n268_ch1_4_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u104 (.O6(n271_ch1_6_p), .O5(n272_ch1_6_m),
    .I0(a[4]), .I1(b[2]), .I2(a[5]), .I3(b[1]), .I4(n270_ch1_5_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u105 (.O6(n273_ch1_7_p), .O5(n274_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n272_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u106 (.O6(n275_ch1_8_p), .O5(n276_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n102_sum0_8), .I3(n274_ch1_7_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u107 (.O6(n277_ch1_9_p), .O5(n278_ch1_9_m),
    .I0(a[6]), .I1(b[3]), .I2(n104_sum0_9), .I3(n193_sum0_9), .I4(n276_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u108 (.O6(n279_ch1_10_p), .O5(n280_ch1_10_m),
    .I0(a[6]), .I1(b[4]), .I2(n106_sum0_10), .I3(n195_sum0_10), .I4(n278_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u109 (.O6(n281_ch1_11_p), .O5(n282_ch1_11_m),
    .I0(a[6]), .I1(b[5]), .I2(n108_sum0_11), .I3(n197_sum0_11), .I4(n280_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u110 (.O6(n283_ch1_12_p), .O5(n284_ch1_12_m),
    .I0(a[7]), .I1(b[5]), .I2(n110_sum0_12), .I3(n199_sum0_12), .I4(n282_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u111 (.O6(n285_ch1_13_p), .O5(n286_ch1_13_m),
    .I0(a[7]), .I1(b[6]), .I2(n112_sum0_13), .I3(n201_sum0_13), .I4(n284_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u112 (.O6(n287_ch1_14_p), .O5(n288_ch1_14_m),
    .I0(a[7]), .I1(b[7]), .I2(n114_sum0_14), .I3(n203_sum0_14), .I4(n286_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u113 (.O6(n289_ch1_15_p), .O5(n290_ch1_15_m),
    .I0(a[7]), .I1(b[8]), .I2(n116_sum0_15), .I3(n205_sum0_15), .I4(n288_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u114 (.O6(n291_ch1_16_p), .O5(n292_ch1_16_m),
    .I0(a[11]), .I1(b[5]), .I2(n118_sum0_16), .I3(n207_sum0_16), .I4(n290_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u115 (.O6(n293_ch1_17_p), .O5(n294_ch1_17_m),
    .I0(a[11]), .I1(b[6]), .I2(n120_sum0_17), .I3(n209_sum0_17), .I4(n292_ch1_16_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u116 (.O6(n295_ch1_18_p), .O5(n296_ch1_18_m),
    .I0(a[11]), .I1(b[7]), .I2(n122_sum0_18), .I3(n211_sum0_18), .I4(n294_ch1_17_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u117 (.O6(n297_ch1_19_p), .O5(n298_ch1_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n124_sum0_19), .I3(n213_sum0_19), .I4(n296_ch1_18_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u118 (.O6(n299_ch1_20_p), .O5(n300_ch1_20_m),
    .I0(a[12]), .I1(b[8]), .I2(n126_sum0_20), .I3(n215_sum0_20), .I4(n298_ch1_19_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u119 (.O6(n301_ch1_21_p), .O5(n302_ch1_21_m),
    .I0(a[13]), .I1(b[8]), .I2(n128_sum0_21), .I3(n217_sum0_21), .I4(n300_ch1_20_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u120 (.O6(n303_ch1_22_p), .O5(n304_ch1_22_m),
    .I0(a[13]), .I1(b[9]), .I2(n17_R3x2_2), .I3(n130_sum0_22), .I4(n302_ch1_21_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u121 (.O6(n305_ch1_23_p), .O5(n306_ch1_23_m),
    .I0(a[13]), .I1(b[10]), .I2(n18_R3x2_3), .I3(n132_sum0_23), .I4(n304_ch1_22_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u122 (.O6(n307_ch1_24_p), .O5(n308_ch1_24_m),
    .I0(a[13]), .I1(b[11]), .I2(n19_R3x2_4), .I3(n134_sum0_24), .I4(n306_ch1_23_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u123 (.O6(n309_ch1_25_p), .O5(n310_ch1_25_m),
    .I0(a[12]), .I1(b[13]), .I2(a[13]), .I3(b[12]), .I4(n308_ch1_24_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u124 (.O(n311_ch1_26_p),
    .I0(n310_ch1_25_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u125 (.O6(n360_ch1_6_p), .O5(n361_ch1_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n98_sum0_6), .I3(n187_sum0_6), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u126 (.O6(n362_ch1_7_p), .O5(n363_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n100_sum0_7), .I3(n189_sum0_7), .I4(n361_ch1_6_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969688888888)) u127 (.O6(n364_ch1_8_p), .O5(n365_ch1_8_m),
    .I0(n191_sum0_8), .I1(n237_C2o1g_0), .I2(n363_ch1_7_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u128 (.O6(n366_ch1_9_p), .O5(n367_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n238_C2o1g_1), .I3(n239_C2o1g_0), .I4(n365_ch1_8_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u129 (.O6(n368_ch1_10_p), .O5(n369_ch1_10_m),
    .I0(a[7]), .I1(b[3]), .I2(n240_C2o1g_1), .I3(n241_C2o1g_0), .I4(n367_ch1_9_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u130 (.O6(n370_ch1_11_p), .O5(n371_ch1_11_m),
    .I0(a[7]), .I1(b[4]), .I2(n242_C2o1g_1), .I3(n243_C2o1g_0), .I4(n369_ch1_10_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u131 (.O6(n372_ch1_12_p), .O5(n373_ch1_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n244_C2o1g_1), .I3(n245_C2o1g_0), .I4(n371_ch1_11_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u132 (.O6(n374_ch1_13_p), .O5(n375_ch1_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n246_C2o1g_1), .I3(n247_C2o1g_0), .I4(n373_ch1_12_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u133 (.O6(n376_ch1_14_p), .O5(n377_ch1_14_m),
    .I0(a[11]), .I1(b[3]), .I2(n248_C2o1g_1), .I3(n249_C2o1g_0), .I4(n375_ch1_13_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u134 (.O6(n378_ch1_15_p), .O5(n379_ch1_15_m),
    .I0(a[11]), .I1(b[4]), .I2(n250_C2o1g_1), .I3(n251_C2o1g_0), .I4(n377_ch1_14_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u135 (.O6(n380_ch1_16_p), .O5(n381_ch1_16_m),
    .I0(a[12]), .I1(b[4]), .I2(n252_C2o1g_1), .I3(n253_C2o1g_0), .I4(n379_ch1_15_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u136 (.O6(n382_ch1_17_p), .O5(n383_ch1_17_m),
    .I0(a[12]), .I1(b[5]), .I2(n254_C2o1g_1), .I3(n255_C2o1g_0), .I4(n381_ch1_16_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u137 (.O6(n384_ch1_18_p), .O5(n385_ch1_18_m),
    .I0(a[12]), .I1(b[6]), .I2(n256_C2o1g_1), .I3(n257_C2o1g_0), .I4(n383_ch1_17_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u138 (.O6(n386_ch1_19_p), .O5(n387_ch1_19_m),
    .I0(a[12]), .I1(b[7]), .I2(n258_C2o1g_1), .I3(n259_C2o1g_0), .I4(n385_ch1_18_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u139 (.O6(n388_ch1_20_p), .O5(n389_ch1_20_m),
    .I0(a[13]), .I1(b[7]), .I2(n260_C2o1g_1), .I3(n261_C2o1g_0), .I4(n387_ch1_19_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u140 (.O6(n390_ch1_21_p), .O5(n391_ch1_21_m),
    .I0(a[14]), .I1(b[7]), .I2(n262_C2o1g_1), .I3(n263_C2o1g_0), .I4(n389_ch1_20_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u141 (.O6(n392_ch1_22_p), .O5(n393_ch1_22_m),
    .I0(a[14]), .I1(b[8]), .I2(n219_sum0_22), .I3(n264_C2o1g_1), .I4(n391_ch1_21_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u142 (.O6(n394_ch1_23_p), .O5(n395_ch1_23_m),
    .I0(a[14]), .I1(b[9]), .I2(n221_sum0_23), .I3(n393_ch1_22_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u143 (.O6(n396_ch1_24_p), .O5(n397_ch1_24_m),
    .I0(a[14]), .I1(b[10]), .I2(n223_sum0_24), .I3(n395_ch1_23_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u144 (.O6(n398_ch1_25_p), .O5(n399_ch1_25_m),
    .I0(a[14]), .I1(b[11]), .I2(n136_sum0_25), .I3(n225_sum0_25), .I4(n397_ch1_24_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u145 (.O6(n400_ch1_26_p), .O5(n401_ch1_26_m),
    .I0(n137_co0_25), .I1(n227_sum0_26), .I2(n233_C2o0g_0), .I3(n399_ch1_25_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u146 (.O6(n402_ch1_27_p), .O5(n403_ch1_27_m),
    .I0(a[14]), .I1(b[13]), .I2(n229_sum0_27), .I3(n234_C2o0g_1), .I4(n401_ch1_26_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u147 (.O6(n404_ch1_28_p), .O5(n405_ch1_28_m),
    .I0(a[13]), .I1(b[15]), .I2(a[14]), .I3(b[14]), .I4(n403_ch1_27_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u148 (.O(n406_ch1_29_p),
    .I0(n405_ch1_28_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n455_C2o1g_0), .O5(n456_C2o1g_1),
    .I0(a[3]), .I1(b[2]), .I2(a[4]), .I3(b[1]), .I4(n236_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n457_C2o1g_0), .O5(n458_C2o1g_1),
    .I0(a[14]), .I1(b[15]), .I2(a[15]), .I3(b[14]), .I4(n232_co0_28), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h7878787880808080)) u151 (.O6(n459_ch2_2_p), .O5(n460_ch2_2_m),
    .I0(a[0]), .I1(b[2]), .I2(n7_R3x2_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u152 (.O6(n461_ch2_3_p), .O5(n462_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n8_R3x2_3), .I3(n312_sum1_3), .I4(n460_ch2_2_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u153 (.O6(n463_ch2_4_p), .O5(n464_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n235_C2o1g_0), .I3(n314_sum1_4), .I4(n462_ch2_3_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u154 (.O6(n465_ch2_5_p), .O5(n466_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n316_sum1_5), .I3(n455_C2o1g_0), .I4(n464_ch2_4_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u155 (.O6(n467_ch2_6_p), .O5(n468_ch2_6_m),
    .I0(n318_sum1_6), .I1(n407_sum1_6), .I2(n456_C2o1g_1), .I3(n466_ch2_5_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u156 (.O6(n469_ch2_7_p), .O5(n470_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n320_sum1_7), .I3(n409_sum1_7), .I4(n468_ch2_6_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u157 (.O6(n471_ch2_8_p), .O5(n472_ch2_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n322_sum1_8), .I3(n411_sum1_8), .I4(n470_ch2_7_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u158 (.O6(n473_ch2_9_p), .O5(n474_ch2_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n324_sum1_9), .I3(n413_sum1_9), .I4(n472_ch2_8_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u159 (.O6(n475_ch2_10_p), .O5(n476_ch2_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n326_sum1_10), .I3(n415_sum1_10), .I4(n474_ch2_9_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u160 (.O6(n477_ch2_11_p), .O5(n478_ch2_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n328_sum1_11), .I3(n417_sum1_11), .I4(n476_ch2_10_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u161 (.O6(n479_ch2_12_p), .O5(n480_ch2_12_m),
    .I0(a[12]), .I1(b[0]), .I2(n330_sum1_12), .I3(n419_sum1_12), .I4(n478_ch2_11_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u162 (.O6(n481_ch2_13_p), .O5(n482_ch2_13_m),
    .I0(a[13]), .I1(b[0]), .I2(n332_sum1_13), .I3(n421_sum1_13), .I4(n480_ch2_12_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u163 (.O6(n483_ch2_14_p), .O5(n484_ch2_14_m),
    .I0(a[14]), .I1(b[0]), .I2(n334_sum1_14), .I3(n423_sum1_14), .I4(n482_ch2_13_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u164 (.O6(n485_ch2_15_p), .O5(n486_ch2_15_m),
    .I0(a[15]), .I1(b[0]), .I2(n336_sum1_15), .I3(n425_sum1_15), .I4(n484_ch2_14_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u165 (.O6(n487_ch2_16_p), .O5(n488_ch2_16_m),
    .I0(a[15]), .I1(b[1]), .I2(n338_sum1_16), .I3(n427_sum1_16), .I4(n486_ch2_15_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u166 (.O6(n489_ch2_17_p), .O5(n490_ch2_17_m),
    .I0(a[15]), .I1(b[2]), .I2(n340_sum1_17), .I3(n429_sum1_17), .I4(n488_ch2_16_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u167 (.O6(n491_ch2_18_p), .O5(n492_ch2_18_m),
    .I0(a[15]), .I1(b[3]), .I2(n342_sum1_18), .I3(n431_sum1_18), .I4(n490_ch2_17_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u168 (.O6(n493_ch2_19_p), .O5(n494_ch2_19_m),
    .I0(a[13]), .I1(b[6]), .I2(n344_sum1_19), .I3(n433_sum1_19), .I4(n492_ch2_18_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u169 (.O6(n495_ch2_20_p), .O5(n496_ch2_20_m),
    .I0(a[14]), .I1(b[6]), .I2(n346_sum1_20), .I3(n435_sum1_20), .I4(n494_ch2_19_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u170 (.O6(n497_ch2_21_p), .O5(n498_ch2_21_m),
    .I0(a[15]), .I1(b[6]), .I2(n348_sum1_21), .I3(n437_sum1_21), .I4(n496_ch2_20_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u171 (.O6(n499_ch2_22_p), .O5(n500_ch2_22_m),
    .I0(a[15]), .I1(b[7]), .I2(n350_sum1_22), .I3(n439_sum1_22), .I4(n498_ch2_21_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u172 (.O6(n501_ch2_23_p), .O5(n502_ch2_23_m),
    .I0(a[15]), .I1(b[8]), .I2(n352_sum1_23), .I3(n441_sum1_23), .I4(n500_ch2_22_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u173 (.O6(n503_ch2_24_p), .O5(n504_ch2_24_m),
    .I0(a[15]), .I1(b[9]), .I2(n354_sum1_24), .I3(n443_sum1_24), .I4(n502_ch2_23_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u174 (.O6(n505_ch2_25_p), .O5(n506_ch2_25_m),
    .I0(a[15]), .I1(b[10]), .I2(n356_sum1_25), .I3(n445_sum1_25), .I4(n504_ch2_24_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u175 (.O6(n507_ch2_26_p), .O5(n508_ch2_26_m),
    .I0(a[15]), .I1(b[11]), .I2(n358_sum1_26), .I3(n447_sum1_26), .I4(n506_ch2_25_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u176 (.O6(n509_ch2_27_p), .O5(n510_ch2_27_m),
    .I0(a[15]), .I1(b[12]), .I2(n359_co1_26), .I3(n449_sum1_27), .I4(n508_ch2_26_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u177 (.O6(n511_ch2_28_p), .O5(n512_ch2_28_m),
    .I0(a[15]), .I1(b[13]), .I2(n231_sum0_28), .I3(n451_sum1_28), .I4(n510_ch2_27_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969688888888)) u178 (.O6(n513_ch2_29_p), .O5(n514_ch2_29_m),
    .I0(n453_sum1_29), .I1(n457_C2o1g_0), .I2(n512_ch2_28_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u179 (.O6(n515_ch2_30_p), .O5(n516_ch2_30_m),
    .I0(a[15]), .I1(b[15]), .I2(n454_co1_29), .I3(n458_C2o1g_1), .I4(n514_ch2_29_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u180 (.O(n517_ch2_31_p),
    .I0(n516_ch2_30_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_6_19_0 (
    .CO({n113_co0_13,n111_co0_12,n109_co0_11,n107_co0_10,n105_co0_9,n103_co0_8,n101_co0_7,n99_co0_6}), .O({n112_sum0_13,n110_sum0_12,n108_sum0_11,n106_sum0_10,n104_sum0_9,n102_sum0_8,n100_sum0_7,n98_sum0_6}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n72_ch0_12_m,n70_ch0_11_m,n68_ch0_10_m,n66_ch0_9_m,n64_ch0_8_m,n62_ch0_7_m,n60_ch0_6_m,1'b0}), .S({n73_ch0_13_p,n71_ch0_12_p,n69_ch0_11_p,n67_ch0_10_p,n65_ch0_9_p,n63_ch0_8_p,n61_ch0_7_p,n59_ch0_6_p}));
  (* RLOC = "X0Y1", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_6_19_8 (
    .CO({n129_co0_21,n127_co0_20,n125_co0_19,n123_co0_18,n121_co0_17,n119_co0_16,n117_co0_15,n115_co0_14}), .O({n128_sum0_21,n126_sum0_20,n124_sum0_19,n122_sum0_18,n120_sum0_17,n118_sum0_16,n116_sum0_15,n114_sum0_14}),
    .CI(n113_co0_13), .CI_TOP(1'b0), .DI({n88_ch0_20_m,n86_ch0_19_m,n84_ch0_18_m,n82_ch0_17_m,n80_ch0_16_m,n78_ch0_15_m,n76_ch0_14_m,n74_ch0_13_m}), .S({n89_ch0_21_p,n87_ch0_20_p,n85_ch0_19_p,n83_ch0_18_p,n81_ch0_17_p,n79_ch0_16_p,n77_ch0_15_p,n75_ch0_14_p}));
  wire cy_0_6_19_16_pad_o4, cy_0_6_19_16_pad_c4;
  wire cy_0_6_19_16_pad_o5, cy_0_6_19_16_pad_c5;
  wire cy_0_6_19_16_pad_o6, cy_0_6_19_16_pad_c6;
  wire cy_0_6_19_16_pad_o7, cy_0_6_19_16_pad_c7;
  (* RLOC = "X0Y2", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_6_19_16 (
    .CO({cy_0_6_19_16_pad_c7,cy_0_6_19_16_pad_c6,cy_0_6_19_16_pad_c5,cy_0_6_19_16_pad_c4,n137_co0_25,n135_co0_24,n133_co0_23,n131_co0_22}), .O({cy_0_6_19_16_pad_o7,cy_0_6_19_16_pad_o6,cy_0_6_19_16_pad_o5,cy_0_6_19_16_pad_o4,n136_sum0_25,n134_sum0_24,n132_sum0_23,n130_sum0_22}),
    .CI(n129_co0_21), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,n96_ch0_24_m,n94_ch0_23_m,n92_ch0_22_m,n90_ch0_21_m}), .S({n7_R3x2_2,n5_R3x2_0,n3_R2x1_0,n1_R2x1_0,n97_ch0_25_p,n95_ch0_24_p,n93_ch0_23_p,n91_ch0_22_p}));
  (* RLOC = "X0Y3", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_5_23_0 (
    .CO({n200_co0_12,n198_co0_11,n196_co0_10,n194_co0_9,n192_co0_8,n190_co0_7,n188_co0_6,n186_co0_5}), .O({n199_sum0_12,n197_sum0_11,n195_sum0_10,n193_sum0_9,n191_sum0_8,n189_sum0_7,n187_sum0_6,n185_sum0_5}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n151_ch0_11_m,n149_ch0_10_m,n147_ch0_9_m,n145_ch0_8_m,n143_ch0_7_m,n141_ch0_6_m,n139_ch0_5_m,1'b0}), .S({n152_ch0_12_p,n150_ch0_11_p,n148_ch0_10_p,n146_ch0_9_p,n144_ch0_8_p,n142_ch0_7_p,n140_ch0_6_p,n138_ch0_5_p}));
  (* RLOC = "X0Y4", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_5_23_8 (
    .CO({n216_co0_20,n214_co0_19,n212_co0_18,n210_co0_17,n208_co0_16,n206_co0_15,n204_co0_14,n202_co0_13}), .O({n215_sum0_20,n213_sum0_19,n211_sum0_18,n209_sum0_17,n207_sum0_16,n205_sum0_15,n203_sum0_14,n201_sum0_13}),
    .CI(n200_co0_12), .CI_TOP(1'b0), .DI({n167_ch0_19_m,n165_ch0_18_m,n163_ch0_17_m,n161_ch0_16_m,n159_ch0_15_m,n157_ch0_14_m,n155_ch0_13_m,n153_ch0_12_m}), .S({n168_ch0_20_p,n166_ch0_19_p,n164_ch0_18_p,n162_ch0_17_p,n160_ch0_16_p,n158_ch0_15_p,n156_ch0_14_p,n154_ch0_13_p}));
  (* RLOC = "X0Y5", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_5_23_16 (
    .CO({n232_co0_28,n230_co0_27,n228_co0_26,n226_co0_25,n224_co0_24,n222_co0_23,n220_co0_22,n218_co0_21}), .O({n231_sum0_28,n229_sum0_27,n227_sum0_26,n225_sum0_25,n223_sum0_24,n221_sum0_23,n219_sum0_22,n217_sum0_21}),
    .CI(n216_co0_20), .CI_TOP(1'b0), .DI({n183_ch0_27_m,n181_ch0_26_m,n179_ch0_25_m,n177_ch0_24_m,n175_ch0_23_m,n173_ch0_22_m,n171_ch0_21_m,n169_ch0_20_m}), .S({n184_ch0_28_p,n182_ch0_27_p,n180_ch0_26_p,n178_ch0_25_p,n176_ch0_24_p,n174_ch0_23_p,n172_ch0_22_p,n170_ch0_21_p}));
  (* RLOC = "X1Y0", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_0 (
    .CO({n327_co1_10,n325_co1_9,n323_co1_8,n321_co1_7,n319_co1_6,n317_co1_5,n315_co1_4,n313_co1_3}), .O({n326_sum1_10,n324_sum1_9,n322_sum1_8,n320_sum1_7,n318_sum1_6,n316_sum1_5,n314_sum1_4,n312_sum1_3}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n278_ch1_9_m,n276_ch1_8_m,n274_ch1_7_m,n272_ch1_6_m,n270_ch1_5_m,n268_ch1_4_m,n266_ch1_3_m,1'b0}), .S({n279_ch1_10_p,n277_ch1_9_p,n275_ch1_8_p,n273_ch1_7_p,n271_ch1_6_p,n269_ch1_5_p,n267_ch1_4_p,n265_ch1_3_p}));
  (* RLOC = "X1Y1", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_8 (
    .CO({n343_co1_18,n341_co1_17,n339_co1_16,n337_co1_15,n335_co1_14,n333_co1_13,n331_co1_12,n329_co1_11}), .O({n342_sum1_18,n340_sum1_17,n338_sum1_16,n336_sum1_15,n334_sum1_14,n332_sum1_13,n330_sum1_12,n328_sum1_11}),
    .CI(n327_co1_10), .CI_TOP(1'b0), .DI({n294_ch1_17_m,n292_ch1_16_m,n290_ch1_15_m,n288_ch1_14_m,n286_ch1_13_m,n284_ch1_12_m,n282_ch1_11_m,n280_ch1_10_m}), .S({n295_ch1_18_p,n293_ch1_17_p,n291_ch1_16_p,n289_ch1_15_p,n287_ch1_14_p,n285_ch1_13_p,n283_ch1_12_p,n281_ch1_11_p}));
  (* RLOC = "X1Y2", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_16 (
    .CO({n359_co1_26,n357_co1_25,n355_co1_24,n353_co1_23,n351_co1_22,n349_co1_21,n347_co1_20,n345_co1_19}), .O({n358_sum1_26,n356_sum1_25,n354_sum1_24,n352_sum1_23,n350_sum1_22,n348_sum1_21,n346_sum1_20,n344_sum1_19}),
    .CI(n343_co1_18), .CI_TOP(1'b0), .DI({n310_ch1_25_m,n308_ch1_24_m,n306_ch1_23_m,n304_ch1_22_m,n302_ch1_21_m,n300_ch1_20_m,n298_ch1_19_m,n296_ch1_18_m}), .S({n311_ch1_26_p,n309_ch1_25_p,n307_ch1_24_p,n305_ch1_23_p,n303_ch1_22_p,n301_ch1_21_p,n299_ch1_20_p,n297_ch1_19_p}));
  (* RLOC = "X1Y3", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_6_23_0 (
    .CO({n422_co1_13,n420_co1_12,n418_co1_11,n416_co1_10,n414_co1_9,n412_co1_8,n410_co1_7,n408_co1_6}), .O({n421_sum1_13,n419_sum1_12,n417_sum1_11,n415_sum1_10,n413_sum1_9,n411_sum1_8,n409_sum1_7,n407_sum1_6}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n373_ch1_12_m,n371_ch1_11_m,n369_ch1_10_m,n367_ch1_9_m,n365_ch1_8_m,n363_ch1_7_m,n361_ch1_6_m,1'b0}), .S({n374_ch1_13_p,n372_ch1_12_p,n370_ch1_11_p,n368_ch1_10_p,n366_ch1_9_p,n364_ch1_8_p,n362_ch1_7_p,n360_ch1_6_p}));
  (* RLOC = "X1Y4", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_6_23_8 (
    .CO({n438_co1_21,n436_co1_20,n434_co1_19,n432_co1_18,n430_co1_17,n428_co1_16,n426_co1_15,n424_co1_14}), .O({n437_sum1_21,n435_sum1_20,n433_sum1_19,n431_sum1_18,n429_sum1_17,n427_sum1_16,n425_sum1_15,n423_sum1_14}),
    .CI(n422_co1_13), .CI_TOP(1'b0), .DI({n389_ch1_20_m,n387_ch1_19_m,n385_ch1_18_m,n383_ch1_17_m,n381_ch1_16_m,n379_ch1_15_m,n377_ch1_14_m,n375_ch1_13_m}), .S({n390_ch1_21_p,n388_ch1_20_p,n386_ch1_19_p,n384_ch1_18_p,n382_ch1_17_p,n380_ch1_16_p,n378_ch1_15_p,n376_ch1_14_p}));
  (* RLOC = "X1Y5", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_6_23_16 (
    .CO({n454_co1_29,n452_co1_28,n450_co1_27,n448_co1_26,n446_co1_25,n444_co1_24,n442_co1_23,n440_co1_22}), .O({n453_sum1_29,n451_sum1_28,n449_sum1_27,n447_sum1_26,n445_sum1_25,n443_sum1_24,n441_sum1_23,n439_sum1_22}),
    .CI(n438_co1_21), .CI_TOP(1'b0), .DI({n405_ch1_28_m,n403_ch1_27_m,n401_ch1_26_m,n399_ch1_25_m,n397_ch1_24_m,n395_ch1_23_m,n393_ch1_22_m,n391_ch1_21_m}), .S({n406_ch1_29_p,n404_ch1_28_p,n402_ch1_27_p,n400_ch1_26_p,n398_ch1_25_p,n396_ch1_24_p,n394_ch1_23_p,n392_ch1_22_p}));
  (* RLOC = "X2Y0", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_29_0 (
    .CO({n533_co2_9,n531_co2_8,n529_co2_7,n527_co2_6,n525_co2_5,n523_co2_4,n521_co2_3,n519_co2_2}), .O({n532_sum2_9,n530_sum2_8,n528_sum2_7,n526_sum2_6,n524_sum2_5,n522_sum2_4,n520_sum2_3,n518_sum2_2}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n472_ch2_8_m,n470_ch2_7_m,n468_ch2_6_m,n466_ch2_5_m,n464_ch2_4_m,n462_ch2_3_m,n460_ch2_2_m,1'b0}), .S({n473_ch2_9_p,n471_ch2_8_p,n469_ch2_7_p,n467_ch2_6_p,n465_ch2_5_p,n463_ch2_4_p,n461_ch2_3_p,n459_ch2_2_p}));
  (* RLOC = "X2Y1", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_29_8 (
    .CO({n549_co2_17,n547_co2_16,n545_co2_15,n543_co2_14,n541_co2_13,n539_co2_12,n537_co2_11,n535_co2_10}), .O({n548_sum2_17,n546_sum2_16,n544_sum2_15,n542_sum2_14,n540_sum2_13,n538_sum2_12,n536_sum2_11,n534_sum2_10}),
    .CI(n533_co2_9), .CI_TOP(1'b0), .DI({n488_ch2_16_m,n486_ch2_15_m,n484_ch2_14_m,n482_ch2_13_m,n480_ch2_12_m,n478_ch2_11_m,n476_ch2_10_m,n474_ch2_9_m}), .S({n489_ch2_17_p,n487_ch2_16_p,n485_ch2_15_p,n483_ch2_14_p,n481_ch2_13_p,n479_ch2_12_p,n477_ch2_11_p,n475_ch2_10_p}));
  (* RLOC = "X2Y2", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_29_16 (
    .CO({n565_co2_25,n563_co2_24,n561_co2_23,n559_co2_22,n557_co2_21,n555_co2_20,n553_co2_19,n551_co2_18}), .O({n564_sum2_25,n562_sum2_24,n560_sum2_23,n558_sum2_22,n556_sum2_21,n554_sum2_20,n552_sum2_19,n550_sum2_18}),
    .CI(n549_co2_17), .CI_TOP(1'b0), .DI({n504_ch2_24_m,n502_ch2_23_m,n500_ch2_22_m,n498_ch2_21_m,n496_ch2_20_m,n494_ch2_19_m,n492_ch2_18_m,n490_ch2_17_m}), .S({n505_ch2_25_p,n503_ch2_24_p,n501_ch2_23_p,n499_ch2_22_p,n497_ch2_21_p,n495_ch2_20_p,n493_ch2_19_p,n491_ch2_18_p}));
  wire cy_2_2_29_24_pad_o6, cy_2_2_29_24_pad_c6;
  wire cy_2_2_29_24_pad_o7, cy_2_2_29_24_pad_c7;
  (* RLOC = "X2Y3", U_SET = "sfdu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_2_29_24 (
    .CO({cy_2_2_29_24_pad_c7,cy_2_2_29_24_pad_c6,n577_co2_31,n575_co2_30,n573_co2_29,n571_co2_28,n569_co2_27,n567_co2_26}), .O({cy_2_2_29_24_pad_o7,cy_2_2_29_24_pad_o6,n576_sum2_31,n574_sum2_30,n572_sum2_29,n570_sum2_28,n568_sum2_27,n566_sum2_26}),
    .CI(n565_co2_25), .CI_TOP(1'b0), .DI({1'b0,1'b0,n516_ch2_30_m,n514_ch2_29_m,n512_ch2_28_m,n510_ch2_27_m,n508_ch2_26_m,n506_ch2_25_m}), .S({n10_R3x2_0,n9_R3x2_4,n517_ch2_31_p,n515_ch2_30_p,n513_ch2_29_p,n511_ch2_28_p,n509_ch2_27_p,n507_ch2_26_p}));
  assign r[0] = n5_R3x2_0;
  assign r[1] = n6_R3x2_1;
  assign r[2] = n518_sum2_2;
  assign r[3] = n520_sum2_3;
  assign r[4] = n522_sum2_4;
  assign r[5] = n524_sum2_5;
  assign r[6] = n526_sum2_6;
  assign r[7] = n528_sum2_7;
  assign r[8] = n530_sum2_8;
  assign r[9] = n532_sum2_9;
  assign r[10] = n534_sum2_10;
  assign r[11] = n536_sum2_11;
  assign r[12] = n538_sum2_12;
  assign r[13] = n540_sum2_13;
  assign r[14] = n542_sum2_14;
  assign r[15] = n544_sum2_15;
  assign r[16] = n546_sum2_16;
  assign r[17] = n548_sum2_17;
  assign r[18] = n550_sum2_18;
  assign r[19] = n552_sum2_19;
  assign r[20] = n554_sum2_20;
  assign r[21] = n556_sum2_21;
  assign r[22] = n558_sum2_22;
  assign r[23] = n560_sum2_23;
  assign r[24] = n562_sum2_24;
  assign r[25] = n564_sum2_25;
  assign r[26] = n566_sum2_26;
  assign r[27] = n568_sum2_27;
  assign r[28] = n570_sum2_28;
  assign r[29] = n572_sum2_29;
  assign r[30] = n574_sum2_30;
  assign r[31] = n576_sum2_31;
endmodule
