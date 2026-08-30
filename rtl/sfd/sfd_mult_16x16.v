// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 181 LUT sites, 31 CARRY4
module sfd_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x3_0;
  wire n4_R2x3_1;
  wire n5_R2x3_2;
  wire n6_R2x3_3;
  wire n7_R2x3_4;
  wire n8_R2x3_0;
  wire n9_R2x3_1;
  wire n10_R2x3_2;
  wire n11_R2x3_3;
  wire n12_R2x3_4;
  wire n13_R2x3_0;
  wire n14_R2x3_1;
  wire n15_R2x3_2;
  wire n16_R2x3_3;
  wire n17_R2x3_4;
  wire n18_R3x2_0;
  wire n19_R3x2_1;
  wire n20_R3x2_2;
  wire n21_R3x2_3;
  wire n22_R3x2_4;
  wire n23_R3x3_0;
  wire n24_R3x3_1;
  wire n25_R3x3_2;
  wire n26_R3x3_3;
  wire n27_R3x3_4;
  wire n28_R3x3_5;
  wire n29_R3x3_0;
  wire n30_R3x3_1;
  wire n31_R3x3_2;
  wire n32_R3x3_3;
  wire n33_R3x3_4;
  wire n34_R3x3_5;
  wire n35_R3x3_0;
  wire n36_R3x3_1;
  wire n37_R3x3_2;
  wire n38_R3x3_3;
  wire n39_R3x3_4;
  wire n40_R3x3_5;
  wire n41_R3x3_0;
  wire n42_R3x3_1;
  wire n43_R3x3_2;
  wire n44_R3x3_3;
  wire n45_R3x3_4;
  wire n46_R3x3_5;
  wire n47_R3x3_0;
  wire n48_R3x3_1;
  wire n49_R3x3_2;
  wire n50_R3x3_3;
  wire n51_R3x3_4;
  wire n52_R3x3_5;
  wire n53_R3x3_0;
  wire n54_R3x3_1;
  wire n55_R3x3_2;
  wire n56_R3x3_3;
  wire n57_R3x3_4;
  wire n58_R3x3_5;
  wire n59_ch0_3_p;
  wire n60_ch0_3_m;
  wire n61_ch0_4_p;
  wire n62_ch0_4_m;
  wire n63_ch0_5_p;
  wire n64_ch0_5_m;
  wire n65_ch0_6_p;
  wire n66_ch0_6_m;
  wire n67_ch0_7_p;
  wire n68_ch0_7_m;
  wire n69_ch0_8_p;
  wire n70_ch0_8_m;
  wire n71_ch0_9_p;
  wire n72_ch0_9_m;
  wire n73_ch0_10_p;
  wire n74_ch0_10_m;
  wire n75_ch0_11_p;
  wire n76_ch0_11_m;
  wire n77_ch0_12_p;
  wire n78_ch0_12_m;
  wire n79_ch0_13_p;
  wire n80_ch0_13_m;
  wire n81_ch0_14_p;
  wire n82_ch0_14_m;
  wire n83_ch0_15_p;
  wire n84_ch0_15_m;
  wire n85_ch0_16_p;
  wire n86_ch0_16_m;
  wire n87_ch0_17_p;
  wire n88_ch0_17_m;
  wire n89_ch0_18_p;
  wire n90_ch0_18_m;
  wire n91_ch0_19_p;
  wire n92_ch0_19_m;
  wire n93_ch0_20_p;
  wire n94_ch0_20_m;
  wire n95_ch0_21_p;
  wire n96_ch0_21_m;
  wire n97_ch0_22_p;
  wire n98_ch0_22_m;
  wire n99_ch0_23_p;
  wire n100_ch0_23_m;
  wire n101_ch0_24_p;
  wire n102_ch0_24_m;
  wire n103_ch0_25_p;
  wire n104_ch0_25_m;
  wire n105_ch0_26_p;
  wire n154_ch0_5_p;
  wire n155_ch0_5_m;
  wire n156_ch0_6_p;
  wire n157_ch0_6_m;
  wire n158_ch0_7_p;
  wire n159_ch0_7_m;
  wire n160_ch0_8_p;
  wire n161_ch0_8_m;
  wire n162_ch0_9_p;
  wire n163_ch0_9_m;
  wire n164_ch0_10_p;
  wire n165_ch0_10_m;
  wire n166_ch0_11_p;
  wire n167_ch0_11_m;
  wire n168_ch0_12_p;
  wire n169_ch0_12_m;
  wire n170_ch0_13_p;
  wire n171_ch0_13_m;
  wire n172_ch0_14_p;
  wire n173_ch0_14_m;
  wire n174_ch0_15_p;
  wire n175_ch0_15_m;
  wire n176_ch0_16_p;
  wire n177_ch0_16_m;
  wire n178_ch0_17_p;
  wire n179_ch0_17_m;
  wire n180_ch0_18_p;
  wire n181_ch0_18_m;
  wire n182_ch0_19_p;
  wire n183_ch0_19_m;
  wire n184_ch0_20_p;
  wire n185_ch0_20_m;
  wire n186_ch0_21_p;
  wire n187_ch0_21_m;
  wire n188_ch0_22_p;
  wire n189_ch0_22_m;
  wire n190_ch0_23_p;
  wire n191_ch0_23_m;
  wire n192_ch0_24_p;
  wire n193_ch0_24_m;
  wire n194_ch0_25_p;
  wire n195_ch0_25_m;
  wire n196_ch0_26_p;
  wire n197_ch0_26_m;
  wire n198_ch0_27_p;
  wire n199_ch0_27_m;
  wire n200_ch0_28_p;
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
  wire n265_C2o1g_0;
  wire n266_C2o1g_1;
  wire n267_C2o1g_0;
  wire n268_C2o1g_1;
  wire n269_C2o1g_0;
  wire n270_C2o1g_1;
  wire n271_C2o1g_0;
  wire n272_C2o1g_1;
  wire n273_ch1_6_p;
  wire n274_ch1_6_m;
  wire n275_ch1_7_p;
  wire n276_ch1_7_m;
  wire n277_ch1_8_p;
  wire n278_ch1_8_m;
  wire n279_ch1_9_p;
  wire n280_ch1_9_m;
  wire n281_ch1_10_p;
  wire n282_ch1_10_m;
  wire n283_ch1_11_p;
  wire n284_ch1_11_m;
  wire n285_ch1_12_p;
  wire n286_ch1_12_m;
  wire n287_ch1_13_p;
  wire n288_ch1_13_m;
  wire n289_ch1_14_p;
  wire n290_ch1_14_m;
  wire n291_ch1_15_p;
  wire n292_ch1_15_m;
  wire n293_ch1_16_p;
  wire n294_ch1_16_m;
  wire n295_ch1_17_p;
  wire n296_ch1_17_m;
  wire n297_ch1_18_p;
  wire n298_ch1_18_m;
  wire n299_ch1_19_p;
  wire n300_ch1_19_m;
  wire n301_ch1_20_p;
  wire n302_ch1_20_m;
  wire n303_ch1_21_p;
  wire n304_ch1_21_m;
  wire n305_ch1_22_p;
  wire n306_ch1_22_m;
  wire n307_ch1_23_p;
  wire n308_ch1_23_m;
  wire n309_ch1_24_p;
  wire n310_ch1_24_m;
  wire n311_ch1_25_p;
  wire n352_ch1_6_p;
  wire n353_ch1_6_m;
  wire n354_ch1_7_p;
  wire n355_ch1_7_m;
  wire n356_ch1_8_p;
  wire n357_ch1_8_m;
  wire n358_ch1_9_p;
  wire n359_ch1_9_m;
  wire n360_ch1_10_p;
  wire n361_ch1_10_m;
  wire n362_ch1_11_p;
  wire n363_ch1_11_m;
  wire n364_ch1_12_p;
  wire n365_ch1_12_m;
  wire n366_ch1_13_p;
  wire n367_ch1_13_m;
  wire n368_ch1_14_p;
  wire n369_ch1_14_m;
  wire n370_ch1_15_p;
  wire n371_ch1_15_m;
  wire n372_ch1_16_p;
  wire n373_ch1_16_m;
  wire n374_ch1_17_p;
  wire n375_ch1_17_m;
  wire n376_ch1_18_p;
  wire n377_ch1_18_m;
  wire n378_ch1_19_p;
  wire n379_ch1_19_m;
  wire n380_ch1_20_p;
  wire n381_ch1_20_m;
  wire n382_ch1_21_p;
  wire n383_ch1_21_m;
  wire n384_ch1_22_p;
  wire n385_ch1_22_m;
  wire n386_ch1_23_p;
  wire n387_ch1_23_m;
  wire n388_ch1_24_p;
  wire n389_ch1_24_m;
  wire n390_ch1_25_p;
  wire n391_ch1_25_m;
  wire n392_ch1_26_p;
  wire n393_ch1_26_m;
  wire n394_ch1_27_p;
  wire n395_ch1_27_m;
  wire n396_ch1_28_p;
  wire n397_ch1_28_m;
  wire n398_ch1_29_p;
  wire n447_C1o2g_0;
  wire n448_C1o2g_1;
  wire n449_C2o1g_0;
  wire n450_C2o1g_1;
  wire n451_C2o1g_0;
  wire n452_C2o1g_1;
  wire n453_C2o1g_0;
  wire n454_C2o1g_1;
  wire n455_ch2_2_p;
  wire n456_ch2_2_m;
  wire n457_ch2_3_p;
  wire n458_ch2_3_m;
  wire n459_ch2_4_p;
  wire n460_ch2_4_m;
  wire n461_ch2_5_p;
  wire n462_ch2_5_m;
  wire n463_ch2_6_p;
  wire n464_ch2_6_m;
  wire n465_ch2_7_p;
  wire n466_ch2_7_m;
  wire n467_ch2_8_p;
  wire n468_ch2_8_m;
  wire n469_ch2_9_p;
  wire n470_ch2_9_m;
  wire n471_ch2_10_p;
  wire n472_ch2_10_m;
  wire n473_ch2_11_p;
  wire n474_ch2_11_m;
  wire n475_ch2_12_p;
  wire n476_ch2_12_m;
  wire n477_ch2_13_p;
  wire n478_ch2_13_m;
  wire n479_ch2_14_p;
  wire n480_ch2_14_m;
  wire n481_ch2_15_p;
  wire n482_ch2_15_m;
  wire n483_ch2_16_p;
  wire n484_ch2_16_m;
  wire n485_ch2_17_p;
  wire n486_ch2_17_m;
  wire n487_ch2_18_p;
  wire n488_ch2_18_m;
  wire n489_ch2_19_p;
  wire n490_ch2_19_m;
  wire n491_ch2_20_p;
  wire n492_ch2_20_m;
  wire n493_ch2_21_p;
  wire n494_ch2_21_m;
  wire n495_ch2_22_p;
  wire n496_ch2_22_m;
  wire n497_ch2_23_p;
  wire n498_ch2_23_m;
  wire n499_ch2_24_p;
  wire n500_ch2_24_m;
  wire n501_ch2_25_p;
  wire n502_ch2_25_m;
  wire n503_ch2_26_p;
  wire n504_ch2_26_m;
  wire n505_ch2_27_p;
  wire n506_ch2_27_m;
  wire n507_ch2_28_p;
  wire n508_ch2_28_m;
  wire n509_ch2_29_p;
  wire n510_ch2_29_m;
  wire n511_ch2_30_p;
  wire n512_ch2_30_m;
  wire n513_ch2_31_p;
  wire n106_sum0_3;
  wire n107_co0_3;
  wire n108_sum0_4;
  wire n109_co0_4;
  wire n110_sum0_5;
  wire n111_co0_5;
  wire n112_sum0_6;
  wire n113_co0_6;
  wire n114_sum0_7;
  wire n115_co0_7;
  wire n116_sum0_8;
  wire n117_co0_8;
  wire n118_sum0_9;
  wire n119_co0_9;
  wire n120_sum0_10;
  wire n121_co0_10;
  wire n122_sum0_11;
  wire n123_co0_11;
  wire n124_sum0_12;
  wire n125_co0_12;
  wire n126_sum0_13;
  wire n127_co0_13;
  wire n128_sum0_14;
  wire n129_co0_14;
  wire n130_sum0_15;
  wire n131_co0_15;
  wire n132_sum0_16;
  wire n133_co0_16;
  wire n134_sum0_17;
  wire n135_co0_17;
  wire n136_sum0_18;
  wire n137_co0_18;
  wire n138_sum0_19;
  wire n139_co0_19;
  wire n140_sum0_20;
  wire n141_co0_20;
  wire n142_sum0_21;
  wire n143_co0_21;
  wire n144_sum0_22;
  wire n145_co0_22;
  wire n146_sum0_23;
  wire n147_co0_23;
  wire n148_sum0_24;
  wire n149_co0_24;
  wire n150_sum0_25;
  wire n151_co0_25;
  wire n152_sum0_26;
  wire n153_co0_26;
  wire n201_sum0_5;
  wire n202_co0_5;
  wire n203_sum0_6;
  wire n204_co0_6;
  wire n205_sum0_7;
  wire n206_co0_7;
  wire n207_sum0_8;
  wire n208_co0_8;
  wire n209_sum0_9;
  wire n210_co0_9;
  wire n211_sum0_10;
  wire n212_co0_10;
  wire n213_sum0_11;
  wire n214_co0_11;
  wire n215_sum0_12;
  wire n216_co0_12;
  wire n217_sum0_13;
  wire n218_co0_13;
  wire n219_sum0_14;
  wire n220_co0_14;
  wire n221_sum0_15;
  wire n222_co0_15;
  wire n223_sum0_16;
  wire n224_co0_16;
  wire n225_sum0_17;
  wire n226_co0_17;
  wire n227_sum0_18;
  wire n228_co0_18;
  wire n229_sum0_19;
  wire n230_co0_19;
  wire n231_sum0_20;
  wire n232_co0_20;
  wire n233_sum0_21;
  wire n234_co0_21;
  wire n235_sum0_22;
  wire n236_co0_22;
  wire n237_sum0_23;
  wire n238_co0_23;
  wire n239_sum0_24;
  wire n240_co0_24;
  wire n241_sum0_25;
  wire n242_co0_25;
  wire n243_sum0_26;
  wire n244_co0_26;
  wire n245_sum0_27;
  wire n246_co0_27;
  wire n247_sum0_28;
  wire n248_co0_28;
  wire n312_sum1_6;
  wire n313_co1_6;
  wire n314_sum1_7;
  wire n315_co1_7;
  wire n316_sum1_8;
  wire n317_co1_8;
  wire n318_sum1_9;
  wire n319_co1_9;
  wire n320_sum1_10;
  wire n321_co1_10;
  wire n322_sum1_11;
  wire n323_co1_11;
  wire n324_sum1_12;
  wire n325_co1_12;
  wire n326_sum1_13;
  wire n327_co1_13;
  wire n328_sum1_14;
  wire n329_co1_14;
  wire n330_sum1_15;
  wire n331_co1_15;
  wire n332_sum1_16;
  wire n333_co1_16;
  wire n334_sum1_17;
  wire n335_co1_17;
  wire n336_sum1_18;
  wire n337_co1_18;
  wire n338_sum1_19;
  wire n339_co1_19;
  wire n340_sum1_20;
  wire n341_co1_20;
  wire n342_sum1_21;
  wire n343_co1_21;
  wire n344_sum1_22;
  wire n345_co1_22;
  wire n346_sum1_23;
  wire n347_co1_23;
  wire n348_sum1_24;
  wire n349_co1_24;
  wire n350_sum1_25;
  wire n351_co1_25;
  wire n399_sum1_6;
  wire n400_co1_6;
  wire n401_sum1_7;
  wire n402_co1_7;
  wire n403_sum1_8;
  wire n404_co1_8;
  wire n405_sum1_9;
  wire n406_co1_9;
  wire n407_sum1_10;
  wire n408_co1_10;
  wire n409_sum1_11;
  wire n410_co1_11;
  wire n411_sum1_12;
  wire n412_co1_12;
  wire n413_sum1_13;
  wire n414_co1_13;
  wire n415_sum1_14;
  wire n416_co1_14;
  wire n417_sum1_15;
  wire n418_co1_15;
  wire n419_sum1_16;
  wire n420_co1_16;
  wire n421_sum1_17;
  wire n422_co1_17;
  wire n423_sum1_18;
  wire n424_co1_18;
  wire n425_sum1_19;
  wire n426_co1_19;
  wire n427_sum1_20;
  wire n428_co1_20;
  wire n429_sum1_21;
  wire n430_co1_21;
  wire n431_sum1_22;
  wire n432_co1_22;
  wire n433_sum1_23;
  wire n434_co1_23;
  wire n435_sum1_24;
  wire n436_co1_24;
  wire n437_sum1_25;
  wire n438_co1_25;
  wire n439_sum1_26;
  wire n440_co1_26;
  wire n441_sum1_27;
  wire n442_co1_27;
  wire n443_sum1_28;
  wire n444_co1_28;
  wire n445_sum1_29;
  wire n446_co1_29;
  wire n514_sum2_2;
  wire n515_co2_2;
  wire n516_sum2_3;
  wire n517_co2_3;
  wire n518_sum2_4;
  wire n519_co2_4;
  wire n520_sum2_5;
  wire n521_co2_5;
  wire n522_sum2_6;
  wire n523_co2_6;
  wire n524_sum2_7;
  wire n525_co2_7;
  wire n526_sum2_8;
  wire n527_co2_8;
  wire n528_sum2_9;
  wire n529_co2_9;
  wire n530_sum2_10;
  wire n531_co2_10;
  wire n532_sum2_11;
  wire n533_co2_11;
  wire n534_sum2_12;
  wire n535_co2_12;
  wire n536_sum2_13;
  wire n537_co2_13;
  wire n538_sum2_14;
  wire n539_co2_14;
  wire n540_sum2_15;
  wire n541_co2_15;
  wire n542_sum2_16;
  wire n543_co2_16;
  wire n544_sum2_17;
  wire n545_co2_17;
  wire n546_sum2_18;
  wire n547_co2_18;
  wire n548_sum2_19;
  wire n549_co2_19;
  wire n550_sum2_20;
  wire n551_co2_20;
  wire n552_sum2_21;
  wire n553_co2_21;
  wire n554_sum2_22;
  wire n555_co2_22;
  wire n556_sum2_23;
  wire n557_co2_23;
  wire n558_sum2_24;
  wire n559_co2_24;
  wire n560_sum2_25;
  wire n561_co2_25;
  wire n562_sum2_26;
  wire n563_co2_26;
  wire n564_sum2_27;
  wire n565_co2_27;
  wire n566_sum2_28;
  wire n567_co2_28;
  wire n568_sum2_29;
  wire n569_co2_29;
  wire n570_sum2_30;
  wire n571_co2_30;
  wire n572_sum2_31;
  wire n573_co2_31;
  (* RLOC = "X4Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[3]), .I1(b[5]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u1 (.O6(n3_R2x3_0), .O5(n4_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u2 (.O6(n5_R2x3_2), .O5(n6_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u3 (.O(n7_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u4 (.O6(n8_R2x3_0), .O5(n9_R2x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u5 (.O6(n10_R2x3_2), .O5(n11_R2x3_3),
    .I0(a[9]), .I1(a[10]), .I2(b[2]), .I3(b[3]), .I4(b[4]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u6 (.O(n12_R2x3_4),
    .I0(a[9]), .I1(a[10]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n13_R2x3_0), .O5(n14_R2x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u8 (.O6(n15_R2x3_2), .O5(n16_R2x3_3),
    .I0(a[10]), .I1(a[11]), .I2(b[10]), .I3(b[11]), .I4(b[12]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u9 (.O(n17_R2x3_4),
    .I0(a[10]), .I1(a[11]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u10 (.O6(n18_R3x2_0), .O5(n19_R3x2_1),
    .I0(a[1]), .I1(a[2]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u11 (.O6(n20_R3x2_2), .O5(n21_R3x2_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[7]), .I4(b[8]), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u12 (.O(n22_R3x2_4),
    .I0(a[2]), .I1(a[3]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u13 (.O6(n23_R3x3_0), .O5(n24_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u14 (.O(n25_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u15 (.O(n26_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u16 (.O(n27_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u17 (.O(n28_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u18 (.O6(n29_R3x3_0), .O5(n30_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u19 (.O(n31_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u20 (.O(n32_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u21 (.O(n33_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u22 (.O(n34_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u23 (.O6(n35_R3x3_0), .O5(n36_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u24 (.O(n37_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u25 (.O(n38_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u26 (.O(n39_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u27 (.O(n40_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u28 (.O6(n41_R3x3_0), .O5(n42_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u29 (.O(n43_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u30 (.O(n44_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u31 (.O(n45_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u32 (.O(n46_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u33 (.O6(n47_R3x3_0), .O5(n48_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u34 (.O(n49_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u35 (.O(n50_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u36 (.O(n51_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u37 (.O(n52_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u38 (.O6(n53_R3x3_0), .O5(n54_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u39 (.O(n55_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u40 (.O(n56_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u41 (.O(n57_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u42 (.O(n58_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u43 (.O6(n59_ch0_3_p), .O5(n60_ch0_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[2]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u44 (.O6(n61_ch0_4_p), .O5(n62_ch0_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n60_ch0_3_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u45 (.O6(n63_ch0_5_p), .O5(n64_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n62_ch0_4_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u46 (.O6(n65_ch0_6_p), .O5(n66_ch0_6_m),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n64_ch0_5_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u47 (.O6(n67_ch0_7_p), .O5(n68_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n66_ch0_6_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u48 (.O6(n69_ch0_8_p), .O5(n70_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[2]), .I3(b[6]), .I4(n68_ch0_7_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u49 (.O6(n71_ch0_9_p), .O5(n72_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[4]), .I3(b[5]), .I4(n70_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u50 (.O6(n73_ch0_10_p), .O5(n74_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n72_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u51 (.O6(n75_ch0_11_p), .O5(n76_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n74_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u52 (.O6(n77_ch0_12_p), .O5(n78_ch0_12_m),
    .I0(a[0]), .I1(b[12]), .I2(a[1]), .I3(b[11]), .I4(n76_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u53 (.O6(n79_ch0_13_p), .O5(n80_ch0_13_m),
    .I0(a[1]), .I1(b[12]), .I2(n10_R2x3_2), .I3(n23_R3x3_0), .I4(n78_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u54 (.O6(n81_ch0_14_p), .O5(n82_ch0_14_m),
    .I0(a[2]), .I1(b[12]), .I2(n11_R2x3_3), .I3(n24_R3x3_1), .I4(n80_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u55 (.O6(n83_ch0_15_p), .O5(n84_ch0_15_m),
    .I0(a[3]), .I1(b[12]), .I2(n12_R2x3_4), .I3(n25_R3x3_2), .I4(n82_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u56 (.O6(n85_ch0_16_p), .O5(n86_ch0_16_m),
    .I0(a[4]), .I1(b[12]), .I2(n26_R3x3_3), .I3(n29_R3x3_0), .I4(n84_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u57 (.O6(n87_ch0_17_p), .O5(n88_ch0_17_m),
    .I0(a[5]), .I1(b[12]), .I2(n27_R3x3_4), .I3(n30_R3x3_1), .I4(n86_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u58 (.O6(n89_ch0_18_p), .O5(n90_ch0_18_m),
    .I0(a[6]), .I1(b[12]), .I2(n28_R3x3_5), .I3(n31_R3x3_2), .I4(n88_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u59 (.O6(n91_ch0_19_p), .O5(n92_ch0_19_m),
    .I0(a[6]), .I1(b[13]), .I2(a[7]), .I3(b[12]), .I4(n90_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u60 (.O6(n93_ch0_20_p), .O5(n94_ch0_20_m),
    .I0(a[6]), .I1(b[14]), .I2(a[7]), .I3(b[13]), .I4(n92_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u61 (.O6(n95_ch0_21_p), .O5(n96_ch0_21_m),
    .I0(a[6]), .I1(b[15]), .I2(a[7]), .I3(b[14]), .I4(n94_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u62 (.O6(n97_ch0_22_p), .O5(n98_ch0_22_m),
    .I0(a[7]), .I1(b[15]), .I2(a[8]), .I3(b[14]), .I4(n96_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u63 (.O6(n99_ch0_23_p), .O5(n100_ch0_23_m),
    .I0(a[8]), .I1(b[15]), .I2(a[9]), .I3(b[14]), .I4(n98_ch0_22_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u64 (.O6(n101_ch0_24_p), .O5(n102_ch0_24_m),
    .I0(a[9]), .I1(b[15]), .I2(a[10]), .I3(b[14]), .I4(n100_ch0_23_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u65 (.O6(n103_ch0_25_p), .O5(n104_ch0_25_m),
    .I0(a[10]), .I1(b[15]), .I2(a[11]), .I3(b[14]), .I4(n102_ch0_24_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u66 (.O(n105_ch0_26_p),
    .I0(n104_ch0_25_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u67 (.O6(n154_ch0_5_p), .O5(n155_ch0_5_m),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u68 (.O6(n156_ch0_6_p), .O5(n157_ch0_6_m),
    .I0(a[2]), .I1(b[4]), .I2(a[3]), .I3(b[3]), .I4(n155_ch0_5_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u69 (.O6(n158_ch0_7_p), .O5(n159_ch0_7_m),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n157_ch0_6_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u70 (.O6(n160_ch0_8_p), .O5(n161_ch0_8_m),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n159_ch0_7_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u71 (.O6(n162_ch0_9_p), .O5(n163_ch0_9_m),
    .I0(a[5]), .I1(b[4]), .I2(a[6]), .I3(b[3]), .I4(n161_ch0_8_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u72 (.O6(n164_ch0_10_p), .O5(n165_ch0_10_m),
    .I0(a[5]), .I1(b[5]), .I2(n20_R3x2_2), .I3(n163_ch0_9_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u73 (.O6(n166_ch0_11_p), .O5(n167_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(n8_R2x3_0), .I3(n21_R3x2_3), .I4(n165_ch0_10_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u74 (.O6(n168_ch0_12_p), .O5(n169_ch0_12_m),
    .I0(a[2]), .I1(b[10]), .I2(n9_R2x3_1), .I3(n22_R3x2_4), .I4(n167_ch0_11_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u75 (.O6(n170_ch0_13_p), .O5(n171_ch0_13_m),
    .I0(a[2]), .I1(b[11]), .I2(n38_R3x3_3), .I3(n41_R3x3_0), .I4(n169_ch0_12_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u76 (.O6(n172_ch0_14_p), .O5(n173_ch0_14_m),
    .I0(a[3]), .I1(b[11]), .I2(n39_R3x3_4), .I3(n42_R3x3_1), .I4(n171_ch0_13_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u77 (.O6(n174_ch0_15_p), .O5(n175_ch0_15_m),
    .I0(a[4]), .I1(b[11]), .I2(n40_R3x3_5), .I3(n43_R3x3_2), .I4(n173_ch0_14_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u78 (.O6(n176_ch0_16_p), .O5(n177_ch0_16_m),
    .I0(a[5]), .I1(b[11]), .I2(n44_R3x3_3), .I3(n47_R3x3_0), .I4(n175_ch0_15_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u79 (.O6(n178_ch0_17_p), .O5(n179_ch0_17_m),
    .I0(a[6]), .I1(b[11]), .I2(n45_R3x3_4), .I3(n48_R3x3_1), .I4(n177_ch0_16_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u80 (.O6(n180_ch0_18_p), .O5(n181_ch0_18_m),
    .I0(a[10]), .I1(b[8]), .I2(n46_R3x3_5), .I3(n49_R3x3_2), .I4(n179_ch0_17_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u81 (.O6(n182_ch0_19_p), .O5(n183_ch0_19_m),
    .I0(a[10]), .I1(b[9]), .I2(n32_R3x3_3), .I3(n181_ch0_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u82 (.O6(n184_ch0_20_p), .O5(n185_ch0_20_m),
    .I0(a[8]), .I1(b[12]), .I2(n13_R2x3_0), .I3(n33_R3x3_4), .I4(n183_ch0_19_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u83 (.O6(n186_ch0_21_p), .O5(n187_ch0_21_m),
    .I0(a[8]), .I1(b[13]), .I2(n14_R2x3_1), .I3(n34_R3x3_5), .I4(n185_ch0_20_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u84 (.O6(n188_ch0_22_p), .O5(n189_ch0_22_m),
    .I0(a[9]), .I1(b[13]), .I2(a[12]), .I3(b[10]), .I4(n187_ch0_21_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u85 (.O6(n190_ch0_23_p), .O5(n191_ch0_23_m),
    .I0(a[10]), .I1(b[13]), .I2(a[12]), .I3(b[11]), .I4(n189_ch0_22_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u86 (.O6(n192_ch0_24_p), .O5(n193_ch0_24_m),
    .I0(a[11]), .I1(b[13]), .I2(a[12]), .I3(b[12]), .I4(n191_ch0_23_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u87 (.O6(n194_ch0_25_p), .O5(n195_ch0_25_m),
    .I0(a[12]), .I1(b[13]), .I2(a[13]), .I3(b[12]), .I4(n193_ch0_24_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u88 (.O6(n196_ch0_26_p), .O5(n197_ch0_26_m),
    .I0(a[11]), .I1(b[15]), .I2(a[12]), .I3(b[14]), .I4(n195_ch0_25_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u89 (.O6(n198_ch0_27_p), .O5(n199_ch0_27_m),
    .I0(a[12]), .I1(b[15]), .I2(a[13]), .I3(b[14]), .I4(n197_ch0_26_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u90 (.O(n200_ch0_28_p),
    .I0(n199_ch0_27_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u91 (.O6(n249_C2o1g_0), .O5(n250_C2o1g_1),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n35_R3x3_0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u92 (.O6(n251_C2o1g_0), .O5(n252_C2o1g_1),
    .I0(a[6]), .I1(b[5]), .I2(a[7]), .I3(b[4]), .I4(n36_R3x3_1), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u93 (.O6(n253_C2o1g_0), .O5(n254_C2o1g_1),
    .I0(a[3]), .I1(b[9]), .I2(a[7]), .I3(b[5]), .I4(n37_R3x3_2), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u94 (.O6(n255_C2o1g_0), .O5(n256_C2o1g_1),
    .I0(a[3]), .I1(b[10]), .I2(a[4]), .I3(b[9]), .I4(n53_R3x3_0), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u95 (.O6(n257_C2o1g_0), .O5(n258_C2o1g_1),
    .I0(a[4]), .I1(b[10]), .I2(a[5]), .I3(b[9]), .I4(n54_R3x3_1), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u96 (.O6(n259_C2o1g_0), .O5(n260_C2o1g_1),
    .I0(a[5]), .I1(b[10]), .I2(a[6]), .I3(b[9]), .I4(n55_R3x3_2), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u97 (.O6(n261_C2o1g_0), .O5(n262_C2o1g_1),
    .I0(a[6]), .I1(b[10]), .I2(a[10]), .I3(b[6]), .I4(n56_R3x3_3), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u98 (.O6(n263_C2o1g_0), .O5(n264_C2o1g_1),
    .I0(a[10]), .I1(b[7]), .I2(a[11]), .I3(b[6]), .I4(n57_R3x3_4), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u99 (.O6(n265_C2o1g_0), .O5(n266_C2o1g_1),
    .I0(a[11]), .I1(b[7]), .I2(a[12]), .I3(b[6]), .I4(n58_R3x3_5), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u100 (.O6(n267_C2o1g_0), .O5(n268_C2o1g_1),
    .I0(a[11]), .I1(b[8]), .I2(a[12]), .I3(b[7]), .I4(n50_R3x3_3), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u101 (.O6(n269_C2o1g_0), .O5(n270_C2o1g_1),
    .I0(a[11]), .I1(b[9]), .I2(a[12]), .I3(b[8]), .I4(n51_R3x3_4), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u102 (.O6(n271_C2o1g_0), .O5(n272_C2o1g_1),
    .I0(a[9]), .I1(b[12]), .I2(a[12]), .I3(b[9]), .I4(n52_R3x3_5), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h7888788880008000)) u103 (.O6(n273_ch1_6_p), .O5(n274_ch1_6_m),
    .I0(a[4]), .I1(b[2]), .I2(a[5]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u104 (.O6(n275_ch1_7_p), .O5(n276_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n274_ch1_6_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u105 (.O6(n277_ch1_8_p), .O5(n278_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n1_R1x2_0), .I3(n18_R3x2_0), .I4(n276_ch1_7_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u106 (.O6(n279_ch1_9_p), .O5(n280_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n2_R1x2_1), .I3(n19_R3x2_1), .I4(n278_ch1_8_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u107 (.O6(n281_ch1_10_p), .O5(n282_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n120_sum0_10), .I3(n211_sum0_10), .I4(n280_ch1_9_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u108 (.O6(n283_ch1_11_p), .O5(n284_ch1_11_m),
    .I0(a[8]), .I1(b[3]), .I2(n122_sum0_11), .I3(n213_sum0_11), .I4(n282_ch1_10_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u109 (.O6(n285_ch1_12_p), .O5(n286_ch1_12_m),
    .I0(a[8]), .I1(b[4]), .I2(n124_sum0_12), .I3(n215_sum0_12), .I4(n284_ch1_11_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u110 (.O6(n287_ch1_13_p), .O5(n288_ch1_13_m),
    .I0(a[8]), .I1(b[5]), .I2(n126_sum0_13), .I3(n217_sum0_13), .I4(n286_ch1_12_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u111 (.O6(n289_ch1_14_p), .O5(n290_ch1_14_m),
    .I0(a[9]), .I1(b[5]), .I2(n128_sum0_14), .I3(n219_sum0_14), .I4(n288_ch1_13_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u112 (.O6(n291_ch1_15_p), .O5(n292_ch1_15_m),
    .I0(a[10]), .I1(b[5]), .I2(n130_sum0_15), .I3(n221_sum0_15), .I4(n290_ch1_14_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u113 (.O6(n293_ch1_16_p), .O5(n294_ch1_16_m),
    .I0(a[11]), .I1(b[5]), .I2(n132_sum0_16), .I3(n223_sum0_16), .I4(n292_ch1_15_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u114 (.O6(n295_ch1_17_p), .O5(n296_ch1_17_m),
    .I0(a[12]), .I1(b[5]), .I2(n134_sum0_17), .I3(n225_sum0_17), .I4(n294_ch1_16_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u115 (.O6(n297_ch1_18_p), .O5(n298_ch1_18_m),
    .I0(a[13]), .I1(b[5]), .I2(n136_sum0_18), .I3(n227_sum0_18), .I4(n296_ch1_17_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u116 (.O6(n299_ch1_19_p), .O5(n300_ch1_19_m),
    .I0(a[13]), .I1(b[6]), .I2(n138_sum0_19), .I3(n229_sum0_19), .I4(n298_ch1_18_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u117 (.O6(n301_ch1_20_p), .O5(n302_ch1_20_m),
    .I0(a[13]), .I1(b[7]), .I2(n140_sum0_20), .I3(n231_sum0_20), .I4(n300_ch1_19_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u118 (.O6(n303_ch1_21_p), .O5(n304_ch1_21_m),
    .I0(a[13]), .I1(b[8]), .I2(n142_sum0_21), .I3(n233_sum0_21), .I4(n302_ch1_20_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u119 (.O6(n305_ch1_22_p), .O5(n306_ch1_22_m),
    .I0(a[13]), .I1(b[9]), .I2(n15_R2x3_2), .I3(n144_sum0_22), .I4(n304_ch1_21_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u120 (.O6(n307_ch1_23_p), .O5(n308_ch1_23_m),
    .I0(a[13]), .I1(b[10]), .I2(a[14]), .I3(b[9]), .I4(n306_ch1_22_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u121 (.O6(n309_ch1_24_p), .O5(n310_ch1_24_m),
    .I0(a[13]), .I1(b[11]), .I2(a[14]), .I3(b[10]), .I4(n308_ch1_23_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u122 (.O(n311_ch1_25_p),
    .I0(n310_ch1_24_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u123 (.O6(n352_ch1_6_p), .O5(n353_ch1_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n112_sum0_6), .I3(n203_sum0_6), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u124 (.O6(n354_ch1_7_p), .O5(n355_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n114_sum0_7), .I3(n205_sum0_7), .I4(n353_ch1_6_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u125 (.O6(n356_ch1_8_p), .O5(n357_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n116_sum0_8), .I3(n207_sum0_8), .I4(n355_ch1_7_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u126 (.O6(n358_ch1_9_p), .O5(n359_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n118_sum0_9), .I3(n209_sum0_9), .I4(n357_ch1_8_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u127 (.O6(n360_ch1_10_p), .O5(n361_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n249_C2o1g_0), .I3(n359_ch1_9_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u128 (.O6(n362_ch1_11_p), .O5(n363_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n250_C2o1g_1), .I3(n251_C2o1g_0), .I4(n361_ch1_10_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u129 (.O6(n364_ch1_12_p), .O5(n365_ch1_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n252_C2o1g_1), .I3(n253_C2o1g_0), .I4(n363_ch1_11_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u130 (.O6(n366_ch1_13_p), .O5(n367_ch1_13_m),
    .I0(a[11]), .I1(b[2]), .I2(n254_C2o1g_1), .I3(n255_C2o1g_0), .I4(n365_ch1_12_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u131 (.O6(n368_ch1_14_p), .O5(n369_ch1_14_m),
    .I0(a[11]), .I1(b[3]), .I2(n256_C2o1g_1), .I3(n257_C2o1g_0), .I4(n367_ch1_13_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u132 (.O6(n370_ch1_15_p), .O5(n371_ch1_15_m),
    .I0(a[11]), .I1(b[4]), .I2(n258_C2o1g_1), .I3(n259_C2o1g_0), .I4(n369_ch1_14_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u133 (.O6(n372_ch1_16_p), .O5(n373_ch1_16_m),
    .I0(a[12]), .I1(b[4]), .I2(n260_C2o1g_1), .I3(n261_C2o1g_0), .I4(n371_ch1_15_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u134 (.O6(n374_ch1_17_p), .O5(n375_ch1_17_m),
    .I0(a[13]), .I1(b[4]), .I2(n262_C2o1g_1), .I3(n263_C2o1g_0), .I4(n373_ch1_16_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u135 (.O6(n376_ch1_18_p), .O5(n377_ch1_18_m),
    .I0(a[14]), .I1(b[4]), .I2(n264_C2o1g_1), .I3(n265_C2o1g_0), .I4(n375_ch1_17_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u136 (.O6(n378_ch1_19_p), .O5(n379_ch1_19_m),
    .I0(a[14]), .I1(b[5]), .I2(n266_C2o1g_1), .I3(n267_C2o1g_0), .I4(n377_ch1_18_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u137 (.O6(n380_ch1_20_p), .O5(n381_ch1_20_m),
    .I0(a[14]), .I1(b[6]), .I2(n268_C2o1g_1), .I3(n269_C2o1g_0), .I4(n379_ch1_19_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u138 (.O6(n382_ch1_21_p), .O5(n383_ch1_21_m),
    .I0(a[14]), .I1(b[7]), .I2(n270_C2o1g_1), .I3(n271_C2o1g_0), .I4(n381_ch1_20_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u139 (.O6(n384_ch1_22_p), .O5(n385_ch1_22_m),
    .I0(a[14]), .I1(b[8]), .I2(n235_sum0_22), .I3(n272_C2o1g_1), .I4(n383_ch1_21_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u140 (.O6(n386_ch1_23_p), .O5(n387_ch1_23_m),
    .I0(a[15]), .I1(b[8]), .I2(n16_R2x3_3), .I3(n146_sum0_23), .I4(n385_ch1_22_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u141 (.O6(n388_ch1_24_p), .O5(n389_ch1_24_m),
    .I0(a[15]), .I1(b[9]), .I2(n17_R2x3_4), .I3(n148_sum0_24), .I4(n387_ch1_23_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u142 (.O6(n390_ch1_25_p), .O5(n391_ch1_25_m),
    .I0(a[14]), .I1(b[11]), .I2(n150_sum0_25), .I3(n241_sum0_25), .I4(n389_ch1_24_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877880808080)) u143 (.O6(n392_ch1_26_p), .O5(n393_ch1_26_m),
    .I0(a[13]), .I1(b[13]), .I2(n152_sum0_26), .I3(n391_ch1_25_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u144 (.O6(n394_ch1_27_p), .O5(n395_ch1_27_m),
    .I0(a[14]), .I1(b[13]), .I2(n153_co0_26), .I3(n245_sum0_27), .I4(n393_ch1_26_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788880008000)) u145 (.O6(n396_ch1_28_p), .O5(n397_ch1_28_m),
    .I0(a[13]), .I1(b[15]), .I2(a[14]), .I3(b[14]), .I4(n395_ch1_27_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u146 (.O(n398_ch1_29_p),
    .I0(n397_ch1_28_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u147 (.O6(n447_C1o2g_0), .O5(n448_C1o2g_1),
    .I0(a[4]), .I1(b[1]), .I2(n110_sum0_5), .I3(n201_sum0_5), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u148 (.O6(n449_C2o1g_0), .O5(n450_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n7_R2x3_4), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n451_C2o1g_0), .O5(n452_C2o1g_1),
    .I0(a[14]), .I1(b[12]), .I2(a[15]), .I3(b[11]), .I4(n243_sum0_26), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n453_C2o1g_0), .O5(n454_C2o1g_1),
    .I0(a[14]), .I1(b[15]), .I2(a[15]), .I3(b[14]), .I4(n248_co0_28), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h7878787880808080)) u151 (.O6(n455_ch2_2_p), .O5(n456_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n5_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u152 (.O6(n457_ch2_3_p), .O5(n458_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n6_R2x3_3), .I3(n106_sum0_3), .I4(n456_ch2_2_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u153 (.O6(n459_ch2_4_p), .O5(n460_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n108_sum0_4), .I3(n449_C2o1g_0), .I4(n458_ch2_3_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u154 (.O6(n461_ch2_5_p), .O5(n462_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n447_C1o2g_0), .I3(n450_C2o1g_1), .I4(n460_ch2_4_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u155 (.O6(n463_ch2_6_p), .O5(n464_ch2_6_m),
    .I0(n312_sum1_6), .I1(n399_sum1_6), .I2(n448_C1o2g_1), .I3(n462_ch2_5_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u156 (.O6(n465_ch2_7_p), .O5(n466_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n314_sum1_7), .I3(n401_sum1_7), .I4(n464_ch2_6_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u157 (.O6(n467_ch2_8_p), .O5(n468_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n316_sum1_8), .I3(n403_sum1_8), .I4(n466_ch2_7_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u158 (.O6(n469_ch2_9_p), .O5(n470_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n318_sum1_9), .I3(n405_sum1_9), .I4(n468_ch2_8_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u159 (.O6(n471_ch2_10_p), .O5(n472_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n320_sum1_10), .I3(n407_sum1_10), .I4(n470_ch2_9_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u160 (.O6(n473_ch2_11_p), .O5(n474_ch2_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n322_sum1_11), .I3(n409_sum1_11), .I4(n472_ch2_10_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u161 (.O6(n475_ch2_12_p), .O5(n476_ch2_12_m),
    .I0(a[12]), .I1(b[0]), .I2(n324_sum1_12), .I3(n411_sum1_12), .I4(n474_ch2_11_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u162 (.O6(n477_ch2_13_p), .O5(n478_ch2_13_m),
    .I0(a[12]), .I1(b[1]), .I2(n326_sum1_13), .I3(n413_sum1_13), .I4(n476_ch2_12_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u163 (.O6(n479_ch2_14_p), .O5(n480_ch2_14_m),
    .I0(a[12]), .I1(b[2]), .I2(n328_sum1_14), .I3(n415_sum1_14), .I4(n478_ch2_13_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u164 (.O6(n481_ch2_15_p), .O5(n482_ch2_15_m),
    .I0(a[12]), .I1(b[3]), .I2(n330_sum1_15), .I3(n417_sum1_15), .I4(n480_ch2_14_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u165 (.O6(n483_ch2_16_p), .O5(n484_ch2_16_m),
    .I0(a[13]), .I1(b[3]), .I2(n332_sum1_16), .I3(n419_sum1_16), .I4(n482_ch2_15_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u166 (.O6(n485_ch2_17_p), .O5(n486_ch2_17_m),
    .I0(a[14]), .I1(b[3]), .I2(n334_sum1_17), .I3(n421_sum1_17), .I4(n484_ch2_16_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u167 (.O6(n487_ch2_18_p), .O5(n488_ch2_18_m),
    .I0(a[15]), .I1(b[3]), .I2(n336_sum1_18), .I3(n423_sum1_18), .I4(n486_ch2_17_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u168 (.O6(n489_ch2_19_p), .O5(n490_ch2_19_m),
    .I0(a[15]), .I1(b[4]), .I2(n338_sum1_19), .I3(n425_sum1_19), .I4(n488_ch2_18_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u169 (.O6(n491_ch2_20_p), .O5(n492_ch2_20_m),
    .I0(a[15]), .I1(b[5]), .I2(n340_sum1_20), .I3(n427_sum1_20), .I4(n490_ch2_19_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u170 (.O6(n493_ch2_21_p), .O5(n494_ch2_21_m),
    .I0(a[15]), .I1(b[6]), .I2(n342_sum1_21), .I3(n429_sum1_21), .I4(n492_ch2_20_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u171 (.O6(n495_ch2_22_p), .O5(n496_ch2_22_m),
    .I0(a[15]), .I1(b[7]), .I2(n344_sum1_22), .I3(n431_sum1_22), .I4(n494_ch2_21_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u172 (.O6(n497_ch2_23_p), .O5(n498_ch2_23_m),
    .I0(n237_sum0_23), .I1(n346_sum1_23), .I2(n433_sum1_23), .I3(n496_ch2_22_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u173 (.O6(n499_ch2_24_p), .O5(n500_ch2_24_m),
    .I0(n239_sum0_24), .I1(n348_sum1_24), .I2(n435_sum1_24), .I3(n498_ch2_23_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u174 (.O6(n501_ch2_25_p), .O5(n502_ch2_25_m),
    .I0(a[15]), .I1(b[10]), .I2(n350_sum1_25), .I3(n437_sum1_25), .I4(n500_ch2_24_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u175 (.O6(n503_ch2_26_p), .O5(n504_ch2_26_m),
    .I0(n351_co1_25), .I1(n439_sum1_26), .I2(n451_C2o1g_0), .I3(n502_ch2_25_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u176 (.O6(n505_ch2_27_p), .O5(n506_ch2_27_m),
    .I0(a[15]), .I1(b[12]), .I2(n441_sum1_27), .I3(n452_C2o1g_1), .I4(n504_ch2_26_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u177 (.O6(n507_ch2_28_p), .O5(n508_ch2_28_m),
    .I0(a[15]), .I1(b[13]), .I2(n247_sum0_28), .I3(n443_sum1_28), .I4(n506_ch2_27_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969688888888)) u178 (.O6(n509_ch2_29_p), .O5(n510_ch2_29_m),
    .I0(n445_sum1_29), .I1(n453_C2o1g_0), .I2(n508_ch2_28_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_16x16" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u179 (.O6(n511_ch2_30_p), .O5(n512_ch2_30_m),
    .I0(a[15]), .I1(b[15]), .I2(n446_co1_29), .I3(n454_C2o1g_1), .I4(n510_ch2_29_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_16x16" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u180 (.O(n513_ch2_31_p),
    .I0(n512_ch2_30_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_0 (
    .CO({n113_co0_6,n111_co0_5,n109_co0_4,n107_co0_3}), .O({n112_sum0_6,n110_sum0_5,n108_sum0_4,n106_sum0_3}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n64_ch0_5_m,n62_ch0_4_m,n60_ch0_3_m,1'b0}), .S({n65_ch0_6_p,n63_ch0_5_p,n61_ch0_4_p,n59_ch0_3_p}));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_4 (
    .CO({n121_co0_10,n119_co0_9,n117_co0_8,n115_co0_7}), .O({n120_sum0_10,n118_sum0_9,n116_sum0_8,n114_sum0_7}),
    .CI(n113_co0_6), .CYINIT(1'b0), .DI({n72_ch0_9_m,n70_ch0_8_m,n68_ch0_7_m,n66_ch0_6_m}), .S({n73_ch0_10_p,n71_ch0_9_p,n69_ch0_8_p,n67_ch0_7_p}));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_8 (
    .CO({n129_co0_14,n127_co0_13,n125_co0_12,n123_co0_11}), .O({n128_sum0_14,n126_sum0_13,n124_sum0_12,n122_sum0_11}),
    .CI(n121_co0_10), .CYINIT(1'b0), .DI({n80_ch0_13_m,n78_ch0_12_m,n76_ch0_11_m,n74_ch0_10_m}), .S({n81_ch0_14_p,n79_ch0_13_p,n77_ch0_12_p,n75_ch0_11_p}));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_12 (
    .CO({n137_co0_18,n135_co0_17,n133_co0_16,n131_co0_15}), .O({n136_sum0_18,n134_sum0_17,n132_sum0_16,n130_sum0_15}),
    .CI(n129_co0_14), .CYINIT(1'b0), .DI({n88_ch0_17_m,n86_ch0_16_m,n84_ch0_15_m,n82_ch0_14_m}), .S({n89_ch0_18_p,n87_ch0_17_p,n85_ch0_16_p,n83_ch0_15_p}));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_16 (
    .CO({n145_co0_22,n143_co0_21,n141_co0_20,n139_co0_19}), .O({n144_sum0_22,n142_sum0_21,n140_sum0_20,n138_sum0_19}),
    .CI(n137_co0_18), .CYINIT(1'b0), .DI({n96_ch0_21_m,n94_ch0_20_m,n92_ch0_19_m,n90_ch0_18_m}), .S({n97_ch0_22_p,n95_ch0_21_p,n93_ch0_20_p,n91_ch0_19_p}));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_3_23_20 (
    .CO({n153_co0_26,n151_co0_25,n149_co0_24,n147_co0_23}), .O({n152_sum0_26,n150_sum0_25,n148_sum0_24,n146_sum0_23}),
    .CI(n145_co0_22), .CYINIT(1'b0), .DI({n104_ch0_25_m,n102_ch0_24_m,n100_ch0_23_m,n98_ch0_22_m}), .S({n105_ch0_26_p,n103_ch0_25_p,n101_ch0_24_p,n99_ch0_23_p}));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_0 (
    .CO({n208_co0_8,n206_co0_7,n204_co0_6,n202_co0_5}), .O({n207_sum0_8,n205_sum0_7,n203_sum0_6,n201_sum0_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n159_ch0_7_m,n157_ch0_6_m,n155_ch0_5_m,1'b0}), .S({n160_ch0_8_p,n158_ch0_7_p,n156_ch0_6_p,n154_ch0_5_p}));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_4 (
    .CO({n216_co0_12,n214_co0_11,n212_co0_10,n210_co0_9}), .O({n215_sum0_12,n213_sum0_11,n211_sum0_10,n209_sum0_9}),
    .CI(n208_co0_8), .CYINIT(1'b0), .DI({n167_ch0_11_m,n165_ch0_10_m,n163_ch0_9_m,n161_ch0_8_m}), .S({n168_ch0_12_p,n166_ch0_11_p,n164_ch0_10_p,n162_ch0_9_p}));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_8 (
    .CO({n224_co0_16,n222_co0_15,n220_co0_14,n218_co0_13}), .O({n223_sum0_16,n221_sum0_15,n219_sum0_14,n217_sum0_13}),
    .CI(n216_co0_12), .CYINIT(1'b0), .DI({n175_ch0_15_m,n173_ch0_14_m,n171_ch0_13_m,n169_ch0_12_m}), .S({n176_ch0_16_p,n174_ch0_15_p,n172_ch0_14_p,n170_ch0_13_p}));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_12 (
    .CO({n232_co0_20,n230_co0_19,n228_co0_18,n226_co0_17}), .O({n231_sum0_20,n229_sum0_19,n227_sum0_18,n225_sum0_17}),
    .CI(n224_co0_16), .CYINIT(1'b0), .DI({n183_ch0_19_m,n181_ch0_18_m,n179_ch0_17_m,n177_ch0_16_m}), .S({n184_ch0_20_p,n182_ch0_19_p,n180_ch0_18_p,n178_ch0_17_p}));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_16 (
    .CO({n240_co0_24,n238_co0_23,n236_co0_22,n234_co0_21}), .O({n239_sum0_24,n237_sum0_23,n235_sum0_22,n233_sum0_21}),
    .CI(n232_co0_20), .CYINIT(1'b0), .DI({n191_ch0_23_m,n189_ch0_22_m,n187_ch0_21_m,n185_ch0_20_m}), .S({n192_ch0_24_p,n190_ch0_23_p,n188_ch0_22_p,n186_ch0_21_p}));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_16x16" *) CARRY4 cy_0_5_23_20 (
    .CO({n248_co0_28,n246_co0_27,n244_co0_26,n242_co0_25}), .O({n247_sum0_28,n245_sum0_27,n243_sum0_26,n241_sum0_25}),
    .CI(n240_co0_24), .CYINIT(1'b0), .DI({n199_ch0_27_m,n197_ch0_26_m,n195_ch0_25_m,n193_ch0_24_m}), .S({n200_ch0_28_p,n198_ch0_27_p,n196_ch0_26_p,n194_ch0_25_p}));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_19_0 (
    .CO({n319_co1_9,n317_co1_8,n315_co1_7,n313_co1_6}), .O({n318_sum1_9,n316_sum1_8,n314_sum1_7,n312_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n278_ch1_8_m,n276_ch1_7_m,n274_ch1_6_m,1'b0}), .S({n279_ch1_9_p,n277_ch1_8_p,n275_ch1_7_p,n273_ch1_6_p}));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_19_4 (
    .CO({n327_co1_13,n325_co1_12,n323_co1_11,n321_co1_10}), .O({n326_sum1_13,n324_sum1_12,n322_sum1_11,n320_sum1_10}),
    .CI(n319_co1_9), .CYINIT(1'b0), .DI({n286_ch1_12_m,n284_ch1_11_m,n282_ch1_10_m,n280_ch1_9_m}), .S({n287_ch1_13_p,n285_ch1_12_p,n283_ch1_11_p,n281_ch1_10_p}));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_19_8 (
    .CO({n335_co1_17,n333_co1_16,n331_co1_15,n329_co1_14}), .O({n334_sum1_17,n332_sum1_16,n330_sum1_15,n328_sum1_14}),
    .CI(n327_co1_13), .CYINIT(1'b0), .DI({n294_ch1_16_m,n292_ch1_15_m,n290_ch1_14_m,n288_ch1_13_m}), .S({n295_ch1_17_p,n293_ch1_16_p,n291_ch1_15_p,n289_ch1_14_p}));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_19_12 (
    .CO({n343_co1_21,n341_co1_20,n339_co1_19,n337_co1_18}), .O({n342_sum1_21,n340_sum1_20,n338_sum1_19,n336_sum1_18}),
    .CI(n335_co1_17), .CYINIT(1'b0), .DI({n302_ch1_20_m,n300_ch1_19_m,n298_ch1_18_m,n296_ch1_17_m}), .S({n303_ch1_21_p,n301_ch1_20_p,n299_ch1_19_p,n297_ch1_18_p}));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_19_16 (
    .CO({n351_co1_25,n349_co1_24,n347_co1_23,n345_co1_22}), .O({n350_sum1_25,n348_sum1_24,n346_sum1_23,n344_sum1_22}),
    .CI(n343_co1_21), .CYINIT(1'b0), .DI({n310_ch1_24_m,n308_ch1_23_m,n306_ch1_22_m,n304_ch1_21_m}), .S({n311_ch1_25_p,n309_ch1_24_p,n307_ch1_23_p,n305_ch1_22_p}));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_0 (
    .CO({n406_co1_9,n404_co1_8,n402_co1_7,n400_co1_6}), .O({n405_sum1_9,n403_sum1_8,n401_sum1_7,n399_sum1_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n357_ch1_8_m,n355_ch1_7_m,n353_ch1_6_m,1'b0}), .S({n358_ch1_9_p,n356_ch1_8_p,n354_ch1_7_p,n352_ch1_6_p}));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_4 (
    .CO({n414_co1_13,n412_co1_12,n410_co1_11,n408_co1_10}), .O({n413_sum1_13,n411_sum1_12,n409_sum1_11,n407_sum1_10}),
    .CI(n406_co1_9), .CYINIT(1'b0), .DI({n365_ch1_12_m,n363_ch1_11_m,n361_ch1_10_m,n359_ch1_9_m}), .S({n366_ch1_13_p,n364_ch1_12_p,n362_ch1_11_p,n360_ch1_10_p}));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_8 (
    .CO({n422_co1_17,n420_co1_16,n418_co1_15,n416_co1_14}), .O({n421_sum1_17,n419_sum1_16,n417_sum1_15,n415_sum1_14}),
    .CI(n414_co1_13), .CYINIT(1'b0), .DI({n373_ch1_16_m,n371_ch1_15_m,n369_ch1_14_m,n367_ch1_13_m}), .S({n374_ch1_17_p,n372_ch1_16_p,n370_ch1_15_p,n368_ch1_14_p}));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_12 (
    .CO({n430_co1_21,n428_co1_20,n426_co1_19,n424_co1_18}), .O({n429_sum1_21,n427_sum1_20,n425_sum1_19,n423_sum1_18}),
    .CI(n422_co1_17), .CYINIT(1'b0), .DI({n381_ch1_20_m,n379_ch1_19_m,n377_ch1_18_m,n375_ch1_17_m}), .S({n382_ch1_21_p,n380_ch1_20_p,n378_ch1_19_p,n376_ch1_18_p}));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_16 (
    .CO({n438_co1_25,n436_co1_24,n434_co1_23,n432_co1_22}), .O({n437_sum1_25,n435_sum1_24,n433_sum1_23,n431_sum1_22}),
    .CI(n430_co1_21), .CYINIT(1'b0), .DI({n389_ch1_24_m,n387_ch1_23_m,n385_ch1_22_m,n383_ch1_21_m}), .S({n390_ch1_25_p,n388_ch1_24_p,n386_ch1_23_p,n384_ch1_22_p}));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_16x16" *) CARRY4 cy_1_6_23_20 (
    .CO({n446_co1_29,n444_co1_28,n442_co1_27,n440_co1_26}), .O({n445_sum1_29,n443_sum1_28,n441_sum1_27,n439_sum1_26}),
    .CI(n438_co1_25), .CYINIT(1'b0), .DI({n397_ch1_28_m,n395_ch1_27_m,n393_ch1_26_m,n391_ch1_25_m}), .S({n398_ch1_29_p,n396_ch1_28_p,n394_ch1_27_p,n392_ch1_26_p}));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_0 (
    .CO({n521_co2_5,n519_co2_4,n517_co2_3,n515_co2_2}), .O({n520_sum2_5,n518_sum2_4,n516_sum2_3,n514_sum2_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n460_ch2_4_m,n458_ch2_3_m,n456_ch2_2_m,1'b0}), .S({n461_ch2_5_p,n459_ch2_4_p,n457_ch2_3_p,n455_ch2_2_p}));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_4 (
    .CO({n529_co2_9,n527_co2_8,n525_co2_7,n523_co2_6}), .O({n528_sum2_9,n526_sum2_8,n524_sum2_7,n522_sum2_6}),
    .CI(n521_co2_5), .CYINIT(1'b0), .DI({n468_ch2_8_m,n466_ch2_7_m,n464_ch2_6_m,n462_ch2_5_m}), .S({n469_ch2_9_p,n467_ch2_8_p,n465_ch2_7_p,n463_ch2_6_p}));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_8 (
    .CO({n537_co2_13,n535_co2_12,n533_co2_11,n531_co2_10}), .O({n536_sum2_13,n534_sum2_12,n532_sum2_11,n530_sum2_10}),
    .CI(n529_co2_9), .CYINIT(1'b0), .DI({n476_ch2_12_m,n474_ch2_11_m,n472_ch2_10_m,n470_ch2_9_m}), .S({n477_ch2_13_p,n475_ch2_12_p,n473_ch2_11_p,n471_ch2_10_p}));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_12 (
    .CO({n545_co2_17,n543_co2_16,n541_co2_15,n539_co2_14}), .O({n544_sum2_17,n542_sum2_16,n540_sum2_15,n538_sum2_14}),
    .CI(n537_co2_13), .CYINIT(1'b0), .DI({n484_ch2_16_m,n482_ch2_15_m,n480_ch2_14_m,n478_ch2_13_m}), .S({n485_ch2_17_p,n483_ch2_16_p,n481_ch2_15_p,n479_ch2_14_p}));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_16 (
    .CO({n553_co2_21,n551_co2_20,n549_co2_19,n547_co2_18}), .O({n552_sum2_21,n550_sum2_20,n548_sum2_19,n546_sum2_18}),
    .CI(n545_co2_17), .CYINIT(1'b0), .DI({n492_ch2_20_m,n490_ch2_19_m,n488_ch2_18_m,n486_ch2_17_m}), .S({n493_ch2_21_p,n491_ch2_20_p,n489_ch2_19_p,n487_ch2_18_p}));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_20 (
    .CO({n561_co2_25,n559_co2_24,n557_co2_23,n555_co2_22}), .O({n560_sum2_25,n558_sum2_24,n556_sum2_23,n554_sum2_22}),
    .CI(n553_co2_21), .CYINIT(1'b0), .DI({n500_ch2_24_m,n498_ch2_23_m,n496_ch2_22_m,n494_ch2_21_m}), .S({n501_ch2_25_p,n499_ch2_24_p,n497_ch2_23_p,n495_ch2_22_p}));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_24 (
    .CO({n569_co2_29,n567_co2_28,n565_co2_27,n563_co2_26}), .O({n568_sum2_29,n566_sum2_28,n564_sum2_27,n562_sum2_26}),
    .CI(n561_co2_25), .CYINIT(1'b0), .DI({n508_ch2_28_m,n506_ch2_27_m,n504_ch2_26_m,n502_ch2_25_m}), .S({n509_ch2_29_p,n507_ch2_28_p,n505_ch2_27_p,n503_ch2_26_p}));
  wire cy_2_2_29_28_pad_o2, cy_2_2_29_28_pad_c2;
  wire cy_2_2_29_28_pad_o3, cy_2_2_29_28_pad_c3;
  (* RLOC = "X4Y7", U_SET = "sfd_mult_16x16" *) CARRY4 cy_2_2_29_28 (
    .CO({cy_2_2_29_28_pad_c3,cy_2_2_29_28_pad_c2,n573_co2_31,n571_co2_30}), .O({cy_2_2_29_28_pad_o3,cy_2_2_29_28_pad_o2,n572_sum2_31,n570_sum2_30}),
    .CI(n569_co2_29), .CYINIT(1'b0), .DI({1'b0,1'b0,n512_ch2_30_m,n510_ch2_29_m}), .S({n3_R2x3_0,n1_R1x2_0,n513_ch2_31_p,n511_ch2_30_p}));
  assign r[0] = n3_R2x3_0;
  assign r[1] = n4_R2x3_1;
  assign r[2] = n514_sum2_2;
  assign r[3] = n516_sum2_3;
  assign r[4] = n518_sum2_4;
  assign r[5] = n520_sum2_5;
  assign r[6] = n522_sum2_6;
  assign r[7] = n524_sum2_7;
  assign r[8] = n526_sum2_8;
  assign r[9] = n528_sum2_9;
  assign r[10] = n530_sum2_10;
  assign r[11] = n532_sum2_11;
  assign r[12] = n534_sum2_12;
  assign r[13] = n536_sum2_13;
  assign r[14] = n538_sum2_14;
  assign r[15] = n540_sum2_15;
  assign r[16] = n542_sum2_16;
  assign r[17] = n544_sum2_17;
  assign r[18] = n546_sum2_18;
  assign r[19] = n548_sum2_19;
  assign r[20] = n550_sum2_20;
  assign r[21] = n552_sum2_21;
  assign r[22] = n554_sum2_22;
  assign r[23] = n556_sum2_23;
  assign r[24] = n558_sum2_24;
  assign r[25] = n560_sum2_25;
  assign r[26] = n562_sum2_26;
  assign r[27] = n564_sum2_27;
  assign r[28] = n566_sum2_28;
  assign r[29] = n568_sum2_29;
  assign r[30] = n570_sum2_30;
  assign r[31] = n572_sum2_31;
endmodule
