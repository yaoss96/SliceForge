// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 251 LUT sites, 17 CARRY8
module sffu_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R1x2_0;
  wire n4_R1x2_1;
  wire n5_R1x2_0;
  wire n6_R1x2_1;
  wire n7_R1x2_0;
  wire n8_R1x2_1;
  wire n9_R1x2_0;
  wire n10_R1x2_1;
  wire n11_R2x3_0;
  wire n12_R2x3_1;
  wire n13_R2x3_2;
  wire n14_R2x3_3;
  wire n15_R2x3_4;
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
  wire n135_ch0_9_p;
  wire n136_ch0_9_m;
  wire n137_ch0_10_p;
  wire n138_ch0_10_m;
  wire n139_ch0_11_p;
  wire n140_ch0_11_m;
  wire n141_ch0_12_p;
  wire n142_ch0_12_m;
  wire n143_ch0_13_p;
  wire n144_ch0_13_m;
  wire n145_ch0_14_p;
  wire n146_ch0_14_m;
  wire n147_ch0_15_p;
  wire n148_ch0_15_m;
  wire n149_ch0_16_p;
  wire n150_ch0_16_m;
  wire n151_ch0_17_p;
  wire n152_ch0_17_m;
  wire n153_ch0_18_p;
  wire n154_ch0_18_m;
  wire n155_ch0_19_p;
  wire n156_ch0_19_m;
  wire n157_ch0_20_p;
  wire n158_ch0_20_m;
  wire n159_ch0_21_p;
  wire n160_ch0_21_m;
  wire n187_ch0_11_p;
  wire n188_ch0_11_m;
  wire n189_ch0_12_p;
  wire n190_ch0_12_m;
  wire n191_ch0_13_p;
  wire n192_ch0_13_m;
  wire n193_ch0_14_p;
  wire n194_ch0_14_m;
  wire n195_ch0_15_p;
  wire n196_ch0_15_m;
  wire n197_ch0_16_p;
  wire n198_ch0_16_m;
  wire n199_ch0_17_p;
  wire n200_ch0_17_m;
  wire n201_ch0_18_p;
  wire n202_ch0_18_m;
  wire n203_ch0_19_p;
  wire n204_ch0_19_m;
  wire n205_ch0_20_p;
  wire n206_ch0_20_m;
  wire n207_ch0_21_p;
  wire n208_ch0_21_m;
  wire n209_ch0_22_p;
  wire n210_ch0_22_m;
  wire n211_ch0_23_p;
  wire n212_ch0_23_m;
  wire n239_ch0_12_p;
  wire n240_ch0_12_m;
  wire n241_ch0_13_p;
  wire n242_ch0_13_m;
  wire n243_ch0_14_p;
  wire n244_ch0_14_m;
  wire n245_ch0_15_p;
  wire n246_ch0_15_m;
  wire n247_ch0_16_p;
  wire n248_ch0_16_m;
  wire n249_ch0_17_p;
  wire n250_ch0_17_m;
  wire n251_ch0_18_p;
  wire n252_ch0_18_m;
  wire n253_ch0_19_p;
  wire n254_ch0_19_m;
  wire n255_ch0_20_p;
  wire n256_ch0_20_m;
  wire n257_ch0_21_p;
  wire n258_ch0_21_m;
  wire n259_ch0_22_p;
  wire n260_ch0_22_m;
  wire n261_ch0_23_p;
  wire n262_ch0_23_m;
  wire n263_ch0_24_p;
  wire n264_ch0_24_m;
  wire n291_C1o1g_0;
  wire n292_C1o1g_1;
  wire n293_C1o2g_0;
  wire n294_C1o2g_1;
  wire n295_C1o2g_0;
  wire n296_C1o2g_1;
  wire n297_C1o2g_0;
  wire n298_C1o2g_1;
  wire n299_C2o1g_0;
  wire n300_C2o1g_1;
  wire n301_C2o1g_0;
  wire n302_C2o1g_1;
  wire n303_C2o1g_0;
  wire n304_C2o1g_1;
  wire n305_C2o1g_0;
  wire n306_C2o1g_1;
  wire n307_C2o1g_0;
  wire n308_C2o1g_1;
  wire n309_C2o1g_0;
  wire n310_C2o1g_1;
  wire n311_C2o1g_0;
  wire n312_C2o1g_1;
  wire n313_C2o1g_0;
  wire n314_C2o1g_1;
  wire n315_C2o1g_0;
  wire n316_C2o1g_1;
  wire n317_C2o1g_0;
  wire n318_C2o1g_1;
  wire n319_C2o1g_0;
  wire n320_C2o1g_1;
  wire n321_C2o1g_0;
  wire n322_C2o1g_1;
  wire n323_C2o1g_0;
  wire n324_C2o1g_1;
  wire n325_C2o1g_0;
  wire n326_C2o1g_1;
  wire n327_C2o1g_0;
  wire n328_C2o1g_1;
  wire n329_C2o1g_0;
  wire n330_C2o1g_1;
  wire n331_C2o1g_0;
  wire n332_C2o1g_1;
  wire n333_C2o1g_0;
  wire n334_C2o1g_1;
  wire n335_C2o1g_0;
  wire n336_C2o1g_1;
  wire n337_C2o1g_0;
  wire n338_C2o1g_1;
  wire n339_C2o1g_0;
  wire n340_C2o1g_1;
  wire n341_C2o1g_0;
  wire n342_C2o1g_1;
  wire n343_C2o1g_0;
  wire n344_C2o1g_1;
  wire n345_C2o1g_0;
  wire n346_C2o1g_1;
  wire n347_C2o1g_0;
  wire n348_C2o1g_1;
  wire n349_ch1_9_p;
  wire n350_ch1_9_m;
  wire n351_ch1_10_p;
  wire n352_ch1_10_m;
  wire n353_ch1_11_p;
  wire n354_ch1_11_m;
  wire n355_ch1_12_p;
  wire n356_ch1_12_m;
  wire n357_ch1_13_p;
  wire n358_ch1_13_m;
  wire n359_ch1_14_p;
  wire n360_ch1_14_m;
  wire n361_ch1_15_p;
  wire n362_ch1_15_m;
  wire n363_ch1_16_p;
  wire n364_ch1_16_m;
  wire n365_ch1_17_p;
  wire n366_ch1_17_m;
  wire n367_ch1_18_p;
  wire n368_ch1_18_m;
  wire n369_ch1_19_p;
  wire n370_ch1_19_m;
  wire n371_ch1_20_p;
  wire n372_ch1_20_m;
  wire n373_ch1_21_p;
  wire n374_ch1_21_m;
  wire n375_ch1_22_p;
  wire n376_ch1_22_m;
  wire n377_ch1_23_p;
  wire n378_ch1_23_m;
  wire n379_ch1_24_p;
  wire n380_ch1_24_m;
  wire n381_ch1_25_p;
  wire n382_ch1_25_m;
  wire n383_ch1_26_p;
  wire n384_ch1_26_m;
  wire n385_ch1_27_p;
  wire n386_ch1_27_m;
  wire n387_ch1_28_p;
  wire n388_ch1_28_m;
  wire n389_ch1_29_p;
  wire n390_ch1_29_m;
  wire n433_ch1_3_p;
  wire n434_ch1_3_m;
  wire n435_ch1_4_p;
  wire n436_ch1_4_m;
  wire n437_ch1_5_p;
  wire n438_ch1_5_m;
  wire n439_ch1_6_p;
  wire n440_ch1_6_m;
  wire n441_ch1_7_p;
  wire n442_ch1_7_m;
  wire n443_ch1_8_p;
  wire n444_ch1_8_m;
  wire n445_ch1_9_p;
  wire n446_ch1_9_m;
  wire n447_ch1_10_p;
  wire n448_ch1_10_m;
  wire n449_ch1_11_p;
  wire n450_ch1_11_m;
  wire n451_ch1_12_p;
  wire n452_ch1_12_m;
  wire n453_ch1_13_p;
  wire n454_ch1_13_m;
  wire n455_ch1_14_p;
  wire n456_ch1_14_m;
  wire n457_ch1_15_p;
  wire n458_ch1_15_m;
  wire n459_ch1_16_p;
  wire n460_ch1_16_m;
  wire n461_ch1_17_p;
  wire n462_ch1_17_m;
  wire n463_ch1_18_p;
  wire n464_ch1_18_m;
  wire n465_ch1_19_p;
  wire n466_ch1_19_m;
  wire n467_ch1_20_p;
  wire n468_ch1_20_m;
  wire n469_ch1_21_p;
  wire n470_ch1_21_m;
  wire n471_ch1_22_p;
  wire n472_ch1_22_m;
  wire n473_ch1_23_p;
  wire n474_ch1_23_m;
  wire n475_ch1_24_p;
  wire n476_ch1_24_m;
  wire n477_ch1_25_p;
  wire n478_ch1_25_m;
  wire n479_ch1_26_p;
  wire n480_ch1_26_m;
  wire n481_ch1_27_p;
  wire n482_ch1_27_m;
  wire n533_C0o3g_0;
  wire n534_C0o3g_1;
  wire n535_C2o1g_0;
  wire n536_C2o1g_1;
  wire n537_C2o1g_0;
  wire n538_C2o1g_1;
  wire n539_ch2_4_p;
  wire n540_ch2_4_m;
  wire n541_ch2_5_p;
  wire n542_ch2_5_m;
  wire n543_ch2_6_p;
  wire n544_ch2_6_m;
  wire n545_ch2_7_p;
  wire n546_ch2_7_m;
  wire n547_ch2_8_p;
  wire n548_ch2_8_m;
  wire n549_ch2_9_p;
  wire n550_ch2_9_m;
  wire n551_ch2_10_p;
  wire n552_ch2_10_m;
  wire n553_ch2_11_p;
  wire n554_ch2_11_m;
  wire n555_ch2_12_p;
  wire n556_ch2_12_m;
  wire n557_ch2_13_p;
  wire n558_ch2_13_m;
  wire n559_ch2_14_p;
  wire n560_ch2_14_m;
  wire n561_ch2_15_p;
  wire n562_ch2_15_m;
  wire n563_ch2_16_p;
  wire n564_ch2_16_m;
  wire n565_ch2_17_p;
  wire n566_ch2_17_m;
  wire n567_ch2_18_p;
  wire n568_ch2_18_m;
  wire n569_ch2_19_p;
  wire n570_ch2_19_m;
  wire n571_ch2_20_p;
  wire n572_ch2_20_m;
  wire n573_ch2_21_p;
  wire n574_ch2_21_m;
  wire n575_ch2_22_p;
  wire n576_ch2_22_m;
  wire n577_ch2_23_p;
  wire n578_ch2_23_m;
  wire n579_ch2_24_p;
  wire n580_ch2_24_m;
  wire n581_ch2_25_p;
  wire n582_ch2_25_m;
  wire n583_ch2_26_p;
  wire n584_ch2_26_m;
  wire n585_ch2_27_p;
  wire n586_ch2_27_m;
  wire n587_ch2_28_p;
  wire n588_ch2_28_m;
  wire n589_ch2_29_p;
  wire n590_ch2_29_m;
  wire n591_ch2_30_p;
  wire n592_ch2_30_m;
  wire n593_ch2_31_p;
  wire n594_ch2_31_m;
  wire n161_sum0_9;
  wire n162_co0_9;
  wire n163_sum0_10;
  wire n164_co0_10;
  wire n165_sum0_11;
  wire n166_co0_11;
  wire n167_sum0_12;
  wire n168_co0_12;
  wire n169_sum0_13;
  wire n170_co0_13;
  wire n171_sum0_14;
  wire n172_co0_14;
  wire n173_sum0_15;
  wire n174_co0_15;
  wire n175_sum0_16;
  wire n176_co0_16;
  wire n177_sum0_17;
  wire n178_co0_17;
  wire n179_sum0_18;
  wire n180_co0_18;
  wire n181_sum0_19;
  wire n182_co0_19;
  wire n183_sum0_20;
  wire n184_co0_20;
  wire n185_sum0_21;
  wire n186_co0_21;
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
  wire n265_sum0_12;
  wire n266_co0_12;
  wire n267_sum0_13;
  wire n268_co0_13;
  wire n269_sum0_14;
  wire n270_co0_14;
  wire n271_sum0_15;
  wire n272_co0_15;
  wire n273_sum0_16;
  wire n274_co0_16;
  wire n275_sum0_17;
  wire n276_co0_17;
  wire n277_sum0_18;
  wire n278_co0_18;
  wire n279_sum0_19;
  wire n280_co0_19;
  wire n281_sum0_20;
  wire n282_co0_20;
  wire n283_sum0_21;
  wire n284_co0_21;
  wire n285_sum0_22;
  wire n286_co0_22;
  wire n287_sum0_23;
  wire n288_co0_23;
  wire n289_sum0_24;
  wire n290_co0_24;
  wire n391_sum1_9;
  wire n392_co1_9;
  wire n393_sum1_10;
  wire n394_co1_10;
  wire n395_sum1_11;
  wire n396_co1_11;
  wire n397_sum1_12;
  wire n398_co1_12;
  wire n399_sum1_13;
  wire n400_co1_13;
  wire n401_sum1_14;
  wire n402_co1_14;
  wire n403_sum1_15;
  wire n404_co1_15;
  wire n405_sum1_16;
  wire n406_co1_16;
  wire n407_sum1_17;
  wire n408_co1_17;
  wire n409_sum1_18;
  wire n410_co1_18;
  wire n411_sum1_19;
  wire n412_co1_19;
  wire n413_sum1_20;
  wire n414_co1_20;
  wire n415_sum1_21;
  wire n416_co1_21;
  wire n417_sum1_22;
  wire n418_co1_22;
  wire n419_sum1_23;
  wire n420_co1_23;
  wire n421_sum1_24;
  wire n422_co1_24;
  wire n423_sum1_25;
  wire n424_co1_25;
  wire n425_sum1_26;
  wire n426_co1_26;
  wire n427_sum1_27;
  wire n428_co1_27;
  wire n429_sum1_28;
  wire n430_co1_28;
  wire n431_sum1_29;
  wire n432_co1_29;
  wire n483_sum1_3;
  wire n484_co1_3;
  wire n485_sum1_4;
  wire n486_co1_4;
  wire n487_sum1_5;
  wire n488_co1_5;
  wire n489_sum1_6;
  wire n490_co1_6;
  wire n491_sum1_7;
  wire n492_co1_7;
  wire n493_sum1_8;
  wire n494_co1_8;
  wire n495_sum1_9;
  wire n496_co1_9;
  wire n497_sum1_10;
  wire n498_co1_10;
  wire n499_sum1_11;
  wire n500_co1_11;
  wire n501_sum1_12;
  wire n502_co1_12;
  wire n503_sum1_13;
  wire n504_co1_13;
  wire n505_sum1_14;
  wire n506_co1_14;
  wire n507_sum1_15;
  wire n508_co1_15;
  wire n509_sum1_16;
  wire n510_co1_16;
  wire n511_sum1_17;
  wire n512_co1_17;
  wire n513_sum1_18;
  wire n514_co1_18;
  wire n515_sum1_19;
  wire n516_co1_19;
  wire n517_sum1_20;
  wire n518_co1_20;
  wire n519_sum1_21;
  wire n520_co1_21;
  wire n521_sum1_22;
  wire n522_co1_22;
  wire n523_sum1_23;
  wire n524_co1_23;
  wire n525_sum1_24;
  wire n526_co1_24;
  wire n527_sum1_25;
  wire n528_co1_25;
  wire n529_sum1_26;
  wire n530_co1_26;
  wire n531_sum1_27;
  wire n532_co1_27;
  wire n595_sum2_4;
  wire n596_co2_4;
  wire n597_sum2_5;
  wire n598_co2_5;
  wire n599_sum2_6;
  wire n600_co2_6;
  wire n601_sum2_7;
  wire n602_co2_7;
  wire n603_sum2_8;
  wire n604_co2_8;
  wire n605_sum2_9;
  wire n606_co2_9;
  wire n607_sum2_10;
  wire n608_co2_10;
  wire n609_sum2_11;
  wire n610_co2_11;
  wire n611_sum2_12;
  wire n612_co2_12;
  wire n613_sum2_13;
  wire n614_co2_13;
  wire n615_sum2_14;
  wire n616_co2_14;
  wire n617_sum2_15;
  wire n618_co2_15;
  wire n619_sum2_16;
  wire n620_co2_16;
  wire n621_sum2_17;
  wire n622_co2_17;
  wire n623_sum2_18;
  wire n624_co2_18;
  wire n625_sum2_19;
  wire n626_co2_19;
  wire n627_sum2_20;
  wire n628_co2_20;
  wire n629_sum2_21;
  wire n630_co2_21;
  wire n631_sum2_22;
  wire n632_co2_22;
  wire n633_sum2_23;
  wire n634_co2_23;
  wire n635_sum2_24;
  wire n636_co2_24;
  wire n637_sum2_25;
  wire n638_co2_25;
  wire n639_sum2_26;
  wire n640_co2_26;
  wire n641_sum2_27;
  wire n642_co2_27;
  wire n643_sum2_28;
  wire n644_co2_28;
  wire n645_sum2_29;
  wire n646_co2_29;
  wire n647_sum2_30;
  wire n648_co2_30;
  wire n649_sum2_31;
  wire n650_co2_31;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[0]), .I1(b[3]), .I2(b[4]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n3_R1x2_0), .O5(n4_R1x2_1),
    .I0(a[3]), .I1(b[0]), .I2(b[1]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u2 (.O6(n5_R1x2_0), .O5(n6_R1x2_1),
    .I0(a[3]), .I1(b[2]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u3 (.O6(n7_R1x2_0), .O5(n8_R1x2_1),
    .I0(a[3]), .I1(b[9]), .I2(b[10]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u4 (.O6(n9_R1x2_0), .O5(n10_R1x2_1),
    .I0(a[15]), .I1(b[14]), .I2(b[15]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u5 (.O6(n11_R2x3_0), .O5(n12_R2x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u6 (.O6(n13_R2x3_2), .O5(n14_R2x3_3),
    .I0(a[7]), .I1(a[8]), .I2(b[10]), .I3(b[11]), .I4(b[12]), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u7 (.O(n15_R2x3_4),
    .I0(a[7]), .I1(a[8]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u8 (.O6(n16_R3x2_0), .O5(n17_R3x2_1),
    .I0(a[10]), .I1(a[11]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u9 (.O6(n18_R3x2_2), .O5(n19_R3x2_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[11]), .I4(b[12]), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u10 (.O(n20_R3x2_4),
    .I0(a[11]), .I1(a[12]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u11 (.O6(n21_R3x3_0), .O5(n22_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u12 (.O(n23_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u13 (.O(n24_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u14 (.O(n25_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u15 (.O(n26_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u16 (.O6(n27_R3x3_0), .O5(n28_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u17 (.O(n29_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u18 (.O(n30_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u19 (.O(n31_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u20 (.O(n32_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u21 (.O6(n33_R3x3_0), .O5(n34_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u22 (.O(n35_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u23 (.O(n36_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u24 (.O(n37_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u25 (.O(n38_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u26 (.O6(n39_R3x3_0), .O5(n40_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u27 (.O(n41_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u28 (.O(n42_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u29 (.O(n43_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u30 (.O(n44_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u31 (.O6(n45_R3x3_0), .O5(n46_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u32 (.O(n47_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u33 (.O(n48_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u34 (.O(n49_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u35 (.O(n50_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u36 (.O6(n51_R3x3_0), .O5(n52_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u37 (.O(n53_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X0Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u38 (.O(n54_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u39 (.O(n55_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u40 (.O(n56_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u41 (.O6(n57_R3x3_0), .O5(n58_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u42 (.O(n59_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u43 (.O(n60_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u44 (.O(n61_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u45 (.O(n62_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X1Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u46 (.O6(n63_R3x3_0), .O5(n64_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u47 (.O(n65_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u48 (.O(n66_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u49 (.O(n67_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u50 (.O(n68_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u51 (.O6(n69_R3x3_0), .O5(n70_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u52 (.O(n71_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u53 (.O(n72_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y4", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u54 (.O(n73_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u55 (.O(n74_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u56 (.O6(n75_R3x3_0), .O5(n76_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u57 (.O(n77_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u58 (.O(n78_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u59 (.O(n79_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u60 (.O(n80_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u61 (.O6(n81_R3x3_0), .O5(n82_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u62 (.O(n83_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u63 (.O(n84_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u64 (.O(n85_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u65 (.O(n86_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u66 (.O6(n87_R3x3_0), .O5(n88_R3x3_1),
    .I0(a[7]), .I1(a[8]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u67 (.O(n89_R3x3_2),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u68 (.O(n90_R3x3_3),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u69 (.O(n91_R3x3_4),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y6", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u70 (.O(n92_R3x3_5),
    .I0(a[7]), .I1(a[8]), .I2(a[9]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u71 (.O6(n93_R3x3_0), .O5(n94_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u72 (.O(n95_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u73 (.O(n96_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u74 (.O(n97_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u75 (.O(n98_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u76 (.O6(n99_R3x3_0), .O5(n100_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u77 (.O(n101_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X2Y7", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u78 (.O(n102_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u79 (.O(n103_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u80 (.O(n104_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u81 (.O6(n105_R3x3_0), .O5(n106_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u82 (.O(n107_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u83 (.O(n108_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u84 (.O(n109_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u85 (.O(n110_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X3Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u86 (.O6(n111_R3x3_0), .O5(n112_R3x3_1),
    .I0(a[11]), .I1(a[12]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u87 (.O(n113_R3x3_2),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u88 (.O(n114_R3x3_3),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u89 (.O(n115_R3x3_4),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u90 (.O(n116_R3x3_5),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u91 (.O6(n117_R3x3_0), .O5(n118_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u92 (.O(n119_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u93 (.O(n120_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X3Y1", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u94 (.O(n121_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u95 (.O(n122_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u96 (.O6(n123_R3x3_0), .O5(n124_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u97 (.O(n125_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u98 (.O(n126_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u99 (.O(n127_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u100 (.O(n128_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u101 (.O6(n129_R3x3_0), .O5(n130_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u102 (.O(n131_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u103 (.O(n132_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u104 (.O(n133_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u105 (.O(n134_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hAAAAAAAA00000000)) u106 (.O6(n135_ch0_9_p), .O5(n136_ch0_9_m),
    .I0(n27_R3x3_0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h3C3C3C3C00000000)) u107 (.O6(n137_ch0_10_p), .O5(n138_ch0_10_m),
    .I0(n27_R3x3_0), .I1(n28_R3x3_1), .I2(n42_R3x3_3), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u108 (.O6(n139_ch0_11_p), .O5(n140_ch0_11_m),
    .I0(n28_R3x3_1), .I1(n42_R3x3_3), .I2(a[3]), .I3(b[8]), .I4(n29_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u109 (.O6(n141_ch0_12_p), .O5(n142_ch0_12_m),
    .I0(a[3]), .I1(b[8]), .I2(n29_R3x3_2), .I3(n7_R1x2_0), .I4(n30_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u110 (.O6(n143_ch0_13_p), .O5(n144_ch0_13_m),
    .I0(n7_R1x2_0), .I1(n30_R3x3_3), .I2(a[10]), .I3(b[3]), .I4(n8_R1x2_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u111 (.O6(n145_ch0_14_p), .O5(n146_ch0_14_m),
    .I0(a[10]), .I1(b[3]), .I2(n8_R1x2_1), .I3(n32_R3x3_5), .I4(n35_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u112 (.O6(n147_ch0_15_p), .O5(n148_ch0_15_m),
    .I0(n32_R3x3_5), .I1(n35_R3x3_2), .I2(a[0]), .I3(b[15]), .I4(n36_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u113 (.O6(n149_ch0_16_p), .O5(n150_ch0_16_m),
    .I0(a[0]), .I1(b[15]), .I2(n36_R3x3_3), .I3(n37_R3x3_4), .I4(n45_R3x3_0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u114 (.O6(n151_ch0_17_p), .O5(n152_ch0_17_m),
    .I0(n37_R3x3_4), .I1(n45_R3x3_0), .I2(a[2]), .I3(b[15]), .I4(n11_R2x3_0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h807F7F8080808080)) u115 (.O6(n153_ch0_18_p), .O5(n154_ch0_18_m),
    .I0(a[2]), .I1(b[15]), .I2(n11_R2x3_0), .I3(n12_R2x3_1), .I4(n47_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8777788888888888)) u116 (.O6(n155_ch0_19_p), .O5(n156_ch0_19_m),
    .I0(n12_R2x3_1), .I1(n47_R3x3_2), .I2(a[6]), .I3(b[13]), .I4(n13_R2x3_2), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8080808080808080)) u117 (.O6(n157_ch0_20_p), .O5(n158_ch0_20_m),
    .I0(a[6]), .I1(b[13]), .I2(n13_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u118 (.O6(n159_ch0_21_p), .O5(n160_ch0_21_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u119 (.O6(n187_ch0_11_p), .O5(n188_ch0_11_m),
    .I0(n43_R3x3_4), .I1(n57_R3x3_0), .I2(n73_R3x3_4), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u120 (.O6(n189_ch0_12_p), .O5(n190_ch0_12_m),
    .I0(n43_R3x3_4), .I1(n57_R3x3_0), .I2(n73_R3x3_4), .I3(n33_R3x3_0), .I4(n44_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u121 (.O6(n191_ch0_13_p), .O5(n192_ch0_13_m),
    .I0(n33_R3x3_0), .I1(n44_R3x3_5), .I2(n31_R3x3_4), .I3(n34_R3x3_1), .I4(n59_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u122 (.O6(n193_ch0_14_p), .O5(n194_ch0_14_m),
    .I0(n31_R3x3_4), .I1(n34_R3x3_1), .I2(n59_R3x3_2), .I3(n60_R3x3_3), .I4(n63_R3x3_0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u123 (.O6(n195_ch0_15_p), .O5(n196_ch0_15_m),
    .I0(n60_R3x3_3), .I1(n63_R3x3_0), .I2(n61_R3x3_4), .I3(n64_R3x3_1), .I4(n79_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u124 (.O6(n197_ch0_16_p), .O5(n198_ch0_16_m),
    .I0(n61_R3x3_4), .I1(n64_R3x3_1), .I2(n79_R3x3_4), .I3(n62_R3x3_5), .I4(n65_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u125 (.O6(n199_ch0_17_p), .O5(n200_ch0_17_m),
    .I0(n62_R3x3_5), .I1(n65_R3x3_2), .I2(n38_R3x3_5), .I3(n46_R3x3_1), .I4(n66_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u126 (.O6(n201_ch0_18_p), .O5(n202_ch0_18_m),
    .I0(n38_R3x3_5), .I1(n46_R3x3_1), .I2(n66_R3x3_3), .I3(n67_R3x3_4), .I4(n85_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u127 (.O6(n203_ch0_19_p), .O5(n204_ch0_19_m),
    .I0(n67_R3x3_4), .I1(n85_R3x3_4), .I2(n48_R3x3_3), .I3(n68_R3x3_5), .I4(n86_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u128 (.O6(n205_ch0_20_p), .O5(n206_ch0_20_m),
    .I0(n48_R3x3_3), .I1(n68_R3x3_5), .I2(n86_R3x3_5), .I3(n14_R2x3_3), .I4(n49_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u129 (.O6(n207_ch0_21_p), .O5(n208_ch0_21_m),
    .I0(n14_R2x3_3), .I1(n49_R3x3_4), .I2(n15_R2x3_4), .I3(n16_R3x2_0), .I4(n50_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u130 (.O6(n209_ch0_22_p), .O5(n210_ch0_22_m),
    .I0(n15_R2x3_4), .I1(n16_R3x2_0), .I2(n50_R3x3_5), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u131 (.O6(n211_ch0_23_p), .O5(n212_ch0_23_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u132 (.O6(n239_ch0_12_p), .O5(n240_ch0_12_m),
    .I0(n58_R3x3_1), .I1(n74_R3x3_5), .I2(n76_R3x3_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u133 (.O6(n241_ch0_13_p), .O5(n242_ch0_13_m),
    .I0(n58_R3x3_1), .I1(n74_R3x3_5), .I2(n76_R3x3_1), .I3(n77_R3x3_2), .I4(n96_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u134 (.O6(n243_ch0_14_p), .O5(n244_ch0_14_m),
    .I0(n77_R3x3_2), .I1(n96_R3x3_3), .I2(n78_R3x3_3), .I3(n81_R3x3_0), .I4(n97_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u135 (.O6(n245_ch0_15_p), .O5(n246_ch0_15_m),
    .I0(n78_R3x3_3), .I1(n81_R3x3_0), .I2(n97_R3x3_4), .I3(n82_R3x3_1), .I4(n98_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u136 (.O6(n247_ch0_16_p), .O5(n248_ch0_16_m),
    .I0(n82_R3x3_1), .I1(n98_R3x3_5), .I2(n80_R3x3_5), .I3(n83_R3x3_2), .I4(n101_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u137 (.O6(n249_ch0_17_p), .O5(n250_ch0_17_m),
    .I0(n80_R3x3_5), .I1(n83_R3x3_2), .I2(n101_R3x3_2), .I3(n84_R3x3_3), .I4(n102_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u138 (.O6(n251_ch0_18_p), .O5(n252_ch0_18_m),
    .I0(n84_R3x3_3), .I1(n102_R3x3_3), .I2(n103_R3x3_4), .I3(n105_R3x3_0), .I4(n122_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h17E817E8E8E8E8E8)) u139 (.O6(n253_ch0_19_p), .O5(n254_ch0_19_m),
    .I0(n103_R3x3_4), .I1(n105_R3x3_0), .I2(n122_R3x3_5), .I3(n104_R3x3_5), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hC33CC33C00000000)) u140 (.O6(n255_ch0_20_p), .O5(n256_ch0_20_m),
    .I0(n104_R3x3_5), .I1(n87_R3x3_0), .I2(n107_R3x3_2), .I3(n126_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u141 (.O6(n257_ch0_21_p), .O5(n258_ch0_21_m),
    .I0(n87_R3x3_0), .I1(n107_R3x3_2), .I2(n126_R3x3_3), .I3(n88_R3x3_1), .I4(n108_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u142 (.O6(n259_ch0_22_p), .O5(n260_ch0_22_m),
    .I0(n88_R3x3_1), .I1(n108_R3x3_3), .I2(n17_R3x2_1), .I3(n89_R3x3_2), .I4(n109_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u143 (.O6(n261_ch0_23_p), .O5(n262_ch0_23_m),
    .I0(n17_R3x2_1), .I1(n89_R3x3_2), .I2(n109_R3x3_4), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u144 (.O6(n263_ch0_24_p), .O5(n264_ch0_24_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7878787880808080)) u145 (.O6(n291_C1o1g_0), .O5(n292_C1o1g_1),
    .I0(a[14]), .I1(b[15]), .I2(n9_R1x2_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u146 (.O6(n293_C1o2g_0), .O5(n294_C1o2g_1),
    .I0(a[0]), .I1(b[7]), .I2(n39_R3x3_0), .I3(n53_R3x3_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u147 (.O6(n295_C1o2g_0), .O5(n296_C1o2g_1),
    .I0(a[0]), .I1(b[8]), .I2(n40_R3x3_1), .I3(n54_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u148 (.O6(n297_C1o2g_0), .O5(n298_C1o2g_1),
    .I0(a[10]), .I1(b[14]), .I2(n19_R3x2_3), .I3(n91_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n299_C2o1g_0), .O5(n300_C2o1g_1),
    .I0(a[1]), .I1(b[3]), .I2(a[4]), .I3(b[0]), .I4(n2_R1x2_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n301_C2o1g_0), .O5(n302_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n5_R1x2_0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u151 (.O6(n303_C2o1g_0), .O5(n304_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[1]), .I3(b[5]), .I4(n6_R1x2_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u152 (.O6(n305_C2o1g_0), .O5(n306_C2o1g_1),
    .I0(a[2]), .I1(b[4]), .I2(a[6]), .I3(b[0]), .I4(n52_R3x3_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u153 (.O6(n307_C2o1g_0), .O5(n308_C2o1g_1),
    .I0(a[1]), .I1(b[7]), .I2(a[2]), .I3(b[6]), .I4(n70_R3x3_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u154 (.O6(n309_C2o1g_0), .O5(n310_C2o1g_1),
    .I0(a[1]), .I1(b[8]), .I2(a[2]), .I3(b[7]), .I4(n41_R3x3_2), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u155 (.O6(n311_C2o1g_0), .O5(n312_C2o1g_1),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n56_R3x3_5), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u156 (.O6(n313_C2o1g_0), .O5(n314_C2o1g_1),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n72_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u157 (.O6(n315_C2o1g_0), .O5(n316_C2o1g_1),
    .I0(a[6]), .I1(b[5]), .I2(a[8]), .I3(b[3]), .I4(n75_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u158 (.O6(n317_C2o1g_0), .O5(n318_C2o1g_1),
    .I0(a[6]), .I1(b[6]), .I2(a[9]), .I3(b[3]), .I4(n95_R3x3_2), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u159 (.O6(n319_C2o1g_0), .O5(n320_C2o1g_1),
    .I0(a[3]), .I1(b[11]), .I2(a[11]), .I3(b[3]), .I4(n99_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u160 (.O6(n321_C2o1g_0), .O5(n322_C2o1g_1),
    .I0(a[3]), .I1(b[12]), .I2(a[12]), .I3(b[3]), .I4(n100_R3x3_1), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u161 (.O6(n323_C2o1g_0), .O5(n324_C2o1g_1),
    .I0(a[1]), .I1(b[15]), .I2(a[13]), .I3(b[3]), .I4(n120_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u162 (.O6(n325_C2o1g_0), .O5(n326_C2o1g_1),
    .I0(a[10]), .I1(b[7]), .I2(a[14]), .I3(b[3]), .I4(n121_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u163 (.O6(n327_C2o1g_0), .O5(n328_C2o1g_1),
    .I0(a[11]), .I1(b[7]), .I2(a[15]), .I3(b[3]), .I4(n124_R3x3_1), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u164 (.O6(n329_C2o1g_0), .O5(n330_C2o1g_1),
    .I0(a[9]), .I1(b[10]), .I2(a[12]), .I3(b[7]), .I4(n106_R3x3_1), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u165 (.O6(n331_C2o1g_0), .O5(n332_C2o1g_1),
    .I0(a[6]), .I1(b[14]), .I2(a[9]), .I3(b[11]), .I4(n129_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u166 (.O6(n333_C2o1g_0), .O5(n334_C2o1g_1),
    .I0(a[6]), .I1(b[15]), .I2(a[9]), .I3(b[12]), .I4(n127_R3x3_4), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u167 (.O6(n335_C2o1g_0), .O5(n336_C2o1g_1),
    .I0(a[10]), .I1(b[13]), .I2(a[13]), .I3(b[10]), .I4(n18_R3x2_2), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u168 (.O6(n337_C2o1g_0), .O5(n338_C2o1g_1),
    .I0(a[13]), .I1(b[11]), .I2(a[14]), .I3(b[10]), .I4(n111_R3x3_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u169 (.O6(n339_C2o1g_0), .O5(n340_C2o1g_1),
    .I0(a[10]), .I1(b[15]), .I2(a[13]), .I3(b[12]), .I4(n20_R3x2_4), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u170 (.O6(n341_C2o1g_0), .O5(n342_C2o1g_1),
    .I0(a[14]), .I1(b[11]), .I2(a[15]), .I3(b[10]), .I4(n92_R3x3_5), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u171 (.O6(n343_C2o1g_0), .O5(n344_C2o1g_1),
    .I0(a[14]), .I1(b[12]), .I2(a[15]), .I3(b[11]), .I4(n113_R3x3_2), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u172 (.O6(n345_C2o1g_0), .O5(n346_C2o1g_1),
    .I0(a[14]), .I1(b[13]), .I2(a[15]), .I3(b[12]), .I4(n114_R3x3_3), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u173 (.O6(n347_C2o1g_0), .O5(n348_C2o1g_1),
    .I0(a[14]), .I1(b[14]), .I2(a[15]), .I3(b[13]), .I4(n115_R3x3_4), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u174 (.O6(n349_ch1_9_p), .O5(n350_ch1_9_m),
    .I0(n55_R3x3_4), .I1(n71_R3x3_2), .I2(n161_sum0_9), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u175 (.O6(n351_ch1_10_p), .O5(n352_ch1_10_m),
    .I0(n55_R3x3_4), .I1(n71_R3x3_2), .I2(n161_sum0_9), .I3(n93_R3x3_0), .I4(n163_sum0_10), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u176 (.O6(n353_ch1_11_p), .O5(n354_ch1_11_m),
    .I0(n93_R3x3_0), .I1(n163_sum0_10), .I2(n94_R3x3_1), .I3(n165_sum0_11), .I4(n213_sum0_11), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u177 (.O6(n355_ch1_12_p), .O5(n356_ch1_12_m),
    .I0(n94_R3x3_1), .I1(n165_sum0_11), .I2(n213_sum0_11), .I3(n167_sum0_12), .I4(n215_sum0_12), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u178 (.O6(n357_ch1_13_p), .O5(n358_ch1_13_m),
    .I0(n167_sum0_12), .I1(n215_sum0_12), .I2(n117_R3x3_0), .I3(n169_sum0_13), .I4(n217_sum0_13), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u179 (.O6(n359_ch1_14_p), .O5(n360_ch1_14_m),
    .I0(n117_R3x3_0), .I1(n169_sum0_13), .I2(n217_sum0_13), .I3(n118_R3x3_1), .I4(n171_sum0_14), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u180 (.O6(n361_ch1_15_p), .O5(n362_ch1_15_m),
    .I0(n118_R3x3_1), .I1(n171_sum0_14), .I2(n119_R3x3_2), .I3(n173_sum0_15), .I4(n221_sum0_15), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u181 (.O6(n363_ch1_16_p), .O5(n364_ch1_16_m),
    .I0(n119_R3x3_2), .I1(n173_sum0_15), .I2(n221_sum0_15), .I3(n175_sum0_16), .I4(n223_sum0_16), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u182 (.O6(n365_ch1_17_p), .O5(n366_ch1_17_m),
    .I0(n175_sum0_16), .I1(n223_sum0_16), .I2(n123_R3x3_0), .I3(n177_sum0_17), .I4(n225_sum0_17), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u183 (.O6(n367_ch1_18_p), .O5(n368_ch1_18_m),
    .I0(n123_R3x3_0), .I1(n177_sum0_17), .I2(n225_sum0_17), .I3(n179_sum0_18), .I4(n227_sum0_18), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u184 (.O6(n369_ch1_19_p), .O5(n370_ch1_19_m),
    .I0(n179_sum0_18), .I1(n227_sum0_18), .I2(n125_R3x3_2), .I3(n181_sum0_19), .I4(n229_sum0_19), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u185 (.O6(n371_ch1_20_p), .O5(n372_ch1_20_m),
    .I0(n125_R3x3_2), .I1(n181_sum0_19), .I2(n229_sum0_19), .I3(n183_sum0_20), .I4(n231_sum0_20), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u186 (.O6(n373_ch1_21_p), .O5(n374_ch1_21_m),
    .I0(n183_sum0_20), .I1(n231_sum0_20), .I2(n130_R3x3_1), .I3(n185_sum0_21), .I4(n233_sum0_21), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u187 (.O6(n375_ch1_22_p), .O5(n376_ch1_22_m),
    .I0(n130_R3x3_1), .I1(n185_sum0_21), .I2(n233_sum0_21), .I3(n128_R3x3_5), .I4(n131_R3x3_2), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u188 (.O6(n377_ch1_23_p), .O5(n378_ch1_23_m),
    .I0(n128_R3x3_5), .I1(n131_R3x3_2), .I2(n90_R3x3_3), .I3(n110_R3x3_5), .I4(n132_R3x3_3), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u189 (.O6(n379_ch1_24_p), .O5(n380_ch1_24_m),
    .I0(n90_R3x3_3), .I1(n110_R3x3_5), .I2(n132_R3x3_3), .I3(n133_R3x3_4), .I4(n289_sum0_24), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u190 (.O6(n381_ch1_25_p), .O5(n382_ch1_25_m),
    .I0(n133_R3x3_4), .I1(n289_sum0_24), .I2(n112_R3x3_1), .I3(n134_R3x3_5), .I4(n298_C1o2g_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u191 (.O6(n383_ch1_26_p), .O5(n384_ch1_26_m),
    .I0(n112_R3x3_1), .I1(n134_R3x3_5), .I2(n298_C1o2g_1), .I3(n340_C2o1g_1), .I4(n342_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u192 (.O6(n385_ch1_27_p), .O5(n386_ch1_27_m),
    .I0(n340_C2o1g_1), .I1(n342_C2o1g_1), .I2(n344_C2o1g_1), .I3(n345_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8888888888888888)) u193 (.O6(n387_ch1_28_p), .O5(n388_ch1_28_m),
    .I0(n344_C2o1g_1), .I1(n345_C2o1g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u194 (.O6(n389_ch1_29_p), .O5(n390_ch1_29_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u195 (.O6(n433_ch1_3_p), .O5(n434_ch1_3_m),
    .I0(n1_R1x2_0), .I1(n3_R1x2_0), .I2(n24_R3x3_3), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h17E817E8E8E8E8E8)) u196 (.O6(n435_ch1_4_p), .O5(n436_ch1_4_m),
    .I0(n1_R1x2_0), .I1(n3_R1x2_0), .I2(n24_R3x3_3), .I3(n4_R1x2_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hC33CC33C00000000)) u197 (.O6(n437_ch1_5_p), .O5(n438_ch1_5_m),
    .I0(n4_R1x2_1), .I1(n26_R3x3_5), .I2(n51_R3x3_0), .I3(n300_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u198 (.O6(n439_ch1_6_p), .O5(n440_ch1_6_m),
    .I0(n26_R3x3_5), .I1(n51_R3x3_0), .I2(n300_C2o1g_1), .I3(n302_C2o1g_1), .I4(n303_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u199 (.O6(n441_ch1_7_p), .O5(n442_ch1_7_m),
    .I0(n302_C2o1g_1), .I1(n303_C2o1g_0), .I2(n69_R3x3_0), .I3(n293_C1o2g_0), .I4(n304_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u200 (.O6(n443_ch1_8_p), .O5(n444_ch1_8_m),
    .I0(n69_R3x3_0), .I1(n293_C1o2g_0), .I2(n304_C2o1g_1), .I3(n294_C1o2g_1), .I4(n295_C1o2g_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u201 (.O6(n445_ch1_9_p), .O5(n446_ch1_9_m),
    .I0(n294_C1o2g_1), .I1(n295_C1o2g_0), .I2(n296_C1o2g_1), .I3(n308_C2o1g_1), .I4(n309_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u202 (.O6(n447_ch1_10_p), .O5(n448_ch1_10_m),
    .I0(n296_C1o2g_1), .I1(n308_C2o1g_1), .I2(n309_C2o1g_0), .I3(n310_C2o1g_1), .I4(n311_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u203 (.O6(n449_ch1_11_p), .O5(n450_ch1_11_m),
    .I0(n310_C2o1g_1), .I1(n311_C2o1g_0), .I2(n312_C2o1g_1), .I3(n314_C2o1g_1), .I4(n315_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u204 (.O6(n451_ch1_12_p), .O5(n452_ch1_12_m),
    .I0(n312_C2o1g_1), .I1(n314_C2o1g_1), .I2(n315_C2o1g_0), .I3(n265_sum0_12), .I4(n316_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u205 (.O6(n453_ch1_13_p), .O5(n454_ch1_13_m),
    .I0(n265_sum0_12), .I1(n316_C2o1g_1), .I2(n267_sum0_13), .I3(n318_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u206 (.O6(n455_ch1_14_p), .O5(n456_ch1_14_m),
    .I0(n267_sum0_13), .I1(n318_C2o1g_1), .I2(n219_sum0_14), .I3(n269_sum0_14), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u207 (.O6(n457_ch1_15_p), .O5(n458_ch1_15_m),
    .I0(n219_sum0_14), .I1(n269_sum0_14), .I2(n271_sum0_15), .I3(n320_C2o1g_1), .I4(n321_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u208 (.O6(n459_ch1_16_p), .O5(n460_ch1_16_m),
    .I0(n271_sum0_15), .I1(n320_C2o1g_1), .I2(n321_C2o1g_0), .I3(n273_sum0_16), .I4(n322_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u209 (.O6(n461_ch1_17_p), .O5(n462_ch1_17_m),
    .I0(n273_sum0_16), .I1(n322_C2o1g_1), .I2(n275_sum0_17), .I3(n324_C2o1g_1), .I4(n325_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u210 (.O6(n463_ch1_18_p), .O5(n464_ch1_18_m),
    .I0(n275_sum0_17), .I1(n324_C2o1g_1), .I2(n325_C2o1g_0), .I3(n277_sum0_18), .I4(n326_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u211 (.O6(n465_ch1_19_p), .O5(n466_ch1_19_m),
    .I0(n277_sum0_18), .I1(n326_C2o1g_1), .I2(n279_sum0_19), .I3(n328_C2o1g_1), .I4(n329_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u212 (.O6(n467_ch1_20_p), .O5(n468_ch1_20_m),
    .I0(n279_sum0_19), .I1(n328_C2o1g_1), .I2(n329_C2o1g_0), .I3(n281_sum0_20), .I4(n330_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u213 (.O6(n469_ch1_21_p), .O5(n470_ch1_21_m),
    .I0(n281_sum0_20), .I1(n330_C2o1g_1), .I2(n283_sum0_21), .I3(n332_C2o1g_1), .I4(n333_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u214 (.O6(n471_ch1_22_p), .O5(n472_ch1_22_m),
    .I0(n283_sum0_21), .I1(n332_C2o1g_1), .I2(n333_C2o1g_0), .I3(n235_sum0_22), .I4(n285_sum0_22), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u215 (.O6(n473_ch1_23_p), .O5(n474_ch1_23_m),
    .I0(n235_sum0_22), .I1(n285_sum0_22), .I2(n237_sum0_23), .I3(n287_sum0_23), .I4(n335_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u216 (.O6(n475_ch1_24_p), .O5(n476_ch1_24_m),
    .I0(n237_sum0_23), .I1(n287_sum0_23), .I2(n335_C2o1g_0), .I3(n297_C1o2g_0), .I4(n336_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u217 (.O6(n477_ch1_25_p), .O5(n478_ch1_25_m),
    .I0(n297_C1o2g_0), .I1(n336_C2o1g_1), .I2(n338_C2o1g_1), .I3(n339_C2o1g_0), .I4(n341_C2o1g_0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u218 (.O6(n479_ch1_26_p), .O5(n480_ch1_26_m),
    .I0(n338_C2o1g_1), .I1(n339_C2o1g_0), .I2(n341_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u219 (.O6(n481_ch1_27_p), .O5(n482_ch1_27_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u220 (.O6(n533_C0o3g_0), .O5(n534_C0o3g_1),
    .I0(n116_R3x3_5), .I1(n291_C1o1g_0), .I2(n348_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u221 (.O6(n535_C2o1g_0), .O5(n536_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[5]), .I3(b[0]), .I4(n301_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u222 (.O6(n537_C2o1g_0), .O5(n538_C2o1g_1),
    .I0(a[1]), .I1(b[6]), .I2(a[2]), .I3(b[5]), .I4(n306_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u223 (.O6(n539_ch2_4_p), .O5(n540_ch2_4_m),
    .I0(n25_R3x3_4), .I1(n299_C2o1g_0), .I2(n485_sum1_4), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u224 (.O6(n541_ch2_5_p), .O5(n542_ch2_5_m),
    .I0(n25_R3x3_4), .I1(n299_C2o1g_0), .I2(n485_sum1_4), .I3(n487_sum1_5), .I4(n535_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u225 (.O6(n543_ch2_6_p), .O5(n544_ch2_6_m),
    .I0(n487_sum1_5), .I1(n535_C2o1g_0), .I2(n305_C2o1g_0), .I3(n489_sum1_6), .I4(n536_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u226 (.O6(n545_ch2_7_p), .O5(n546_ch2_7_m),
    .I0(n305_C2o1g_0), .I1(n489_sum1_6), .I2(n536_C2o1g_1), .I3(n491_sum1_7), .I4(n537_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u227 (.O6(n547_ch2_8_p), .O5(n548_ch2_8_m),
    .I0(n491_sum1_7), .I1(n537_C2o1g_0), .I2(n307_C2o1g_0), .I3(n493_sum1_8), .I4(n538_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u228 (.O6(n549_ch2_9_p), .O5(n550_ch2_9_m),
    .I0(n307_C2o1g_0), .I1(n493_sum1_8), .I2(n538_C2o1g_1), .I3(n391_sum1_9), .I4(n495_sum1_9), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u229 (.O6(n551_ch2_10_p), .O5(n552_ch2_10_m),
    .I0(n391_sum1_9), .I1(n495_sum1_9), .I2(n313_C2o1g_0), .I3(n393_sum1_10), .I4(n497_sum1_10), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u230 (.O6(n553_ch2_11_p), .O5(n554_ch2_11_m),
    .I0(n313_C2o1g_0), .I1(n393_sum1_10), .I2(n497_sum1_10), .I3(n395_sum1_11), .I4(n499_sum1_11), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u231 (.O6(n555_ch2_12_p), .O5(n556_ch2_12_m),
    .I0(n395_sum1_11), .I1(n499_sum1_11), .I2(n317_C2o1g_0), .I3(n397_sum1_12), .I4(n501_sum1_12), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u232 (.O6(n557_ch2_13_p), .O5(n558_ch2_13_m),
    .I0(n317_C2o1g_0), .I1(n397_sum1_12), .I2(n501_sum1_12), .I3(n399_sum1_13), .I4(n503_sum1_13), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u233 (.O6(n559_ch2_14_p), .O5(n560_ch2_14_m),
    .I0(n399_sum1_13), .I1(n503_sum1_13), .I2(n319_C2o1g_0), .I3(n401_sum1_14), .I4(n505_sum1_14), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u234 (.O6(n561_ch2_15_p), .O5(n562_ch2_15_m),
    .I0(n319_C2o1g_0), .I1(n401_sum1_14), .I2(n505_sum1_14), .I3(n403_sum1_15), .I4(n507_sum1_15), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u235 (.O6(n563_ch2_16_p), .O5(n564_ch2_16_m),
    .I0(n403_sum1_15), .I1(n507_sum1_15), .I2(n323_C2o1g_0), .I3(n405_sum1_16), .I4(n509_sum1_16), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u236 (.O6(n565_ch2_17_p), .O5(n566_ch2_17_m),
    .I0(n323_C2o1g_0), .I1(n405_sum1_16), .I2(n509_sum1_16), .I3(n407_sum1_17), .I4(n511_sum1_17), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u237 (.O6(n567_ch2_18_p), .O5(n568_ch2_18_m),
    .I0(n407_sum1_17), .I1(n511_sum1_17), .I2(n327_C2o1g_0), .I3(n409_sum1_18), .I4(n513_sum1_18), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u238 (.O6(n569_ch2_19_p), .O5(n570_ch2_19_m),
    .I0(n327_C2o1g_0), .I1(n409_sum1_18), .I2(n513_sum1_18), .I3(n411_sum1_19), .I4(n515_sum1_19), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u239 (.O6(n571_ch2_20_p), .O5(n572_ch2_20_m),
    .I0(n411_sum1_19), .I1(n515_sum1_19), .I2(n331_C2o1g_0), .I3(n413_sum1_20), .I4(n517_sum1_20), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u240 (.O6(n573_ch2_21_p), .O5(n574_ch2_21_m),
    .I0(n331_C2o1g_0), .I1(n413_sum1_20), .I2(n517_sum1_20), .I3(n415_sum1_21), .I4(n519_sum1_21), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u241 (.O6(n575_ch2_22_p), .O5(n576_ch2_22_m),
    .I0(n415_sum1_21), .I1(n519_sum1_21), .I2(n334_C2o1g_1), .I3(n417_sum1_22), .I4(n521_sum1_22), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u242 (.O6(n577_ch2_23_p), .O5(n578_ch2_23_m),
    .I0(n334_C2o1g_1), .I1(n417_sum1_22), .I2(n521_sum1_22), .I3(n419_sum1_23), .I4(n523_sum1_23), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u243 (.O6(n579_ch2_24_p), .O5(n580_ch2_24_m),
    .I0(n419_sum1_23), .I1(n523_sum1_23), .I2(n337_C2o1g_0), .I3(n421_sum1_24), .I4(n525_sum1_24), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u244 (.O6(n581_ch2_25_p), .O5(n582_ch2_25_m),
    .I0(n337_C2o1g_0), .I1(n421_sum1_24), .I2(n525_sum1_24), .I3(n423_sum1_25), .I4(n527_sum1_25), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u245 (.O6(n583_ch2_26_p), .O5(n584_ch2_26_m),
    .I0(n423_sum1_25), .I1(n527_sum1_25), .I2(n343_C2o1g_0), .I3(n425_sum1_26), .I4(n529_sum1_26), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u246 (.O6(n585_ch2_27_p), .O5(n586_ch2_27_m),
    .I0(n343_C2o1g_0), .I1(n425_sum1_26), .I2(n529_sum1_26), .I3(n427_sum1_27), .I4(n531_sum1_27), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u247 (.O6(n587_ch2_28_p), .O5(n588_ch2_28_m),
    .I0(n427_sum1_27), .I1(n531_sum1_27), .I2(n346_C2o1g_1), .I3(n347_C2o1g_0), .I4(n429_sum1_28), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u248 (.O6(n589_ch2_29_p), .O5(n590_ch2_29_m),
    .I0(n346_C2o1g_1), .I1(n347_C2o1g_0), .I2(n429_sum1_28), .I3(n431_sum1_29), .I4(n533_C0o3g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u249 (.O6(n591_ch2_30_p), .O5(n592_ch2_30_m),
    .I0(n431_sum1_29), .I1(n533_C0o3g_0), .I2(n10_R1x2_1), .I3(n292_C1o1g_1), .I4(n534_C0o3g_1), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u250 (.O6(n593_ch2_31_p), .O5(n594_ch2_31_m),
    .I0(n10_R1x2_1), .I1(n292_C1o1g_1), .I2(n534_C0o3g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_9_11_0 (
    .CO({n176_co0_16,n174_co0_15,n172_co0_14,n170_co0_13,n168_co0_12,n166_co0_11,n164_co0_10,n162_co0_9}), .O({n175_sum0_16,n173_sum0_15,n171_sum0_14,n169_sum0_13,n167_sum0_12,n165_sum0_11,n163_sum0_10,n161_sum0_9}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n150_ch0_16_m,n148_ch0_15_m,n146_ch0_14_m,n144_ch0_13_m,n142_ch0_12_m,n140_ch0_11_m,n138_ch0_10_m,n136_ch0_9_m}), .S({n149_ch0_16_p,n147_ch0_15_p,n145_ch0_14_p,n143_ch0_13_p,n141_ch0_12_p,n139_ch0_11_p,n137_ch0_10_p,n135_ch0_9_p}));
  wire cy_0_9_11_8_pad_o5, cy_0_9_11_8_pad_c5;
  wire cy_0_9_11_8_pad_o6, cy_0_9_11_8_pad_c6;
  wire cy_0_9_11_8_pad_o7, cy_0_9_11_8_pad_c7;
  (* RLOC = "X0Y1", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_9_11_8 (
    .CO({cy_0_9_11_8_pad_c7,cy_0_9_11_8_pad_c6,cy_0_9_11_8_pad_c5,n186_co0_21,n184_co0_20,n182_co0_19,n180_co0_18,n178_co0_17}), .O({cy_0_9_11_8_pad_o7,cy_0_9_11_8_pad_o6,cy_0_9_11_8_pad_o5,n185_sum0_21,n183_sum0_20,n181_sum0_19,n179_sum0_18,n177_sum0_17}),
    .CI(n176_co0_16), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,n160_ch0_21_m,n158_ch0_20_m,n156_ch0_19_m,n154_ch0_18_m,n152_ch0_17_m}), .S({n5_R1x2_0,n3_R1x2_0,n1_R1x2_0,n159_ch0_21_p,n157_ch0_20_p,n155_ch0_19_p,n153_ch0_18_p,n151_ch0_17_p}));
  (* RLOC = "X0Y2", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_11_11_0 (
    .CO({n228_co0_18,n226_co0_17,n224_co0_16,n222_co0_15,n220_co0_14,n218_co0_13,n216_co0_12,n214_co0_11}), .O({n227_sum0_18,n225_sum0_17,n223_sum0_16,n221_sum0_15,n219_sum0_14,n217_sum0_13,n215_sum0_12,n213_sum0_11}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n202_ch0_18_m,n200_ch0_17_m,n198_ch0_16_m,n196_ch0_15_m,n194_ch0_14_m,n192_ch0_13_m,n190_ch0_12_m,n188_ch0_11_m}), .S({n201_ch0_18_p,n199_ch0_17_p,n197_ch0_16_p,n195_ch0_15_p,n193_ch0_14_p,n191_ch0_13_p,n189_ch0_12_p,n187_ch0_11_p}));
  wire cy_0_11_11_8_pad_o5, cy_0_11_11_8_pad_c5;
  wire cy_0_11_11_8_pad_o6, cy_0_11_11_8_pad_c6;
  wire cy_0_11_11_8_pad_o7, cy_0_11_11_8_pad_c7;
  (* RLOC = "X0Y3", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_11_11_8 (
    .CO({cy_0_11_11_8_pad_c7,cy_0_11_11_8_pad_c6,cy_0_11_11_8_pad_c5,n238_co0_23,n236_co0_22,n234_co0_21,n232_co0_20,n230_co0_19}), .O({cy_0_11_11_8_pad_o7,cy_0_11_11_8_pad_o6,cy_0_11_11_8_pad_o5,n237_sum0_23,n235_sum0_22,n233_sum0_21,n231_sum0_20,n229_sum0_19}),
    .CI(n228_co0_18), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,n212_ch0_23_m,n210_ch0_22_m,n208_ch0_21_m,n206_ch0_20_m,n204_ch0_19_m}), .S({n11_R2x3_0,n9_R1x2_0,n7_R1x2_0,n211_ch0_23_p,n209_ch0_22_p,n207_ch0_21_p,n205_ch0_20_p,n203_ch0_19_p}));
  (* RLOC = "X0Y4", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_12_11_0 (
    .CO({n280_co0_19,n278_co0_18,n276_co0_17,n274_co0_16,n272_co0_15,n270_co0_14,n268_co0_13,n266_co0_12}), .O({n279_sum0_19,n277_sum0_18,n275_sum0_17,n273_sum0_16,n271_sum0_15,n269_sum0_14,n267_sum0_13,n265_sum0_12}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n254_ch0_19_m,n252_ch0_18_m,n250_ch0_17_m,n248_ch0_16_m,n246_ch0_15_m,n244_ch0_14_m,n242_ch0_13_m,n240_ch0_12_m}), .S({n253_ch0_19_p,n251_ch0_18_p,n249_ch0_17_p,n247_ch0_16_p,n245_ch0_15_p,n243_ch0_14_p,n241_ch0_13_p,n239_ch0_12_p}));
  wire cy_0_12_11_8_pad_o5, cy_0_12_11_8_pad_c5;
  wire cy_0_12_11_8_pad_o6, cy_0_12_11_8_pad_c6;
  wire cy_0_12_11_8_pad_o7, cy_0_12_11_8_pad_c7;
  (* RLOC = "X0Y5", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_0_12_11_8 (
    .CO({cy_0_12_11_8_pad_c7,cy_0_12_11_8_pad_c6,cy_0_12_11_8_pad_c5,n290_co0_24,n288_co0_23,n286_co0_22,n284_co0_21,n282_co0_20}), .O({cy_0_12_11_8_pad_o7,cy_0_12_11_8_pad_o6,cy_0_12_11_8_pad_o5,n289_sum0_24,n287_sum0_23,n285_sum0_22,n283_sum0_21,n281_sum0_20}),
    .CI(n280_co0_19), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,n264_ch0_24_m,n262_ch0_23_m,n260_ch0_22_m,n258_ch0_21_m,n256_ch0_20_m}), .S({n16_R3x2_0,n15_R2x3_4,n13_R2x3_2,n263_ch0_24_p,n261_ch0_23_p,n259_ch0_22_p,n257_ch0_21_p,n255_ch0_20_p}));
  (* RLOC = "X1Y0", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_9_19_0 (
    .CO({n406_co1_16,n404_co1_15,n402_co1_14,n400_co1_13,n398_co1_12,n396_co1_11,n394_co1_10,n392_co1_9}), .O({n405_sum1_16,n403_sum1_15,n401_sum1_14,n399_sum1_13,n397_sum1_12,n395_sum1_11,n393_sum1_10,n391_sum1_9}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n364_ch1_16_m,n362_ch1_15_m,n360_ch1_14_m,n358_ch1_13_m,n356_ch1_12_m,n354_ch1_11_m,n352_ch1_10_m,n350_ch1_9_m}), .S({n363_ch1_16_p,n361_ch1_15_p,n359_ch1_14_p,n357_ch1_13_p,n355_ch1_12_p,n353_ch1_11_p,n351_ch1_10_p,n349_ch1_9_p}));
  (* RLOC = "X1Y1", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_9_19_8 (
    .CO({n422_co1_24,n420_co1_23,n418_co1_22,n416_co1_21,n414_co1_20,n412_co1_19,n410_co1_18,n408_co1_17}), .O({n421_sum1_24,n419_sum1_23,n417_sum1_22,n415_sum1_21,n413_sum1_20,n411_sum1_19,n409_sum1_18,n407_sum1_17}),
    .CI(n406_co1_16), .CI_TOP(1'b0), .DI({n380_ch1_24_m,n378_ch1_23_m,n376_ch1_22_m,n374_ch1_21_m,n372_ch1_20_m,n370_ch1_19_m,n368_ch1_18_m,n366_ch1_17_m}), .S({n379_ch1_24_p,n377_ch1_23_p,n375_ch1_22_p,n373_ch1_21_p,n371_ch1_20_p,n369_ch1_19_p,n367_ch1_18_p,n365_ch1_17_p}));
  wire cy_1_9_19_16_pad_o5, cy_1_9_19_16_pad_c5;
  wire cy_1_9_19_16_pad_o6, cy_1_9_19_16_pad_c6;
  wire cy_1_9_19_16_pad_o7, cy_1_9_19_16_pad_c7;
  (* RLOC = "X1Y2", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_9_19_16 (
    .CO({cy_1_9_19_16_pad_c7,cy_1_9_19_16_pad_c6,cy_1_9_19_16_pad_c5,n432_co1_29,n430_co1_28,n428_co1_27,n426_co1_26,n424_co1_25}), .O({cy_1_9_19_16_pad_o7,cy_1_9_19_16_pad_o6,cy_1_9_19_16_pad_o5,n431_sum1_29,n429_sum1_28,n427_sum1_27,n425_sum1_26,n423_sum1_25}),
    .CI(n422_co1_24), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,n390_ch1_29_m,n388_ch1_28_m,n386_ch1_27_m,n384_ch1_26_m,n382_ch1_25_m}), .S({n21_R3x3_0,n20_R3x2_4,n18_R3x2_2,n389_ch1_29_p,n387_ch1_28_p,n385_ch1_27_p,n383_ch1_26_p,n381_ch1_25_p}));
  (* RLOC = "X1Y3", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_0 (
    .CO({n498_co1_10,n496_co1_9,n494_co1_8,n492_co1_7,n490_co1_6,n488_co1_5,n486_co1_4,n484_co1_3}), .O({n497_sum1_10,n495_sum1_9,n493_sum1_8,n491_sum1_7,n489_sum1_6,n487_sum1_5,n485_sum1_4,n483_sum1_3}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n448_ch1_10_m,n446_ch1_9_m,n444_ch1_8_m,n442_ch1_7_m,n440_ch1_6_m,n438_ch1_5_m,n436_ch1_4_m,n434_ch1_3_m}), .S({n447_ch1_10_p,n445_ch1_9_p,n443_ch1_8_p,n441_ch1_7_p,n439_ch1_6_p,n437_ch1_5_p,n435_ch1_4_p,n433_ch1_3_p}));
  (* RLOC = "X1Y4", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_8 (
    .CO({n514_co1_18,n512_co1_17,n510_co1_16,n508_co1_15,n506_co1_14,n504_co1_13,n502_co1_12,n500_co1_11}), .O({n513_sum1_18,n511_sum1_17,n509_sum1_16,n507_sum1_15,n505_sum1_14,n503_sum1_13,n501_sum1_12,n499_sum1_11}),
    .CI(n498_co1_10), .CI_TOP(1'b0), .DI({n464_ch1_18_m,n462_ch1_17_m,n460_ch1_16_m,n458_ch1_15_m,n456_ch1_14_m,n454_ch1_13_m,n452_ch1_12_m,n450_ch1_11_m}), .S({n463_ch1_18_p,n461_ch1_17_p,n459_ch1_16_p,n457_ch1_15_p,n455_ch1_14_p,n453_ch1_13_p,n451_ch1_12_p,n449_ch1_11_p}));
  (* RLOC = "X1Y5", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_16 (
    .CO({n530_co1_26,n528_co1_25,n526_co1_24,n524_co1_23,n522_co1_22,n520_co1_21,n518_co1_20,n516_co1_19}), .O({n529_sum1_26,n527_sum1_25,n525_sum1_24,n523_sum1_23,n521_sum1_22,n519_sum1_21,n517_sum1_20,n515_sum1_19}),
    .CI(n514_co1_18), .CI_TOP(1'b0), .DI({n480_ch1_26_m,n478_ch1_25_m,n476_ch1_24_m,n474_ch1_23_m,n472_ch1_22_m,n470_ch1_21_m,n468_ch1_20_m,n466_ch1_19_m}), .S({n479_ch1_26_p,n477_ch1_25_p,n475_ch1_24_p,n473_ch1_23_p,n471_ch1_22_p,n469_ch1_21_p,n467_ch1_20_p,n465_ch1_19_p}));
  wire cy_1_3_23_24_pad_o1, cy_1_3_23_24_pad_c1;
  wire cy_1_3_23_24_pad_o2, cy_1_3_23_24_pad_c2;
  wire cy_1_3_23_24_pad_o3, cy_1_3_23_24_pad_c3;
  wire cy_1_3_23_24_pad_o4, cy_1_3_23_24_pad_c4;
  wire cy_1_3_23_24_pad_o5, cy_1_3_23_24_pad_c5;
  wire cy_1_3_23_24_pad_o6, cy_1_3_23_24_pad_c6;
  wire cy_1_3_23_24_pad_o7, cy_1_3_23_24_pad_c7;
  (* RLOC = "X1Y6", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_1_3_23_24 (
    .CO({cy_1_3_23_24_pad_c7,cy_1_3_23_24_pad_c6,cy_1_3_23_24_pad_c5,cy_1_3_23_24_pad_c4,cy_1_3_23_24_pad_c3,cy_1_3_23_24_pad_c2,cy_1_3_23_24_pad_c1,n532_co1_27}), .O({cy_1_3_23_24_pad_o7,cy_1_3_23_24_pad_o6,cy_1_3_23_24_pad_o5,cy_1_3_23_24_pad_o4,cy_1_3_23_24_pad_o3,cy_1_3_23_24_pad_o2,cy_1_3_23_24_pad_o1,n531_sum1_27}),
    .CI(n530_co1_26), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,n482_ch1_27_m}), .S({n30_R3x3_3,n29_R3x3_2,n27_R3x3_0,n26_R3x3_5,n25_R3x3_4,n24_R3x3_3,n23_R3x3_2,n481_ch1_27_p}));
  (* RLOC = "X2Y0", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_27_0 (
    .CO({n610_co2_11,n608_co2_10,n606_co2_9,n604_co2_8,n602_co2_7,n600_co2_6,n598_co2_5,n596_co2_4}), .O({n609_sum2_11,n607_sum2_10,n605_sum2_9,n603_sum2_8,n601_sum2_7,n599_sum2_6,n597_sum2_5,n595_sum2_4}),
    .CI(1'b0), .CI_TOP(1'b0), .DI({n554_ch2_11_m,n552_ch2_10_m,n550_ch2_9_m,n548_ch2_8_m,n546_ch2_7_m,n544_ch2_6_m,n542_ch2_5_m,n540_ch2_4_m}), .S({n553_ch2_11_p,n551_ch2_10_p,n549_ch2_9_p,n547_ch2_8_p,n545_ch2_7_p,n543_ch2_6_p,n541_ch2_5_p,n539_ch2_4_p}));
  (* RLOC = "X2Y1", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_27_8 (
    .CO({n626_co2_19,n624_co2_18,n622_co2_17,n620_co2_16,n618_co2_15,n616_co2_14,n614_co2_13,n612_co2_12}), .O({n625_sum2_19,n623_sum2_18,n621_sum2_17,n619_sum2_16,n617_sum2_15,n615_sum2_14,n613_sum2_13,n611_sum2_12}),
    .CI(n610_co2_11), .CI_TOP(1'b0), .DI({n570_ch2_19_m,n568_ch2_18_m,n566_ch2_17_m,n564_ch2_16_m,n562_ch2_15_m,n560_ch2_14_m,n558_ch2_13_m,n556_ch2_12_m}), .S({n569_ch2_19_p,n567_ch2_18_p,n565_ch2_17_p,n563_ch2_16_p,n561_ch2_15_p,n559_ch2_14_p,n557_ch2_13_p,n555_ch2_12_p}));
  (* RLOC = "X2Y2", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_27_16 (
    .CO({n642_co2_27,n640_co2_26,n638_co2_25,n636_co2_24,n634_co2_23,n632_co2_22,n630_co2_21,n628_co2_20}), .O({n641_sum2_27,n639_sum2_26,n637_sum2_25,n635_sum2_24,n633_sum2_23,n631_sum2_22,n629_sum2_21,n627_sum2_20}),
    .CI(n626_co2_19), .CI_TOP(1'b0), .DI({n586_ch2_27_m,n584_ch2_26_m,n582_ch2_25_m,n580_ch2_24_m,n578_ch2_23_m,n576_ch2_22_m,n574_ch2_21_m,n572_ch2_20_m}), .S({n585_ch2_27_p,n583_ch2_26_p,n581_ch2_25_p,n579_ch2_24_p,n577_ch2_23_p,n575_ch2_22_p,n573_ch2_21_p,n571_ch2_20_p}));
  wire cy_2_4_27_24_pad_o4, cy_2_4_27_24_pad_c4;
  wire cy_2_4_27_24_pad_o5, cy_2_4_27_24_pad_c5;
  wire cy_2_4_27_24_pad_o6, cy_2_4_27_24_pad_c6;
  wire cy_2_4_27_24_pad_o7, cy_2_4_27_24_pad_c7;
  (* RLOC = "X2Y3", U_SET = "sffu_mult_16x16" *) CARRY8 #(.CARRY_TYPE("SINGLE_CY8")) cy_2_4_27_24 (
    .CO({cy_2_4_27_24_pad_c7,cy_2_4_27_24_pad_c6,cy_2_4_27_24_pad_c5,cy_2_4_27_24_pad_c4,n650_co2_31,n648_co2_30,n646_co2_29,n644_co2_28}), .O({cy_2_4_27_24_pad_o7,cy_2_4_27_24_pad_o6,cy_2_4_27_24_pad_o5,cy_2_4_27_24_pad_o4,n649_sum2_31,n647_sum2_30,n645_sum2_29,n643_sum2_28}),
    .CI(n642_co2_27), .CI_TOP(1'b0), .DI({1'b0,1'b0,1'b0,1'b0,n594_ch2_31_m,n592_ch2_30_m,n590_ch2_29_m,n588_ch2_28_m}), .S({n35_R3x3_2,n33_R3x3_0,n32_R3x3_5,n31_R3x3_4,n593_ch2_31_p,n591_ch2_30_p,n589_ch2_29_p,n587_ch2_28_p}));
  assign r[0] = n21_R3x3_0;
  assign r[1] = n22_R3x3_1;
  assign r[2] = n23_R3x3_2;
  assign r[3] = n483_sum1_3;
  assign r[4] = n595_sum2_4;
  assign r[5] = n597_sum2_5;
  assign r[6] = n599_sum2_6;
  assign r[7] = n601_sum2_7;
  assign r[8] = n603_sum2_8;
  assign r[9] = n605_sum2_9;
  assign r[10] = n607_sum2_10;
  assign r[11] = n609_sum2_11;
  assign r[12] = n611_sum2_12;
  assign r[13] = n613_sum2_13;
  assign r[14] = n615_sum2_14;
  assign r[15] = n617_sum2_15;
  assign r[16] = n619_sum2_16;
  assign r[17] = n621_sum2_17;
  assign r[18] = n623_sum2_18;
  assign r[19] = n625_sum2_19;
  assign r[20] = n627_sum2_20;
  assign r[21] = n629_sum2_21;
  assign r[22] = n631_sum2_22;
  assign r[23] = n633_sum2_23;
  assign r[24] = n635_sum2_24;
  assign r[25] = n637_sum2_25;
  assign r[26] = n639_sum2_26;
  assign r[27] = n641_sum2_27;
  assign r[28] = n643_sum2_28;
  assign r[29] = n645_sum2_29;
  assign r[30] = n647_sum2_30;
  assign r[31] = n649_sum2_31;
endmodule
