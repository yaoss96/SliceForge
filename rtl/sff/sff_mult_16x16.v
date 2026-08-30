// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 248 LUT sites, 28 CARRY4
module sff_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R1x1_0;
  wire n2_R1x1_0;
  wire n3_R1x1_0;
  wire n4_R1x2_0;
  wire n5_R1x2_1;
  wire n6_R2x1_0;
  wire n7_R2x1_1;
  wire n8_R2x1_0;
  wire n9_R2x1_1;
  wire n10_R2x1_0;
  wire n11_R2x1_1;
  wire n12_R2x2_0;
  wire n13_R2x2_1;
  wire n14_R2x2_2;
  wire n15_R2x2_3;
  wire n16_R3x2_0;
  wire n17_R3x2_1;
  wire n18_R3x2_2;
  wire n19_R3x2_3;
  wire n20_R3x2_4;
  wire n21_R3x3_0;
  wire n22_R3x3_1;
  wire n23_R3x3_2;
  wire n24_R3x3_3;
  wire n25_R3x3_4;
  wire n26_R3x3_5;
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
  wire n69_R3x3_0;
  wire n70_R3x3_1;
  wire n71_R3x3_2;
  wire n72_R3x3_3;
  wire n73_R3x3_4;
  wire n74_R3x3_5;
  wire n75_R3x3_0;
  wire n76_R3x3_1;
  wire n77_R3x3_2;
  wire n78_R3x3_3;
  wire n79_R3x3_4;
  wire n80_R3x3_5;
  wire n81_R3x3_0;
  wire n82_R3x3_1;
  wire n83_R3x3_2;
  wire n84_R3x3_3;
  wire n85_R3x3_4;
  wire n86_R3x3_5;
  wire n87_R3x3_0;
  wire n88_R3x3_1;
  wire n89_R3x3_2;
  wire n90_R3x3_3;
  wire n91_R3x3_4;
  wire n92_R3x3_5;
  wire n93_R3x3_0;
  wire n94_R3x3_1;
  wire n95_R3x3_2;
  wire n96_R3x3_3;
  wire n97_R3x3_4;
  wire n98_R3x3_5;
  wire n99_R3x3_0;
  wire n100_R3x3_1;
  wire n101_R3x3_2;
  wire n102_R3x3_3;
  wire n103_R3x3_4;
  wire n104_R3x3_5;
  wire n105_R3x3_0;
  wire n106_R3x3_1;
  wire n107_R3x3_2;
  wire n108_R3x3_3;
  wire n109_R3x3_4;
  wire n110_R3x3_5;
  wire n111_R3x3_0;
  wire n112_R3x3_1;
  wire n113_R3x3_2;
  wire n114_R3x3_3;
  wire n115_R3x3_4;
  wire n116_R3x3_5;
  wire n117_R3x3_0;
  wire n118_R3x3_1;
  wire n119_R3x3_2;
  wire n120_R3x3_3;
  wire n121_R3x3_4;
  wire n122_R3x3_5;
  wire n123_R3x3_0;
  wire n124_R3x3_1;
  wire n125_R3x3_2;
  wire n126_R3x3_3;
  wire n127_R3x3_4;
  wire n128_R3x3_5;
  wire n129_R3x3_0;
  wire n130_R3x3_1;
  wire n131_R3x3_2;
  wire n132_R3x3_3;
  wire n133_R3x3_4;
  wire n134_R3x3_5;
  wire n135_ch0_7_p;
  wire n136_ch0_7_m;
  wire n137_ch0_8_p;
  wire n138_ch0_8_m;
  wire n139_ch0_9_p;
  wire n140_ch0_9_m;
  wire n141_ch0_10_p;
  wire n142_ch0_10_m;
  wire n143_ch0_11_p;
  wire n144_ch0_11_m;
  wire n145_ch0_12_p;
  wire n146_ch0_12_m;
  wire n147_ch0_13_p;
  wire n148_ch0_13_m;
  wire n149_ch0_14_p;
  wire n150_ch0_14_m;
  wire n151_ch0_15_p;
  wire n152_ch0_15_m;
  wire n153_ch0_16_p;
  wire n154_ch0_16_m;
  wire n155_ch0_17_p;
  wire n156_ch0_17_m;
  wire n157_ch0_18_p;
  wire n158_ch0_18_m;
  wire n159_ch0_19_p;
  wire n160_ch0_19_m;
  wire n161_ch0_20_p;
  wire n162_ch0_20_m;
  wire n163_ch0_21_p;
  wire n164_ch0_21_m;
  wire n165_ch0_22_p;
  wire n166_ch0_22_m;
  wire n167_ch0_23_p;
  wire n168_ch0_23_m;
  wire n203_ch0_12_p;
  wire n204_ch0_12_m;
  wire n205_ch0_13_p;
  wire n206_ch0_13_m;
  wire n207_ch0_14_p;
  wire n208_ch0_14_m;
  wire n209_ch0_15_p;
  wire n210_ch0_15_m;
  wire n211_ch0_16_p;
  wire n212_ch0_16_m;
  wire n213_ch0_17_p;
  wire n214_ch0_17_m;
  wire n215_ch0_18_p;
  wire n216_ch0_18_m;
  wire n217_ch0_19_p;
  wire n218_ch0_19_m;
  wire n219_ch0_20_p;
  wire n220_ch0_20_m;
  wire n221_ch0_21_p;
  wire n222_ch0_21_m;
  wire n223_ch0_22_p;
  wire n224_ch0_22_m;
  wire n225_ch0_23_p;
  wire n226_ch0_23_m;
  wire n227_ch0_24_p;
  wire n228_ch0_24_m;
  wire n229_ch0_25_p;
  wire n230_ch0_25_m;
  wire n231_ch0_26_p;
  wire n232_ch0_26_m;
  wire n233_ch0_27_p;
  wire n234_ch0_27_m;
  wire n235_ch0_28_p;
  wire n236_ch0_28_m;
  wire n271_C0o3g_0;
  wire n272_C0o3g_1;
  wire n273_C0o3g_0;
  wire n274_C0o3g_1;
  wire n275_C0o5g_0;
  wire n276_C0o5g_1;
  wire n277_C0o5g_2;
  wire n278_C1o2g_0;
  wire n279_C1o2g_1;
  wire n280_C1o2g_0;
  wire n281_C1o2g_1;
  wire n282_C1o2g_0;
  wire n283_C1o2g_1;
  wire n284_C1o2g_0;
  wire n285_C1o2g_1;
  wire n286_C1o2g_0;
  wire n287_C1o2g_1;
  wire n288_C2o1g_0;
  wire n289_C2o1g_1;
  wire n290_C2o1g_0;
  wire n291_C2o1g_1;
  wire n292_C2o1g_0;
  wire n293_C2o1g_1;
  wire n294_C2o1g_0;
  wire n295_C2o1g_1;
  wire n296_C2o1g_0;
  wire n297_C2o1g_1;
  wire n298_C2o1g_0;
  wire n299_C2o1g_1;
  wire n300_C2o1g_0;
  wire n301_C2o1g_1;
  wire n302_C2o1g_0;
  wire n303_C2o1g_1;
  wire n304_C2o1g_0;
  wire n305_C2o1g_1;
  wire n306_C2o1g_0;
  wire n307_C2o1g_1;
  wire n308_C2o1g_0;
  wire n309_C2o1g_1;
  wire n310_C2o1g_0;
  wire n311_C2o1g_1;
  wire n312_C2o1g_0;
  wire n313_C2o1g_1;
  wire n314_C2o1g_0;
  wire n315_C2o1g_1;
  wire n316_C2o1g_0;
  wire n317_C2o1g_1;
  wire n318_C2o1g_0;
  wire n319_C2o1g_1;
  wire n320_C2o1g_0;
  wire n321_C2o1g_1;
  wire n322_C2o1g_0;
  wire n323_C2o1g_1;
  wire n324_C2o1g_0;
  wire n325_C2o1g_1;
  wire n326_C2o1g_0;
  wire n327_C2o1g_1;
  wire n328_C2o1g_0;
  wire n329_C2o1g_1;
  wire n330_C2o1g_0;
  wire n331_C2o1g_1;
  wire n332_C2o1g_0;
  wire n333_C2o1g_1;
  wire n334_C2o1g_0;
  wire n335_C2o1g_1;
  wire n336_C2o1g_0;
  wire n337_C2o1g_1;
  wire n338_ch1_9_p;
  wire n339_ch1_9_m;
  wire n340_ch1_10_p;
  wire n341_ch1_10_m;
  wire n342_ch1_11_p;
  wire n343_ch1_11_m;
  wire n344_ch1_12_p;
  wire n345_ch1_12_m;
  wire n346_ch1_13_p;
  wire n347_ch1_13_m;
  wire n348_ch1_14_p;
  wire n349_ch1_14_m;
  wire n350_ch1_15_p;
  wire n351_ch1_15_m;
  wire n352_ch1_16_p;
  wire n353_ch1_16_m;
  wire n354_ch1_17_p;
  wire n355_ch1_17_m;
  wire n356_ch1_18_p;
  wire n357_ch1_18_m;
  wire n358_ch1_19_p;
  wire n359_ch1_19_m;
  wire n360_ch1_20_p;
  wire n361_ch1_20_m;
  wire n362_ch1_21_p;
  wire n363_ch1_21_m;
  wire n364_ch1_22_p;
  wire n365_ch1_22_m;
  wire n366_ch1_23_p;
  wire n367_ch1_23_m;
  wire n368_ch1_24_p;
  wire n369_ch1_24_m;
  wire n370_ch1_25_p;
  wire n371_ch1_25_m;
  wire n406_ch1_7_p;
  wire n407_ch1_7_m;
  wire n408_ch1_8_p;
  wire n409_ch1_8_m;
  wire n410_ch1_9_p;
  wire n411_ch1_9_m;
  wire n412_ch1_10_p;
  wire n413_ch1_10_m;
  wire n414_ch1_11_p;
  wire n415_ch1_11_m;
  wire n416_ch1_12_p;
  wire n417_ch1_12_m;
  wire n418_ch1_13_p;
  wire n419_ch1_13_m;
  wire n420_ch1_14_p;
  wire n421_ch1_14_m;
  wire n422_ch1_15_p;
  wire n423_ch1_15_m;
  wire n424_ch1_16_p;
  wire n425_ch1_16_m;
  wire n426_ch1_17_p;
  wire n427_ch1_17_m;
  wire n428_ch1_18_p;
  wire n429_ch1_18_m;
  wire n430_ch1_19_p;
  wire n431_ch1_19_m;
  wire n432_ch1_20_p;
  wire n433_ch1_20_m;
  wire n434_ch1_21_p;
  wire n435_ch1_21_m;
  wire n436_ch1_22_p;
  wire n437_ch1_22_m;
  wire n438_ch1_23_p;
  wire n439_ch1_23_m;
  wire n440_ch1_24_p;
  wire n441_ch1_24_m;
  wire n442_ch1_25_p;
  wire n443_ch1_25_m;
  wire n444_ch1_26_p;
  wire n445_ch1_26_m;
  wire n446_ch1_27_p;
  wire n447_ch1_27_m;
  wire n490_C0o3g_0;
  wire n491_C0o3g_1;
  wire n492_C0o3g_0;
  wire n493_C0o3g_1;
  wire n494_C1o2g_0;
  wire n495_C1o2g_1;
  wire n496_C1o3g_0;
  wire n497_C1o3g_1;
  wire n498_C1o3g_2;
  wire n499_C2o1g_0;
  wire n500_C2o1g_1;
  wire n501_C2o1g_0;
  wire n502_C2o1g_1;
  wire n503_ch2_4_p;
  wire n504_ch2_4_m;
  wire n505_ch2_5_p;
  wire n506_ch2_5_m;
  wire n507_ch2_6_p;
  wire n508_ch2_6_m;
  wire n509_ch2_7_p;
  wire n510_ch2_7_m;
  wire n511_ch2_8_p;
  wire n512_ch2_8_m;
  wire n513_ch2_9_p;
  wire n514_ch2_9_m;
  wire n515_ch2_10_p;
  wire n516_ch2_10_m;
  wire n517_ch2_11_p;
  wire n518_ch2_11_m;
  wire n519_ch2_12_p;
  wire n520_ch2_12_m;
  wire n521_ch2_13_p;
  wire n522_ch2_13_m;
  wire n523_ch2_14_p;
  wire n524_ch2_14_m;
  wire n525_ch2_15_p;
  wire n526_ch2_15_m;
  wire n527_ch2_16_p;
  wire n528_ch2_16_m;
  wire n529_ch2_17_p;
  wire n530_ch2_17_m;
  wire n531_ch2_18_p;
  wire n532_ch2_18_m;
  wire n533_ch2_19_p;
  wire n534_ch2_19_m;
  wire n535_ch2_20_p;
  wire n536_ch2_20_m;
  wire n537_ch2_21_p;
  wire n538_ch2_21_m;
  wire n539_ch2_22_p;
  wire n540_ch2_22_m;
  wire n541_ch2_23_p;
  wire n542_ch2_23_m;
  wire n543_ch2_24_p;
  wire n544_ch2_24_m;
  wire n545_ch2_25_p;
  wire n546_ch2_25_m;
  wire n547_ch2_26_p;
  wire n548_ch2_26_m;
  wire n549_ch2_27_p;
  wire n550_ch2_27_m;
  wire n551_ch2_28_p;
  wire n552_ch2_28_m;
  wire n553_ch2_29_p;
  wire n554_ch2_29_m;
  wire n555_ch2_30_p;
  wire n556_ch2_30_m;
  wire n557_ch2_31_p;
  wire n558_ch2_31_m;
  wire n169_sum0_7;
  wire n170_co0_7;
  wire n171_sum0_8;
  wire n172_co0_8;
  wire n173_sum0_9;
  wire n174_co0_9;
  wire n175_sum0_10;
  wire n176_co0_10;
  wire n177_sum0_11;
  wire n178_co0_11;
  wire n179_sum0_12;
  wire n180_co0_12;
  wire n181_sum0_13;
  wire n182_co0_13;
  wire n183_sum0_14;
  wire n184_co0_14;
  wire n185_sum0_15;
  wire n186_co0_15;
  wire n187_sum0_16;
  wire n188_co0_16;
  wire n189_sum0_17;
  wire n190_co0_17;
  wire n191_sum0_18;
  wire n192_co0_18;
  wire n193_sum0_19;
  wire n194_co0_19;
  wire n195_sum0_20;
  wire n196_co0_20;
  wire n197_sum0_21;
  wire n198_co0_21;
  wire n199_sum0_22;
  wire n200_co0_22;
  wire n201_sum0_23;
  wire n202_co0_23;
  wire n237_sum0_12;
  wire n238_co0_12;
  wire n239_sum0_13;
  wire n240_co0_13;
  wire n241_sum0_14;
  wire n242_co0_14;
  wire n243_sum0_15;
  wire n244_co0_15;
  wire n245_sum0_16;
  wire n246_co0_16;
  wire n247_sum0_17;
  wire n248_co0_17;
  wire n249_sum0_18;
  wire n250_co0_18;
  wire n251_sum0_19;
  wire n252_co0_19;
  wire n253_sum0_20;
  wire n254_co0_20;
  wire n255_sum0_21;
  wire n256_co0_21;
  wire n257_sum0_22;
  wire n258_co0_22;
  wire n259_sum0_23;
  wire n260_co0_23;
  wire n261_sum0_24;
  wire n262_co0_24;
  wire n263_sum0_25;
  wire n264_co0_25;
  wire n265_sum0_26;
  wire n266_co0_26;
  wire n267_sum0_27;
  wire n268_co0_27;
  wire n269_sum0_28;
  wire n270_co0_28;
  wire n372_sum1_9;
  wire n373_co1_9;
  wire n374_sum1_10;
  wire n375_co1_10;
  wire n376_sum1_11;
  wire n377_co1_11;
  wire n378_sum1_12;
  wire n379_co1_12;
  wire n380_sum1_13;
  wire n381_co1_13;
  wire n382_sum1_14;
  wire n383_co1_14;
  wire n384_sum1_15;
  wire n385_co1_15;
  wire n386_sum1_16;
  wire n387_co1_16;
  wire n388_sum1_17;
  wire n389_co1_17;
  wire n390_sum1_18;
  wire n391_co1_18;
  wire n392_sum1_19;
  wire n393_co1_19;
  wire n394_sum1_20;
  wire n395_co1_20;
  wire n396_sum1_21;
  wire n397_co1_21;
  wire n398_sum1_22;
  wire n399_co1_22;
  wire n400_sum1_23;
  wire n401_co1_23;
  wire n402_sum1_24;
  wire n403_co1_24;
  wire n404_sum1_25;
  wire n405_co1_25;
  wire n448_sum1_7;
  wire n449_co1_7;
  wire n450_sum1_8;
  wire n451_co1_8;
  wire n452_sum1_9;
  wire n453_co1_9;
  wire n454_sum1_10;
  wire n455_co1_10;
  wire n456_sum1_11;
  wire n457_co1_11;
  wire n458_sum1_12;
  wire n459_co1_12;
  wire n460_sum1_13;
  wire n461_co1_13;
  wire n462_sum1_14;
  wire n463_co1_14;
  wire n464_sum1_15;
  wire n465_co1_15;
  wire n466_sum1_16;
  wire n467_co1_16;
  wire n468_sum1_17;
  wire n469_co1_17;
  wire n470_sum1_18;
  wire n471_co1_18;
  wire n472_sum1_19;
  wire n473_co1_19;
  wire n474_sum1_20;
  wire n475_co1_20;
  wire n476_sum1_21;
  wire n477_co1_21;
  wire n478_sum1_22;
  wire n479_co1_22;
  wire n480_sum1_23;
  wire n481_co1_23;
  wire n482_sum1_24;
  wire n483_co1_24;
  wire n484_sum1_25;
  wire n485_co1_25;
  wire n486_sum1_26;
  wire n487_co1_26;
  wire n488_sum1_27;
  wire n489_co1_27;
  wire n559_sum2_4;
  wire n560_co2_4;
  wire n561_sum2_5;
  wire n562_co2_5;
  wire n563_sum2_6;
  wire n564_co2_6;
  wire n565_sum2_7;
  wire n566_co2_7;
  wire n567_sum2_8;
  wire n568_co2_8;
  wire n569_sum2_9;
  wire n570_co2_9;
  wire n571_sum2_10;
  wire n572_co2_10;
  wire n573_sum2_11;
  wire n574_co2_11;
  wire n575_sum2_12;
  wire n576_co2_12;
  wire n577_sum2_13;
  wire n578_co2_13;
  wire n579_sum2_14;
  wire n580_co2_14;
  wire n581_sum2_15;
  wire n582_co2_15;
  wire n583_sum2_16;
  wire n584_co2_16;
  wire n585_sum2_17;
  wire n586_co2_17;
  wire n587_sum2_18;
  wire n588_co2_18;
  wire n589_sum2_19;
  wire n590_co2_19;
  wire n591_sum2_20;
  wire n592_co2_20;
  wire n593_sum2_21;
  wire n594_co2_21;
  wire n595_sum2_22;
  wire n596_co2_22;
  wire n597_sum2_23;
  wire n598_co2_23;
  wire n599_sum2_24;
  wire n600_co2_24;
  wire n601_sum2_25;
  wire n602_co2_25;
  wire n603_sum2_26;
  wire n604_co2_26;
  wire n605_sum2_27;
  wire n606_co2_27;
  wire n607_sum2_28;
  wire n608_co2_28;
  wire n609_sum2_29;
  wire n610_co2_29;
  wire n611_sum2_30;
  wire n612_co2_30;
  wire n613_sum2_31;
  wire n614_co2_31;
  (* RLOC = "X0Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[0]), .I1(b[11]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h8888888888888888)) u1 (.O(n2_R1x1_0),
    .I0(a[8]), .I1(b[9]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h8888888888888888)) u2 (.O(n3_R1x1_0),
    .I0(a[15]), .I1(b[15]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u3 (.O6(n4_R1x2_0), .O5(n5_R1x2_1),
    .I0(a[12]), .I1(b[9]), .I2(b[10]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u4 (.O6(n6_R2x1_0), .O5(n7_R2x1_1),
    .I0(a[3]), .I1(a[4]), .I2(b[5]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u5 (.O6(n8_R2x1_0), .O5(n9_R2x1_1),
    .I0(a[9]), .I1(a[10]), .I2(b[12]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u6 (.O6(n10_R2x1_0), .O5(n11_R2x1_1),
    .I0(a[11]), .I1(a[12]), .I2(b[12]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n12_R2x2_0), .O5(n13_R2x2_1),
    .I0(a[13]), .I1(a[14]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u8 (.O6(n14_R2x2_2), .O5(n15_R2x2_3),
    .I0(a[13]), .I1(a[14]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n16_R3x2_0), .O5(n17_R3x2_1),
    .I0(a[13]), .I1(a[14]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u10 (.O6(n18_R3x2_2), .O5(n19_R3x2_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u11 (.O(n20_R3x2_4),
    .I0(a[14]), .I1(a[15]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u12 (.O6(n21_R3x3_0), .O5(n22_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u13 (.O(n23_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u14 (.O(n24_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u15 (.O(n25_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u16 (.O(n26_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u17 (.O6(n27_R3x3_0), .O5(n28_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u18 (.O(n29_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u19 (.O(n30_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u20 (.O(n31_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u21 (.O(n32_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u22 (.O6(n33_R3x3_0), .O5(n34_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u23 (.O(n35_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u24 (.O(n36_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u25 (.O(n37_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u26 (.O(n38_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X1Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u27 (.O6(n39_R3x3_0), .O5(n40_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u28 (.O(n41_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u29 (.O(n42_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u30 (.O(n43_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u31 (.O(n44_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u32 (.O6(n45_R3x3_0), .O5(n46_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u33 (.O(n47_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u34 (.O(n48_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u35 (.O(n49_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X2Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u36 (.O(n50_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X2Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u37 (.O6(n51_R3x3_0), .O5(n52_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u38 (.O(n53_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u39 (.O(n54_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u40 (.O(n55_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u41 (.O(n56_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u42 (.O6(n57_R3x3_0), .O5(n58_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u43 (.O(n59_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u44 (.O(n60_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u45 (.O(n61_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u46 (.O(n62_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u47 (.O6(n63_R3x3_0), .O5(n64_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u48 (.O(n65_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u49 (.O(n66_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u50 (.O(n67_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u51 (.O(n68_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u52 (.O6(n69_R3x3_0), .O5(n70_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u53 (.O(n71_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u54 (.O(n72_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u55 (.O(n73_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u56 (.O(n74_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u57 (.O6(n75_R3x3_0), .O5(n76_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u58 (.O(n77_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u59 (.O(n78_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X5Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u60 (.O(n79_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X5Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u61 (.O(n80_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X5Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u62 (.O6(n81_R3x3_0), .O5(n82_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u63 (.O(n83_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u64 (.O(n84_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u65 (.O(n85_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u66 (.O(n86_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u67 (.O6(n87_R3x3_0), .O5(n88_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u68 (.O(n89_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u69 (.O(n90_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u70 (.O(n91_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u71 (.O(n92_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u72 (.O6(n93_R3x3_0), .O5(n94_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u73 (.O(n95_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X5Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u74 (.O(n96_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X5Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u75 (.O(n97_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X5Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u76 (.O(n98_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X5Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u77 (.O6(n99_R3x3_0), .O5(n100_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u78 (.O(n101_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X5Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u79 (.O(n102_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X5Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u80 (.O(n103_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X5Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u81 (.O(n104_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X5Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u82 (.O6(n105_R3x3_0), .O5(n106_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u83 (.O(n107_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u84 (.O(n108_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u85 (.O(n109_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y6", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u86 (.O(n110_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X5Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u87 (.O6(n111_R3x3_0), .O5(n112_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u88 (.O(n113_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u89 (.O(n114_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u90 (.O(n115_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X5Y7", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u91 (.O(n116_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X6Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u92 (.O6(n117_R3x3_0), .O5(n118_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u93 (.O(n119_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X6Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u94 (.O(n120_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X6Y0", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u95 (.O(n121_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X6Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u96 (.O(n122_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X6Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u97 (.O6(n123_R3x3_0), .O5(n124_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u98 (.O(n125_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X6Y1", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u99 (.O(n126_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X6Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u100 (.O(n127_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X6Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u101 (.O(n128_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X6Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u102 (.O6(n129_R3x3_0), .O5(n130_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u103 (.O(n131_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X6Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u104 (.O(n132_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X6Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u105 (.O(n133_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X6Y3", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u106 (.O(n134_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X0Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7878787800000000)) u107 (.O6(n135_ch0_7_p), .O5(n136_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(n30_R3x3_3), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u108 (.O6(n137_ch0_8_p), .O5(n138_ch0_8_m),
    .I0(a[0]), .I1(b[7]), .I2(n30_R3x3_3), .I3(n6_R2x1_0), .I4(n31_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u109 (.O6(n139_ch0_9_p), .O5(n140_ch0_9_m),
    .I0(n6_R2x1_0), .I1(n31_R3x3_4), .I2(n7_R2x1_1), .I3(n32_R3x3_5), .I4(n34_R3x3_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u110 (.O6(n141_ch0_10_p), .O5(n142_ch0_10_m),
    .I0(n7_R2x1_1), .I1(n32_R3x3_5), .I2(n34_R3x3_1), .I3(n35_R3x3_2), .I4(n50_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u111 (.O6(n143_ch0_11_p), .O5(n144_ch0_11_m),
    .I0(n35_R3x3_2), .I1(n50_R3x3_5), .I2(a[6]), .I3(b[5]), .I4(n1_R1x1_0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u112 (.O6(n145_ch0_12_p), .O5(n146_ch0_12_m),
    .I0(a[6]), .I1(b[5]), .I2(n1_R1x1_0), .I3(n37_R3x3_4), .I4(n39_R3x3_0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u113 (.O6(n147_ch0_13_p), .O5(n148_ch0_13_m),
    .I0(n37_R3x3_4), .I1(n39_R3x3_0), .I2(n16_R3x2_0), .I3(n38_R3x3_5), .I4(n40_R3x3_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u114 (.O6(n149_ch0_14_p), .O5(n150_ch0_14_m),
    .I0(n16_R3x2_0), .I1(n38_R3x3_5), .I2(n40_R3x3_1), .I3(n17_R3x2_1), .I4(n41_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u115 (.O6(n151_ch0_15_p), .O5(n152_ch0_15_m),
    .I0(n17_R3x2_1), .I1(n41_R3x3_2), .I2(n18_R3x2_2), .I3(n42_R3x3_3), .I4(n60_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u116 (.O6(n153_ch0_16_p), .O5(n154_ch0_16_m),
    .I0(n18_R3x2_2), .I1(n42_R3x3_3), .I2(n60_R3x3_3), .I3(n19_R3x2_3), .I4(n43_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u117 (.O6(n155_ch0_17_p), .O5(n156_ch0_17_m),
    .I0(n19_R3x2_3), .I1(n43_R3x3_4), .I2(n2_R1x1_0), .I3(n20_R3x2_4), .I4(n44_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u118 (.O6(n157_ch0_18_p), .O5(n158_ch0_18_m),
    .I0(n2_R1x1_0), .I1(n20_R3x2_4), .I2(n44_R3x3_5), .I3(n12_R2x2_0), .I4(n66_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u119 (.O6(n159_ch0_19_p), .O5(n160_ch0_19_m),
    .I0(n12_R2x2_0), .I1(n66_R3x3_3), .I2(n13_R2x2_1), .I3(n67_R3x3_4), .I4(n78_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u120 (.O6(n161_ch0_20_p), .O5(n162_ch0_20_m),
    .I0(n13_R2x2_1), .I1(n67_R3x3_4), .I2(n78_R3x3_3), .I3(n14_R2x2_2), .I4(n68_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u121 (.O6(n163_ch0_21_p), .O5(n164_ch0_21_m),
    .I0(n14_R2x2_2), .I1(n68_R3x3_5), .I2(n4_R1x2_0), .I3(n8_R2x1_0), .I4(n15_R2x2_3), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u122 (.O6(n165_ch0_22_p), .O5(n166_ch0_22_m),
    .I0(n4_R1x2_0), .I1(n8_R2x1_0), .I2(n15_R2x2_3), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u123 (.O6(n167_ch0_23_p), .O5(n168_ch0_23_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u124 (.O6(n203_ch0_12_p), .O5(n204_ch0_12_m),
    .I0(n54_R3x3_3), .I1(n57_R3x3_0), .I2(n69_R3x3_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u125 (.O6(n205_ch0_13_p), .O5(n206_ch0_13_m),
    .I0(n54_R3x3_3), .I1(n57_R3x3_0), .I2(n69_R3x3_0), .I3(n55_R3x3_4), .I4(n58_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u126 (.O6(n207_ch0_14_p), .O5(n208_ch0_14_m),
    .I0(n55_R3x3_4), .I1(n58_R3x3_1), .I2(n56_R3x3_5), .I3(n59_R3x3_2), .I4(n71_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u127 (.O6(n209_ch0_15_p), .O5(n210_ch0_15_m),
    .I0(n56_R3x3_5), .I1(n59_R3x3_2), .I2(n71_R3x3_2), .I3(n63_R3x3_0), .I4(n72_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u128 (.O6(n211_ch0_16_p), .O5(n212_ch0_16_m),
    .I0(n63_R3x3_0), .I1(n72_R3x3_3), .I2(n61_R3x3_4), .I3(n64_R3x3_1), .I4(n73_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u129 (.O6(n213_ch0_17_p), .O5(n214_ch0_17_m),
    .I0(n61_R3x3_4), .I1(n64_R3x3_1), .I2(n73_R3x3_4), .I3(n62_R3x3_5), .I4(n65_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u130 (.O6(n215_ch0_18_p), .O5(n216_ch0_18_m),
    .I0(n62_R3x3_5), .I1(n65_R3x3_2), .I2(n77_R3x3_2), .I3(n97_R3x3_4), .I4(n100_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u131 (.O6(n217_ch0_19_p), .O5(n218_ch0_19_m),
    .I0(n77_R3x3_2), .I1(n97_R3x3_4), .I2(n100_R3x3_1), .I3(n81_R3x3_0), .I4(n98_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u132 (.O6(n219_ch0_20_p), .O5(n220_ch0_20_m),
    .I0(n81_R3x3_0), .I1(n98_R3x3_5), .I2(n79_R3x3_4), .I3(n82_R3x3_1), .I4(n102_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u133 (.O6(n221_ch0_21_p), .O5(n222_ch0_21_m),
    .I0(n79_R3x3_4), .I1(n82_R3x3_1), .I2(n102_R3x3_3), .I3(n80_R3x3_5), .I4(n83_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u134 (.O6(n223_ch0_22_p), .O5(n224_ch0_22_m),
    .I0(n80_R3x3_5), .I1(n83_R3x3_2), .I2(n5_R1x2_1), .I3(n9_R2x1_1), .I4(n84_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u135 (.O6(n225_ch0_23_p), .O5(n226_ch0_23_m),
    .I0(n5_R1x2_1), .I1(n9_R2x1_1), .I2(n84_R3x3_3), .I3(n10_R2x1_0), .I4(n85_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u136 (.O6(n227_ch0_24_p), .O5(n228_ch0_24_m),
    .I0(n10_R2x1_0), .I1(n85_R3x3_4), .I2(n11_R2x1_1), .I3(n86_R3x3_5), .I4(n112_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u137 (.O6(n229_ch0_25_p), .O5(n230_ch0_25_m),
    .I0(n11_R2x1_1), .I1(n86_R3x3_5), .I2(n112_R3x3_1), .I3(n113_R3x3_2), .I4(n128_R3x3_5), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u138 (.O6(n231_ch0_26_p), .O5(n232_ch0_26_m),
    .I0(n113_R3x3_2), .I1(n128_R3x3_5), .I2(a[13]), .I3(b[13]), .I4(n114_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h8080808080808080)) u139 (.O6(n233_ch0_27_p), .O5(n234_ch0_27_m),
    .I0(a[13]), .I1(b[13]), .I2(n114_R3x3_3), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u140 (.O6(n235_ch0_28_p), .O5(n236_ch0_28_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u141 (.O6(n271_C0o3g_0), .O5(n272_C0o3g_1),
    .I0(n92_R3x3_5), .I1(n93_R3x3_0), .I2(n107_R3x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u142 (.O6(n273_C0o3g_0), .O5(n274_C0o3g_1),
    .I0(n75_R3x3_0), .I1(n95_R3x3_2), .I2(n109_R3x3_4), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h96696996177E7EE8)) u143 (.O6(n275_C0o5g_0), .O5(n276_C0o5g_1),
    .I0(n74_R3x3_5), .I1(n76_R3x3_1), .I2(n96_R3x3_3), .I3(n99_R3x3_0), .I4(n110_R3x3_5), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'hE8808000E8808000)) u144 (.O(n277_C0o5g_2),
    .I0(n74_R3x3_5), .I1(n76_R3x3_1), .I2(n96_R3x3_3), .I3(n99_R3x3_0), .I4(n110_R3x3_5), .I5(1'b0));
  (* RLOC = "X6Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u145 (.O6(n278_C1o2g_0), .O5(n279_C1o2g_1),
    .I0(a[1]), .I1(b[3]), .I2(n25_R3x3_4), .I3(n27_R3x3_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u146 (.O6(n280_C1o2g_0), .O5(n281_C1o2g_1),
    .I0(a[2]), .I1(b[3]), .I2(n26_R3x3_5), .I3(n28_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u147 (.O6(n282_C1o2g_0), .O5(n283_C1o2g_1),
    .I0(a[5]), .I1(b[1]), .I2(n29_R3x3_2), .I3(n46_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u148 (.O6(n284_C1o2g_0), .O5(n285_C1o2g_1),
    .I0(a[2]), .I1(b[11]), .I2(n70_R3x3_1), .I3(n91_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u149 (.O6(n286_C1o2g_0), .O5(n287_C1o2g_1),
    .I0(a[9]), .I1(b[15]), .I2(n127_R3x3_4), .I3(n130_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n288_C2o1g_0), .O5(n289_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n24_R3x3_3), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u151 (.O6(n290_C2o1g_0), .O5(n291_C2o1g_1),
    .I0(a[4]), .I1(b[1]), .I2(a[5]), .I3(b[0]), .I4(n45_R3x3_0), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u152 (.O6(n292_C2o1g_0), .O5(n293_C2o1g_1),
    .I0(a[6]), .I1(b[1]), .I2(a[7]), .I3(b[0]), .I4(n47_R3x3_2), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u153 (.O6(n294_C2o1g_0), .O5(n295_C2o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(a[6]), .I3(b[2]), .I4(n33_R3x3_0), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u154 (.O6(n296_C2o1g_0), .O5(n297_C2o1g_1),
    .I0(a[7]), .I1(b[1]), .I2(a[8]), .I3(b[0]), .I4(n48_R3x3_3), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u155 (.O6(n298_C2o1g_0), .O5(n299_C2o1g_1),
    .I0(a[2]), .I1(b[7]), .I2(a[6]), .I3(b[3]), .I4(n49_R3x3_4), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u156 (.O6(n300_C2o1g_0), .O5(n301_C2o1g_1),
    .I0(a[8]), .I1(b[1]), .I2(a[9]), .I3(b[0]), .I4(n51_R3x3_0), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u157 (.O6(n302_C2o1g_0), .O5(n303_C2o1g_1),
    .I0(a[5]), .I1(b[5]), .I2(a[6]), .I3(b[4]), .I4(n52_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u158 (.O6(n304_C2o1g_0), .O5(n305_C2o1g_1),
    .I0(a[9]), .I1(b[1]), .I2(a[10]), .I3(b[0]), .I4(n88_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u159 (.O6(n306_C2o1g_0), .O5(n307_C2o1g_1),
    .I0(a[10]), .I1(b[1]), .I2(a[11]), .I3(b[0]), .I4(n36_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u160 (.O6(n308_C2o1g_0), .O5(n309_C2o1g_1),
    .I0(a[1]), .I1(b[11]), .I2(a[7]), .I3(b[5]), .I4(n90_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u161 (.O6(n310_C2o1g_0), .O5(n311_C2o1g_1),
    .I0(a[11]), .I1(b[1]), .I2(a[12]), .I3(b[0]), .I4(n105_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u162 (.O6(n312_C2o1g_0), .O5(n313_C2o1g_1),
    .I0(a[8]), .I1(b[5]), .I2(a[12]), .I3(b[1]), .I4(n106_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u163 (.O6(n314_C2o1g_0), .O5(n315_C2o1g_1),
    .I0(a[0]), .I1(b[15]), .I2(a[6]), .I3(b[9]), .I4(n94_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u164 (.O6(n316_C2o1g_0), .O5(n317_C2o1g_1),
    .I0(a[1]), .I1(b[15]), .I2(a[7]), .I3(b[9]), .I4(n118_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u165 (.O6(n318_C2o1g_0), .O5(n319_C2o1g_1),
    .I0(a[2]), .I1(b[15]), .I2(a[12]), .I3(b[5]), .I4(n119_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u166 (.O6(n320_C2o1g_0), .O5(n321_C2o1g_1),
    .I0(a[3]), .I1(b[15]), .I2(a[12]), .I3(b[6]), .I4(n120_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u167 (.O6(n322_C2o1g_0), .O5(n323_C2o1g_1),
    .I0(a[4]), .I1(b[15]), .I2(a[12]), .I3(b[7]), .I4(n101_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u168 (.O6(n324_C2o1g_0), .O5(n325_C2o1g_1),
    .I0(a[5]), .I1(b[15]), .I2(a[9]), .I3(b[11]), .I4(n122_R3x3_5), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u169 (.O6(n326_C2o1g_0), .O5(n327_C2o1g_1),
    .I0(a[12]), .I1(b[8]), .I2(a[15]), .I3(b[5]), .I4(n123_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u170 (.O6(n328_C2o1g_0), .O5(n329_C2o1g_1),
    .I0(a[10]), .I1(b[11]), .I2(a[15]), .I3(b[6]), .I4(n103_R3x3_4), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u171 (.O6(n330_C2o1g_0), .O5(n331_C2o1g_1),
    .I0(a[9]), .I1(b[13]), .I2(a[11]), .I3(b[11]), .I4(n104_R3x3_5), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u172 (.O6(n332_C2o1g_0), .O5(n333_C2o1g_1),
    .I0(a[9]), .I1(b[14]), .I2(a[12]), .I3(b[11]), .I4(n111_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u173 (.O6(n334_C2o1g_0), .O5(n335_C2o1g_1),
    .I0(a[13]), .I1(b[14]), .I2(a[14]), .I3(b[13]), .I4(n115_R3x3_4), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u174 (.O6(n336_C2o1g_0), .O5(n337_C2o1g_1),
    .I0(a[13]), .I1(b[15]), .I2(a[14]), .I3(b[14]), .I4(n116_R3x3_5), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u175 (.O6(n338_ch1_9_p), .O5(n339_ch1_9_m),
    .I0(n87_R3x3_0), .I1(n173_sum0_9), .I2(n295_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u176 (.O6(n340_ch1_10_p), .O5(n341_ch1_10_m),
    .I0(n87_R3x3_0), .I1(n173_sum0_9), .I2(n295_C2o1g_1), .I3(n175_sum0_10), .I4(n299_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u177 (.O6(n342_ch1_11_p), .O5(n343_ch1_11_m),
    .I0(n175_sum0_10), .I1(n299_C2o1g_1), .I2(n53_R3x3_2), .I3(n89_R3x3_2), .I4(n177_sum0_11), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u178 (.O6(n344_ch1_12_p), .O5(n345_ch1_12_m),
    .I0(n53_R3x3_2), .I1(n89_R3x3_2), .I2(n177_sum0_11), .I3(n179_sum0_12), .I4(n237_sum0_12), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u179 (.O6(n346_ch1_13_p), .O5(n347_ch1_13_m),
    .I0(n179_sum0_12), .I1(n237_sum0_12), .I2(n181_sum0_13), .I3(n239_sum0_13), .I4(n284_C1o2g_0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u180 (.O6(n348_ch1_14_p), .O5(n349_ch1_14_m),
    .I0(n181_sum0_13), .I1(n239_sum0_13), .I2(n284_C1o2g_0), .I3(n183_sum0_14), .I4(n241_sum0_14), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u181 (.O6(n350_ch1_15_p), .O5(n351_ch1_15_m),
    .I0(n183_sum0_14), .I1(n241_sum0_14), .I2(n108_R3x3_3), .I3(n117_R3x3_0), .I4(n185_sum0_15), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u182 (.O6(n352_ch1_16_p), .O5(n353_ch1_16_m),
    .I0(n108_R3x3_3), .I1(n117_R3x3_0), .I2(n185_sum0_15), .I3(n187_sum0_16), .I4(n245_sum0_16), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u183 (.O6(n354_ch1_17_p), .O5(n355_ch1_17_m),
    .I0(n187_sum0_16), .I1(n245_sum0_16), .I2(n189_sum0_17), .I3(n247_sum0_17), .I4(n274_C0o3g_1), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u184 (.O6(n356_ch1_18_p), .O5(n357_ch1_18_m),
    .I0(n189_sum0_17), .I1(n247_sum0_17), .I2(n274_C0o3g_1), .I3(n191_sum0_18), .I4(n249_sum0_18), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u185 (.O6(n358_ch1_19_p), .O5(n359_ch1_19_m),
    .I0(n191_sum0_18), .I1(n249_sum0_18), .I2(n121_R3x3_4), .I3(n193_sum0_19), .I4(n251_sum0_19), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u186 (.O6(n360_ch1_20_p), .O5(n361_ch1_20_m),
    .I0(n121_R3x3_4), .I1(n193_sum0_19), .I2(n251_sum0_19), .I3(n195_sum0_20), .I4(n253_sum0_20), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u187 (.O6(n362_ch1_21_p), .O5(n363_ch1_21_m),
    .I0(n195_sum0_20), .I1(n253_sum0_20), .I2(n124_R3x3_1), .I3(n197_sum0_21), .I4(n255_sum0_21), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u188 (.O6(n364_ch1_22_p), .O5(n365_ch1_22_m),
    .I0(n124_R3x3_1), .I1(n197_sum0_21), .I2(n255_sum0_21), .I3(n125_R3x3_2), .I4(n199_sum0_22), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u189 (.O6(n366_ch1_23_p), .O5(n367_ch1_23_m),
    .I0(n125_R3x3_2), .I1(n199_sum0_22), .I2(n126_R3x3_3), .I3(n129_R3x3_0), .I4(n201_sum0_23), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u190 (.O6(n368_ch1_24_p), .O5(n369_ch1_24_m),
    .I0(n126_R3x3_3), .I1(n129_R3x3_0), .I2(n201_sum0_23), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u191 (.O6(n370_ch1_25_p), .O5(n371_ch1_25_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u192 (.O6(n406_ch1_7_p), .O5(n407_ch1_7_m),
    .I0(n169_sum0_7), .I1(n283_C1o2g_1), .I2(n292_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u193 (.O6(n408_ch1_8_p), .O5(n409_ch1_8_m),
    .I0(n169_sum0_7), .I1(n283_C1o2g_1), .I2(n292_C2o1g_0), .I3(n171_sum0_8), .I4(n293_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u194 (.O6(n410_ch1_9_p), .O5(n411_ch1_9_m),
    .I0(n171_sum0_8), .I1(n293_C2o1g_1), .I2(n297_C2o1g_1), .I3(n298_C2o1g_0), .I4(n300_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u195 (.O6(n412_ch1_10_p), .O5(n413_ch1_10_m),
    .I0(n297_C2o1g_1), .I1(n298_C2o1g_0), .I2(n300_C2o1g_0), .I3(n301_C2o1g_1), .I4(n302_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u196 (.O6(n414_ch1_11_p), .O5(n415_ch1_11_m),
    .I0(n301_C2o1g_1), .I1(n302_C2o1g_0), .I2(n303_C2o1g_1), .I3(n305_C2o1g_1), .I4(n306_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u197 (.O6(n416_ch1_12_p), .O5(n417_ch1_12_m),
    .I0(n303_C2o1g_1), .I1(n305_C2o1g_1), .I2(n306_C2o1g_0), .I3(n307_C2o1g_1), .I4(n308_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u198 (.O6(n418_ch1_13_p), .O5(n419_ch1_13_m),
    .I0(n307_C2o1g_1), .I1(n308_C2o1g_0), .I2(n309_C2o1g_1), .I3(n311_C2o1g_1), .I4(n312_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u199 (.O6(n420_ch1_14_p), .O5(n421_ch1_14_m),
    .I0(n309_C2o1g_1), .I1(n311_C2o1g_1), .I2(n312_C2o1g_0), .I3(n271_C0o3g_0), .I4(n285_C1o2g_1), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u200 (.O6(n422_ch1_15_p), .O5(n423_ch1_15_m),
    .I0(n271_C0o3g_0), .I1(n285_C1o2g_1), .I2(n243_sum0_15), .I3(n272_C0o3g_1), .I4(n314_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u201 (.O6(n424_ch1_16_p), .O5(n425_ch1_16_m),
    .I0(n243_sum0_15), .I1(n272_C0o3g_1), .I2(n314_C2o1g_0), .I3(n273_C0o3g_0), .I4(n315_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u202 (.O6(n426_ch1_17_p), .O5(n427_ch1_17_m),
    .I0(n273_C0o3g_0), .I1(n315_C2o1g_1), .I2(n275_C0o5g_0), .I3(n317_C2o1g_1), .I4(n318_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u203 (.O6(n428_ch1_18_p), .O5(n429_ch1_18_m),
    .I0(n275_C0o5g_0), .I1(n317_C2o1g_1), .I2(n318_C2o1g_0), .I3(n276_C0o5g_1), .I4(n319_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u204 (.O6(n430_ch1_19_p), .O5(n431_ch1_19_m),
    .I0(n276_C0o5g_1), .I1(n319_C2o1g_1), .I2(n277_C0o5g_2), .I3(n321_C2o1g_1), .I4(n322_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u205 (.O6(n432_ch1_20_p), .O5(n433_ch1_20_m),
    .I0(n277_C0o5g_2), .I1(n321_C2o1g_1), .I2(n322_C2o1g_0), .I3(n323_C2o1g_1), .I4(n324_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u206 (.O6(n434_ch1_21_p), .O5(n435_ch1_21_m),
    .I0(n323_C2o1g_1), .I1(n324_C2o1g_0), .I2(n325_C2o1g_1), .I3(n327_C2o1g_1), .I4(n328_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u207 (.O6(n436_ch1_22_p), .O5(n437_ch1_22_m),
    .I0(n325_C2o1g_1), .I1(n327_C2o1g_1), .I2(n328_C2o1g_0), .I3(n257_sum0_22), .I4(n329_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u208 (.O6(n438_ch1_23_p), .O5(n439_ch1_23_m),
    .I0(n257_sum0_22), .I1(n329_C2o1g_1), .I2(n259_sum0_23), .I3(n331_C2o1g_1), .I4(n332_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u209 (.O6(n440_ch1_24_p), .O5(n441_ch1_24_m),
    .I0(n259_sum0_23), .I1(n331_C2o1g_1), .I2(n332_C2o1g_0), .I3(n261_sum0_24), .I4(n286_C1o2g_0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u210 (.O6(n442_ch1_25_p), .O5(n443_ch1_25_m),
    .I0(n261_sum0_24), .I1(n286_C1o2g_0), .I2(n131_R3x3_2), .I3(n263_sum0_25), .I4(n287_C1o2g_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u211 (.O6(n444_ch1_26_p), .O5(n445_ch1_26_m),
    .I0(n131_R3x3_2), .I1(n263_sum0_25), .I2(n287_C1o2g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u212 (.O6(n446_ch1_27_p), .O5(n447_ch1_27_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u213 (.O6(n490_C0o3g_0), .O5(n491_C0o3g_1),
    .I0(n279_C1o2g_1), .I1(n280_C1o2g_0), .I2(n290_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u214 (.O6(n492_C0o3g_0), .O5(n493_C0o3g_1),
    .I0(n133_R3x3_4), .I1(n267_sum0_27), .I2(n334_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u215 (.O6(n494_C1o2g_0), .O5(n495_C1o2g_1),
    .I0(a[6]), .I1(b[0]), .I2(n281_C1o2g_1), .I3(n282_C1o2g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h788787787FF8F880)) u216 (.O6(n496_C1o3g_0), .O5(n497_C1o3g_1),
    .I0(a[15]), .I1(b[13]), .I2(n134_R3x3_5), .I3(n269_sum0_28), .I4(n335_C2o1g_1), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_16x16" *) LUT6 #(.INIT(64'h8000000080000000)) u217 (.O(n498_C1o3g_2),
    .I0(a[15]), .I1(b[13]), .I2(n134_R3x3_5), .I3(n269_sum0_28), .I4(n335_C2o1g_1), .I5(1'b0));
  (* RLOC = "X7Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u218 (.O6(n499_C2o1g_0), .O5(n500_C2o1g_1),
    .I0(a[3]), .I1(b[1]), .I2(a[4]), .I3(b[0]), .I4(n278_C1o2g_0), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u219 (.O6(n501_C2o1g_0), .O5(n502_C2o1g_1),
    .I0(a[14]), .I1(b[15]), .I2(a[15]), .I3(b[14]), .I4(n337_C2o1g_1), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h6666666600000000)) u220 (.O6(n503_ch2_4_p), .O5(n504_ch2_4_m),
    .I0(n289_C2o1g_1), .I1(n499_C2o1g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u221 (.O6(n505_ch2_5_p), .O5(n506_ch2_5_m),
    .I0(n289_C2o1g_1), .I1(n499_C2o1g_0), .I2(n490_C0o3g_0), .I3(n500_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u222 (.O6(n507_ch2_6_p), .O5(n508_ch2_6_m),
    .I0(n490_C0o3g_0), .I1(n500_C2o1g_1), .I2(n291_C2o1g_1), .I3(n491_C0o3g_1), .I4(n494_C1o2g_0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u223 (.O6(n509_ch2_7_p), .O5(n510_ch2_7_m),
    .I0(n291_C2o1g_1), .I1(n491_C0o3g_1), .I2(n494_C1o2g_0), .I3(n448_sum1_7), .I4(n495_C1o2g_1), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u224 (.O6(n511_ch2_8_p), .O5(n512_ch2_8_m),
    .I0(n448_sum1_7), .I1(n495_C1o2g_1), .I2(n294_C2o1g_0), .I3(n296_C2o1g_0), .I4(n450_sum1_8), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u225 (.O6(n513_ch2_9_p), .O5(n514_ch2_9_m),
    .I0(n294_C2o1g_0), .I1(n296_C2o1g_0), .I2(n450_sum1_8), .I3(n372_sum1_9), .I4(n452_sum1_9), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u226 (.O6(n515_ch2_10_p), .O5(n516_ch2_10_m),
    .I0(n372_sum1_9), .I1(n452_sum1_9), .I2(n304_C2o1g_0), .I3(n374_sum1_10), .I4(n454_sum1_10), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u227 (.O6(n517_ch2_11_p), .O5(n518_ch2_11_m),
    .I0(n304_C2o1g_0), .I1(n374_sum1_10), .I2(n454_sum1_10), .I3(n376_sum1_11), .I4(n456_sum1_11), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u228 (.O6(n519_ch2_12_p), .O5(n520_ch2_12_m),
    .I0(n376_sum1_11), .I1(n456_sum1_11), .I2(n310_C2o1g_0), .I3(n378_sum1_12), .I4(n458_sum1_12), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u229 (.O6(n521_ch2_13_p), .O5(n522_ch2_13_m),
    .I0(n310_C2o1g_0), .I1(n378_sum1_12), .I2(n458_sum1_12), .I3(n380_sum1_13), .I4(n460_sum1_13), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u230 (.O6(n523_ch2_14_p), .O5(n524_ch2_14_m),
    .I0(n380_sum1_13), .I1(n460_sum1_13), .I2(n313_C2o1g_1), .I3(n382_sum1_14), .I4(n462_sum1_14), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u231 (.O6(n525_ch2_15_p), .O5(n526_ch2_15_m),
    .I0(n313_C2o1g_1), .I1(n382_sum1_14), .I2(n462_sum1_14), .I3(n384_sum1_15), .I4(n464_sum1_15), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u232 (.O6(n527_ch2_16_p), .O5(n528_ch2_16_m),
    .I0(n384_sum1_15), .I1(n464_sum1_15), .I2(n316_C2o1g_0), .I3(n386_sum1_16), .I4(n466_sum1_16), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u233 (.O6(n529_ch2_17_p), .O5(n530_ch2_17_m),
    .I0(n316_C2o1g_0), .I1(n386_sum1_16), .I2(n466_sum1_16), .I3(n388_sum1_17), .I4(n468_sum1_17), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u234 (.O6(n531_ch2_18_p), .O5(n532_ch2_18_m),
    .I0(n388_sum1_17), .I1(n468_sum1_17), .I2(n320_C2o1g_0), .I3(n390_sum1_18), .I4(n470_sum1_18), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u235 (.O6(n533_ch2_19_p), .O5(n534_ch2_19_m),
    .I0(n320_C2o1g_0), .I1(n390_sum1_18), .I2(n470_sum1_18), .I3(n392_sum1_19), .I4(n472_sum1_19), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u236 (.O6(n535_ch2_20_p), .O5(n536_ch2_20_m),
    .I0(n392_sum1_19), .I1(n472_sum1_19), .I2(n326_C2o1g_0), .I3(n394_sum1_20), .I4(n474_sum1_20), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u237 (.O6(n537_ch2_21_p), .O5(n538_ch2_21_m),
    .I0(n326_C2o1g_0), .I1(n394_sum1_20), .I2(n474_sum1_20), .I3(n396_sum1_21), .I4(n476_sum1_21), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u238 (.O6(n539_ch2_22_p), .O5(n540_ch2_22_m),
    .I0(n396_sum1_21), .I1(n476_sum1_21), .I2(n330_C2o1g_0), .I3(n398_sum1_22), .I4(n478_sum1_22), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u239 (.O6(n541_ch2_23_p), .O5(n542_ch2_23_m),
    .I0(n330_C2o1g_0), .I1(n398_sum1_22), .I2(n478_sum1_22), .I3(n400_sum1_23), .I4(n480_sum1_23), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u240 (.O6(n543_ch2_24_p), .O5(n544_ch2_24_m),
    .I0(n400_sum1_23), .I1(n480_sum1_23), .I2(n333_C2o1g_1), .I3(n402_sum1_24), .I4(n482_sum1_24), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u241 (.O6(n545_ch2_25_p), .O5(n546_ch2_25_m),
    .I0(n333_C2o1g_1), .I1(n402_sum1_24), .I2(n482_sum1_24), .I3(n404_sum1_25), .I4(n484_sum1_25), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u242 (.O6(n547_ch2_26_p), .O5(n548_ch2_26_m),
    .I0(n404_sum1_25), .I1(n484_sum1_25), .I2(n132_R3x3_3), .I3(n265_sum0_26), .I4(n486_sum1_26), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u243 (.O6(n549_ch2_27_p), .O5(n550_ch2_27_m),
    .I0(n132_R3x3_3), .I1(n265_sum0_26), .I2(n486_sum1_26), .I3(n488_sum1_27), .I4(n492_C0o3g_0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u244 (.O6(n551_ch2_28_p), .O5(n552_ch2_28_m),
    .I0(n488_sum1_27), .I1(n492_C0o3g_0), .I2(n336_C2o1g_0), .I3(n493_C0o3g_1), .I4(n496_C1o3g_0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u245 (.O6(n553_ch2_29_p), .O5(n554_ch2_29_m),
    .I0(n336_C2o1g_0), .I1(n493_C0o3g_1), .I2(n496_C1o3g_0), .I3(n497_C1o3g_1), .I4(n501_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u246 (.O6(n555_ch2_30_p), .O5(n556_ch2_30_m),
    .I0(n497_C1o3g_1), .I1(n501_C2o1g_0), .I2(n3_R1x1_0), .I3(n498_C1o3g_2), .I4(n502_C2o1g_1), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sff_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u247 (.O6(n557_ch2_31_p), .O5(n558_ch2_31_m),
    .I0(n3_R1x1_0), .I1(n498_C1o3g_2), .I2(n502_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_7_15_0 (
    .CO({n176_co0_10,n174_co0_9,n172_co0_8,n170_co0_7}), .O({n175_sum0_10,n173_sum0_9,n171_sum0_8,n169_sum0_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n142_ch0_10_m,n140_ch0_9_m,n138_ch0_8_m,n136_ch0_7_m}), .S({n141_ch0_10_p,n139_ch0_9_p,n137_ch0_8_p,n135_ch0_7_p}));
  (* RLOC = "X0Y1", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_7_15_4 (
    .CO({n184_co0_14,n182_co0_13,n180_co0_12,n178_co0_11}), .O({n183_sum0_14,n181_sum0_13,n179_sum0_12,n177_sum0_11}),
    .CI(n176_co0_10), .CYINIT(1'b0), .DI({n150_ch0_14_m,n148_ch0_13_m,n146_ch0_12_m,n144_ch0_11_m}), .S({n149_ch0_14_p,n147_ch0_13_p,n145_ch0_12_p,n143_ch0_11_p}));
  (* RLOC = "X0Y2", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_7_15_8 (
    .CO({n192_co0_18,n190_co0_17,n188_co0_16,n186_co0_15}), .O({n191_sum0_18,n189_sum0_17,n187_sum0_16,n185_sum0_15}),
    .CI(n184_co0_14), .CYINIT(1'b0), .DI({n158_ch0_18_m,n156_ch0_17_m,n154_ch0_16_m,n152_ch0_15_m}), .S({n157_ch0_18_p,n155_ch0_17_p,n153_ch0_16_p,n151_ch0_15_p}));
  (* RLOC = "X0Y3", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_7_15_12 (
    .CO({n200_co0_22,n198_co0_21,n196_co0_20,n194_co0_19}), .O({n199_sum0_22,n197_sum0_21,n195_sum0_20,n193_sum0_19}),
    .CI(n192_co0_18), .CYINIT(1'b0), .DI({n166_ch0_22_m,n164_ch0_21_m,n162_ch0_20_m,n160_ch0_19_m}), .S({n165_ch0_22_p,n163_ch0_21_p,n161_ch0_20_p,n159_ch0_19_p}));
  wire cy_0_7_15_16_pad_o1, cy_0_7_15_16_pad_c1;
  wire cy_0_7_15_16_pad_o2, cy_0_7_15_16_pad_c2;
  wire cy_0_7_15_16_pad_o3, cy_0_7_15_16_pad_c3;
  (* RLOC = "X0Y4", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_7_15_16 (
    .CO({cy_0_7_15_16_pad_c3,cy_0_7_15_16_pad_c2,cy_0_7_15_16_pad_c1,n202_co0_23}), .O({cy_0_7_15_16_pad_o3,cy_0_7_15_16_pad_o2,cy_0_7_15_16_pad_o1,n201_sum0_23}),
    .CI(n200_co0_22), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n168_ch0_23_m}), .S({n3_R1x1_0,n2_R1x1_0,n1_R1x1_0,n167_ch0_23_p}));
  (* RLOC = "X1Y0", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_12_15_0 (
    .CO({n244_co0_15,n242_co0_14,n240_co0_13,n238_co0_12}), .O({n243_sum0_15,n241_sum0_14,n239_sum0_13,n237_sum0_12}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n210_ch0_15_m,n208_ch0_14_m,n206_ch0_13_m,n204_ch0_12_m}), .S({n209_ch0_15_p,n207_ch0_14_p,n205_ch0_13_p,n203_ch0_12_p}));
  (* RLOC = "X1Y1", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_12_15_4 (
    .CO({n252_co0_19,n250_co0_18,n248_co0_17,n246_co0_16}), .O({n251_sum0_19,n249_sum0_18,n247_sum0_17,n245_sum0_16}),
    .CI(n244_co0_15), .CYINIT(1'b0), .DI({n218_ch0_19_m,n216_ch0_18_m,n214_ch0_17_m,n212_ch0_16_m}), .S({n217_ch0_19_p,n215_ch0_18_p,n213_ch0_17_p,n211_ch0_16_p}));
  (* RLOC = "X1Y2", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_12_15_8 (
    .CO({n260_co0_23,n258_co0_22,n256_co0_21,n254_co0_20}), .O({n259_sum0_23,n257_sum0_22,n255_sum0_21,n253_sum0_20}),
    .CI(n252_co0_19), .CYINIT(1'b0), .DI({n226_ch0_23_m,n224_ch0_22_m,n222_ch0_21_m,n220_ch0_20_m}), .S({n225_ch0_23_p,n223_ch0_22_p,n221_ch0_21_p,n219_ch0_20_p}));
  (* RLOC = "X1Y3", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_12_15_12 (
    .CO({n268_co0_27,n266_co0_26,n264_co0_25,n262_co0_24}), .O({n267_sum0_27,n265_sum0_26,n263_sum0_25,n261_sum0_24}),
    .CI(n260_co0_23), .CYINIT(1'b0), .DI({n234_ch0_27_m,n232_ch0_26_m,n230_ch0_25_m,n228_ch0_24_m}), .S({n233_ch0_27_p,n231_ch0_26_p,n229_ch0_25_p,n227_ch0_24_p}));
  wire cy_0_12_15_16_pad_o1, cy_0_12_15_16_pad_c1;
  wire cy_0_12_15_16_pad_o2, cy_0_12_15_16_pad_c2;
  wire cy_0_12_15_16_pad_o3, cy_0_12_15_16_pad_c3;
  (* RLOC = "X1Y4", U_SET = "sff_mult_16x16" *) CARRY4 cy_0_12_15_16 (
    .CO({cy_0_12_15_16_pad_c3,cy_0_12_15_16_pad_c2,cy_0_12_15_16_pad_c1,n270_co0_28}), .O({cy_0_12_15_16_pad_o3,cy_0_12_15_16_pad_o2,cy_0_12_15_16_pad_o1,n269_sum0_28}),
    .CI(n268_co0_27), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n236_ch0_28_m}), .S({n8_R2x1_0,n6_R2x1_0,n4_R1x2_0,n235_ch0_28_p}));
  (* RLOC = "X2Y0", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_9_15_0 (
    .CO({n379_co1_12,n377_co1_11,n375_co1_10,n373_co1_9}), .O({n378_sum1_12,n376_sum1_11,n374_sum1_10,n372_sum1_9}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n345_ch1_12_m,n343_ch1_11_m,n341_ch1_10_m,n339_ch1_9_m}), .S({n344_ch1_12_p,n342_ch1_11_p,n340_ch1_10_p,n338_ch1_9_p}));
  (* RLOC = "X2Y1", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_9_15_4 (
    .CO({n387_co1_16,n385_co1_15,n383_co1_14,n381_co1_13}), .O({n386_sum1_16,n384_sum1_15,n382_sum1_14,n380_sum1_13}),
    .CI(n379_co1_12), .CYINIT(1'b0), .DI({n353_ch1_16_m,n351_ch1_15_m,n349_ch1_14_m,n347_ch1_13_m}), .S({n352_ch1_16_p,n350_ch1_15_p,n348_ch1_14_p,n346_ch1_13_p}));
  (* RLOC = "X2Y2", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_9_15_8 (
    .CO({n395_co1_20,n393_co1_19,n391_co1_18,n389_co1_17}), .O({n394_sum1_20,n392_sum1_19,n390_sum1_18,n388_sum1_17}),
    .CI(n387_co1_16), .CYINIT(1'b0), .DI({n361_ch1_20_m,n359_ch1_19_m,n357_ch1_18_m,n355_ch1_17_m}), .S({n360_ch1_20_p,n358_ch1_19_p,n356_ch1_18_p,n354_ch1_17_p}));
  (* RLOC = "X2Y3", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_9_15_12 (
    .CO({n403_co1_24,n401_co1_23,n399_co1_22,n397_co1_21}), .O({n402_sum1_24,n400_sum1_23,n398_sum1_22,n396_sum1_21}),
    .CI(n395_co1_20), .CYINIT(1'b0), .DI({n369_ch1_24_m,n367_ch1_23_m,n365_ch1_22_m,n363_ch1_21_m}), .S({n368_ch1_24_p,n366_ch1_23_p,n364_ch1_22_p,n362_ch1_21_p}));
  wire cy_1_9_15_16_pad_o1, cy_1_9_15_16_pad_c1;
  wire cy_1_9_15_16_pad_o2, cy_1_9_15_16_pad_c2;
  wire cy_1_9_15_16_pad_o3, cy_1_9_15_16_pad_c3;
  (* RLOC = "X2Y4", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_9_15_16 (
    .CO({cy_1_9_15_16_pad_c3,cy_1_9_15_16_pad_c2,cy_1_9_15_16_pad_c1,n405_co1_25}), .O({cy_1_9_15_16_pad_o3,cy_1_9_15_16_pad_o2,cy_1_9_15_16_pad_o1,n404_sum1_25}),
    .CI(n403_co1_24), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n371_ch1_25_m}), .S({n14_R2x2_2,n12_R2x2_0,n10_R2x1_0,n370_ch1_25_p}));
  (* RLOC = "X3Y0", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_0 (
    .CO({n455_co1_10,n453_co1_9,n451_co1_8,n449_co1_7}), .O({n454_sum1_10,n452_sum1_9,n450_sum1_8,n448_sum1_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n413_ch1_10_m,n411_ch1_9_m,n409_ch1_8_m,n407_ch1_7_m}), .S({n412_ch1_10_p,n410_ch1_9_p,n408_ch1_8_p,n406_ch1_7_p}));
  (* RLOC = "X3Y1", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_4 (
    .CO({n463_co1_14,n461_co1_13,n459_co1_12,n457_co1_11}), .O({n462_sum1_14,n460_sum1_13,n458_sum1_12,n456_sum1_11}),
    .CI(n455_co1_10), .CYINIT(1'b0), .DI({n421_ch1_14_m,n419_ch1_13_m,n417_ch1_12_m,n415_ch1_11_m}), .S({n420_ch1_14_p,n418_ch1_13_p,n416_ch1_12_p,n414_ch1_11_p}));
  (* RLOC = "X3Y2", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_8 (
    .CO({n471_co1_18,n469_co1_17,n467_co1_16,n465_co1_15}), .O({n470_sum1_18,n468_sum1_17,n466_sum1_16,n464_sum1_15}),
    .CI(n463_co1_14), .CYINIT(1'b0), .DI({n429_ch1_18_m,n427_ch1_17_m,n425_ch1_16_m,n423_ch1_15_m}), .S({n428_ch1_18_p,n426_ch1_17_p,n424_ch1_16_p,n422_ch1_15_p}));
  (* RLOC = "X3Y3", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_12 (
    .CO({n479_co1_22,n477_co1_21,n475_co1_20,n473_co1_19}), .O({n478_sum1_22,n476_sum1_21,n474_sum1_20,n472_sum1_19}),
    .CI(n471_co1_18), .CYINIT(1'b0), .DI({n437_ch1_22_m,n435_ch1_21_m,n433_ch1_20_m,n431_ch1_19_m}), .S({n436_ch1_22_p,n434_ch1_21_p,n432_ch1_20_p,n430_ch1_19_p}));
  (* RLOC = "X3Y4", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_16 (
    .CO({n487_co1_26,n485_co1_25,n483_co1_24,n481_co1_23}), .O({n486_sum1_26,n484_sum1_25,n482_sum1_24,n480_sum1_23}),
    .CI(n479_co1_22), .CYINIT(1'b0), .DI({n445_ch1_26_m,n443_ch1_25_m,n441_ch1_24_m,n439_ch1_23_m}), .S({n444_ch1_26_p,n442_ch1_25_p,n440_ch1_24_p,n438_ch1_23_p}));
  wire cy_1_7_19_20_pad_o1, cy_1_7_19_20_pad_c1;
  wire cy_1_7_19_20_pad_o2, cy_1_7_19_20_pad_c2;
  wire cy_1_7_19_20_pad_o3, cy_1_7_19_20_pad_c3;
  (* RLOC = "X3Y5", U_SET = "sff_mult_16x16" *) CARRY4 cy_1_7_19_20 (
    .CO({cy_1_7_19_20_pad_c3,cy_1_7_19_20_pad_c2,cy_1_7_19_20_pad_c1,n489_co1_27}), .O({cy_1_7_19_20_pad_o3,cy_1_7_19_20_pad_o2,cy_1_7_19_20_pad_o1,n488_sum1_27}),
    .CI(n487_co1_26), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n447_ch1_27_m}), .S({n20_R3x2_4,n18_R3x2_2,n16_R3x2_0,n446_ch1_27_p}));
  (* RLOC = "X4Y0", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_0 (
    .CO({n566_co2_7,n564_co2_6,n562_co2_5,n560_co2_4}), .O({n565_sum2_7,n563_sum2_6,n561_sum2_5,n559_sum2_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n510_ch2_7_m,n508_ch2_6_m,n506_ch2_5_m,n504_ch2_4_m}), .S({n509_ch2_7_p,n507_ch2_6_p,n505_ch2_5_p,n503_ch2_4_p}));
  (* RLOC = "X4Y1", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_4 (
    .CO({n574_co2_11,n572_co2_10,n570_co2_9,n568_co2_8}), .O({n573_sum2_11,n571_sum2_10,n569_sum2_9,n567_sum2_8}),
    .CI(n566_co2_7), .CYINIT(1'b0), .DI({n518_ch2_11_m,n516_ch2_10_m,n514_ch2_9_m,n512_ch2_8_m}), .S({n517_ch2_11_p,n515_ch2_10_p,n513_ch2_9_p,n511_ch2_8_p}));
  (* RLOC = "X4Y2", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_8 (
    .CO({n582_co2_15,n580_co2_14,n578_co2_13,n576_co2_12}), .O({n581_sum2_15,n579_sum2_14,n577_sum2_13,n575_sum2_12}),
    .CI(n574_co2_11), .CYINIT(1'b0), .DI({n526_ch2_15_m,n524_ch2_14_m,n522_ch2_13_m,n520_ch2_12_m}), .S({n525_ch2_15_p,n523_ch2_14_p,n521_ch2_13_p,n519_ch2_12_p}));
  (* RLOC = "X4Y3", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_12 (
    .CO({n590_co2_19,n588_co2_18,n586_co2_17,n584_co2_16}), .O({n589_sum2_19,n587_sum2_18,n585_sum2_17,n583_sum2_16}),
    .CI(n582_co2_15), .CYINIT(1'b0), .DI({n534_ch2_19_m,n532_ch2_18_m,n530_ch2_17_m,n528_ch2_16_m}), .S({n533_ch2_19_p,n531_ch2_18_p,n529_ch2_17_p,n527_ch2_16_p}));
  (* RLOC = "X4Y4", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_16 (
    .CO({n598_co2_23,n596_co2_22,n594_co2_21,n592_co2_20}), .O({n597_sum2_23,n595_sum2_22,n593_sum2_21,n591_sum2_20}),
    .CI(n590_co2_19), .CYINIT(1'b0), .DI({n542_ch2_23_m,n540_ch2_22_m,n538_ch2_21_m,n536_ch2_20_m}), .S({n541_ch2_23_p,n539_ch2_22_p,n537_ch2_21_p,n535_ch2_20_p}));
  (* RLOC = "X4Y5", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_20 (
    .CO({n606_co2_27,n604_co2_26,n602_co2_25,n600_co2_24}), .O({n605_sum2_27,n603_sum2_26,n601_sum2_25,n599_sum2_24}),
    .CI(n598_co2_23), .CYINIT(1'b0), .DI({n550_ch2_27_m,n548_ch2_26_m,n546_ch2_25_m,n544_ch2_24_m}), .S({n549_ch2_27_p,n547_ch2_26_p,n545_ch2_25_p,n543_ch2_24_p}));
  (* RLOC = "X4Y6", U_SET = "sff_mult_16x16" *) CARRY4 cy_2_4_27_24 (
    .CO({n614_co2_31,n612_co2_30,n610_co2_29,n608_co2_28}), .O({n613_sum2_31,n611_sum2_30,n609_sum2_29,n607_sum2_28}),
    .CI(n606_co2_27), .CYINIT(1'b0), .DI({n558_ch2_31_m,n556_ch2_30_m,n554_ch2_29_m,n552_ch2_28_m}), .S({n557_ch2_31_p,n555_ch2_30_p,n553_ch2_29_p,n551_ch2_28_p}));
  assign r[0] = n21_R3x3_0;
  assign r[1] = n22_R3x3_1;
  assign r[2] = n23_R3x3_2;
  assign r[3] = n288_C2o1g_0;
  assign r[4] = n559_sum2_4;
  assign r[5] = n561_sum2_5;
  assign r[6] = n563_sum2_6;
  assign r[7] = n565_sum2_7;
  assign r[8] = n567_sum2_8;
  assign r[9] = n569_sum2_9;
  assign r[10] = n571_sum2_10;
  assign r[11] = n573_sum2_11;
  assign r[12] = n575_sum2_12;
  assign r[13] = n577_sum2_13;
  assign r[14] = n579_sum2_14;
  assign r[15] = n581_sum2_15;
  assign r[16] = n583_sum2_16;
  assign r[17] = n585_sum2_17;
  assign r[18] = n587_sum2_18;
  assign r[19] = n589_sum2_19;
  assign r[20] = n591_sum2_20;
  assign r[21] = n593_sum2_21;
  assign r[22] = n595_sum2_22;
  assign r[23] = n597_sum2_23;
  assign r[24] = n599_sum2_24;
  assign r[25] = n601_sum2_25;
  assign r[26] = n603_sum2_26;
  assign r[27] = n605_sum2_27;
  assign r[28] = n607_sum2_28;
  assign r[29] = n609_sum2_29;
  assign r[30] = n611_sum2_30;
  assign r[31] = n613_sum2_31;
endmodule
