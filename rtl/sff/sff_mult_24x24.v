// SliceForge: ILP-based slice-granular multiplier
// 24 x 24, 522 LUT sites, 60 CARRY4
module sff_mult_24x24 (
  input  wire [23:0] a,
  input  wire [23:0] b,
  output wire [47:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R2x1_0;
  wire n6_R2x1_1;
  wire n7_R2x1_0;
  wire n8_R2x1_1;
  wire n9_R2x1_0;
  wire n10_R2x1_1;
  wire n11_R2x2_0;
  wire n12_R2x2_1;
  wire n13_R2x2_2;
  wire n14_R2x2_3;
  wire n15_R2x2_0;
  wire n16_R2x2_1;
  wire n17_R2x2_2;
  wire n18_R2x2_3;
  wire n19_R2x2_0;
  wire n20_R2x2_1;
  wire n21_R2x2_2;
  wire n22_R2x2_3;
  wire n23_R2x3_0;
  wire n24_R2x3_1;
  wire n25_R2x3_2;
  wire n26_R2x3_3;
  wire n27_R2x3_4;
  wire n28_R3x2_0;
  wire n29_R3x2_1;
  wire n30_R3x2_2;
  wire n31_R3x2_3;
  wire n32_R3x2_4;
  wire n33_R3x2_0;
  wire n34_R3x2_1;
  wire n35_R3x2_2;
  wire n36_R3x2_3;
  wire n37_R3x2_4;
  wire n38_R3x2_0;
  wire n39_R3x2_1;
  wire n40_R3x2_2;
  wire n41_R3x2_3;
  wire n42_R3x2_4;
  wire n43_R3x2_0;
  wire n44_R3x2_1;
  wire n45_R3x2_2;
  wire n46_R3x2_3;
  wire n47_R3x2_4;
  wire n48_R3x2_0;
  wire n49_R3x2_1;
  wire n50_R3x2_2;
  wire n51_R3x2_3;
  wire n52_R3x2_4;
  wire n53_R3x3_0;
  wire n54_R3x3_1;
  wire n55_R3x3_2;
  wire n56_R3x3_3;
  wire n57_R3x3_4;
  wire n58_R3x3_5;
  wire n59_R3x3_0;
  wire n60_R3x3_1;
  wire n61_R3x3_2;
  wire n62_R3x3_3;
  wire n63_R3x3_4;
  wire n64_R3x3_5;
  wire n65_R3x3_0;
  wire n66_R3x3_1;
  wire n67_R3x3_2;
  wire n68_R3x3_3;
  wire n69_R3x3_4;
  wire n70_R3x3_5;
  wire n71_R3x3_0;
  wire n72_R3x3_1;
  wire n73_R3x3_2;
  wire n74_R3x3_3;
  wire n75_R3x3_4;
  wire n76_R3x3_5;
  wire n77_R3x3_0;
  wire n78_R3x3_1;
  wire n79_R3x3_2;
  wire n80_R3x3_3;
  wire n81_R3x3_4;
  wire n82_R3x3_5;
  wire n83_R3x3_0;
  wire n84_R3x3_1;
  wire n85_R3x3_2;
  wire n86_R3x3_3;
  wire n87_R3x3_4;
  wire n88_R3x3_5;
  wire n89_R3x3_0;
  wire n90_R3x3_1;
  wire n91_R3x3_2;
  wire n92_R3x3_3;
  wire n93_R3x3_4;
  wire n94_R3x3_5;
  wire n95_R3x3_0;
  wire n96_R3x3_1;
  wire n97_R3x3_2;
  wire n98_R3x3_3;
  wire n99_R3x3_4;
  wire n100_R3x3_5;
  wire n101_R3x3_0;
  wire n102_R3x3_1;
  wire n103_R3x3_2;
  wire n104_R3x3_3;
  wire n105_R3x3_4;
  wire n106_R3x3_5;
  wire n107_R3x3_0;
  wire n108_R3x3_1;
  wire n109_R3x3_2;
  wire n110_R3x3_3;
  wire n111_R3x3_4;
  wire n112_R3x3_5;
  wire n113_R3x3_0;
  wire n114_R3x3_1;
  wire n115_R3x3_2;
  wire n116_R3x3_3;
  wire n117_R3x3_4;
  wire n118_R3x3_5;
  wire n119_R3x3_0;
  wire n120_R3x3_1;
  wire n121_R3x3_2;
  wire n122_R3x3_3;
  wire n123_R3x3_4;
  wire n124_R3x3_5;
  wire n125_R3x3_0;
  wire n126_R3x3_1;
  wire n127_R3x3_2;
  wire n128_R3x3_3;
  wire n129_R3x3_4;
  wire n130_R3x3_5;
  wire n131_R3x3_0;
  wire n132_R3x3_1;
  wire n133_R3x3_2;
  wire n134_R3x3_3;
  wire n135_R3x3_4;
  wire n136_R3x3_5;
  wire n137_R3x3_0;
  wire n138_R3x3_1;
  wire n139_R3x3_2;
  wire n140_R3x3_3;
  wire n141_R3x3_4;
  wire n142_R3x3_5;
  wire n143_R3x3_0;
  wire n144_R3x3_1;
  wire n145_R3x3_2;
  wire n146_R3x3_3;
  wire n147_R3x3_4;
  wire n148_R3x3_5;
  wire n149_R3x3_0;
  wire n150_R3x3_1;
  wire n151_R3x3_2;
  wire n152_R3x3_3;
  wire n153_R3x3_4;
  wire n154_R3x3_5;
  wire n155_R3x3_0;
  wire n156_R3x3_1;
  wire n157_R3x3_2;
  wire n158_R3x3_3;
  wire n159_R3x3_4;
  wire n160_R3x3_5;
  wire n161_R3x3_0;
  wire n162_R3x3_1;
  wire n163_R3x3_2;
  wire n164_R3x3_3;
  wire n165_R3x3_4;
  wire n166_R3x3_5;
  wire n167_R3x3_0;
  wire n168_R3x3_1;
  wire n169_R3x3_2;
  wire n170_R3x3_3;
  wire n171_R3x3_4;
  wire n172_R3x3_5;
  wire n173_C1o2g_0;
  wire n174_C1o2g_1;
  wire n175_C2o1g_0;
  wire n176_C2o1g_1;
  wire n177_C2o1g_0;
  wire n178_C2o1g_1;
  wire n179_C2o1g_0;
  wire n180_C2o1g_1;
  wire n181_C2o1g_0;
  wire n182_C2o1g_1;
  wire n183_C2o1g_0;
  wire n184_C2o1g_1;
  wire n185_C2o1g_0;
  wire n186_C2o1g_1;
  wire n187_C2o1g_0;
  wire n188_C2o1g_1;
  wire n189_C2o1g_0;
  wire n190_C2o1g_1;
  wire n191_C2o1g_0;
  wire n192_C2o1g_1;
  wire n193_C2o1g_0;
  wire n194_C2o1g_1;
  wire n195_C2o1g_0;
  wire n196_C2o1g_1;
  wire n197_C2o1g_0;
  wire n198_C2o1g_1;
  wire n199_C2o1g_0;
  wire n200_C2o1g_1;
  wire n201_C2o1g_0;
  wire n202_C2o1g_1;
  wire n203_C2o1g_0;
  wire n204_C2o1g_1;
  wire n205_C2o1g_0;
  wire n206_C2o1g_1;
  wire n207_C2o1g_0;
  wire n208_C2o1g_1;
  wire n209_C2o1g_0;
  wire n210_C2o1g_1;
  wire n211_C2o1g_0;
  wire n212_C2o1g_1;
  wire n213_C2o1g_0;
  wire n214_C2o1g_1;
  wire n215_C2o1g_0;
  wire n216_C2o1g_1;
  wire n217_C2o1g_0;
  wire n218_C2o1g_1;
  wire n219_C2o1g_0;
  wire n220_C2o1g_1;
  wire n221_C2o1g_0;
  wire n222_C2o1g_1;
  wire n223_C2o1g_0;
  wire n224_C2o1g_1;
  wire n225_C2o1g_0;
  wire n226_C2o1g_1;
  wire n227_C2o1g_0;
  wire n228_C2o1g_1;
  wire n229_C2o1g_0;
  wire n230_C2o1g_1;
  wire n231_C2o1g_0;
  wire n232_C2o1g_1;
  wire n233_C2o1g_0;
  wire n234_C2o1g_1;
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
  wire n265_C2o1g_0;
  wire n266_C2o1g_1;
  wire n267_C2o1g_0;
  wire n268_C2o1g_1;
  wire n269_C2o1g_0;
  wire n270_C2o1g_1;
  wire n271_C2o1g_0;
  wire n272_C2o1g_1;
  wire n273_C2o1g_0;
  wire n274_C2o1g_1;
  wire n275_C2o1g_0;
  wire n276_C2o1g_1;
  wire n277_C2o1g_0;
  wire n278_C2o1g_1;
  wire n279_C2o1g_0;
  wire n280_C2o1g_1;
  wire n281_C2o1g_0;
  wire n282_C2o1g_1;
  wire n283_C2o1g_0;
  wire n284_C2o1g_1;
  wire n285_C2o1g_0;
  wire n286_C2o1g_1;
  wire n287_C2o1g_0;
  wire n288_C2o1g_1;
  wire n289_C2o1g_0;
  wire n290_C2o1g_1;
  wire n291_C2o1g_0;
  wire n292_C2o1g_1;
  wire n293_C2o1g_0;
  wire n294_C2o1g_1;
  wire n295_C2o1g_0;
  wire n296_C2o1g_1;
  wire n297_C2o1g_0;
  wire n298_C2o1g_1;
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
  wire n349_C2o1g_0;
  wire n350_C2o1g_1;
  wire n351_C2o1g_0;
  wire n352_C2o1g_1;
  wire n353_C2o1g_0;
  wire n354_C2o1g_1;
  wire n355_C2o1g_0;
  wire n356_C2o1g_1;
  wire n357_C2o1g_0;
  wire n358_C2o1g_1;
  wire n359_C2o1g_0;
  wire n360_C2o1g_1;
  wire n361_C2o1g_0;
  wire n362_C2o1g_1;
  wire n363_C2o1g_0;
  wire n364_C2o1g_1;
  wire n365_C2o1g_0;
  wire n366_C2o1g_1;
  wire n367_C2o1g_0;
  wire n368_C2o1g_1;
  wire n369_C2o1g_0;
  wire n370_C2o1g_1;
  wire n371_C2o1g_0;
  wire n372_C2o1g_1;
  wire n373_C2o1g_0;
  wire n374_C2o1g_1;
  wire n375_C2o1g_0;
  wire n376_C2o1g_1;
  wire n377_C2o1g_0;
  wire n378_C2o1g_1;
  wire n379_C2o1g_0;
  wire n380_C2o1g_1;
  wire n381_C2o1g_0;
  wire n382_C2o1g_1;
  wire n383_C2o1g_0;
  wire n384_C2o1g_1;
  wire n385_C2o1g_0;
  wire n386_C2o1g_1;
  wire n387_C2o1g_0;
  wire n388_C2o1g_1;
  wire n389_C2o1g_0;
  wire n390_C2o1g_1;
  wire n391_C2o1g_0;
  wire n392_C2o1g_1;
  wire n393_C2o1g_0;
  wire n394_C2o1g_1;
  wire n395_C2o1g_0;
  wire n396_C2o1g_1;
  wire n397_C2o1g_0;
  wire n398_C2o1g_1;
  wire n399_C2o1g_0;
  wire n400_C2o1g_1;
  wire n401_C2o1g_0;
  wire n402_C2o1g_1;
  wire n403_C2o1g_0;
  wire n404_C2o1g_1;
  wire n405_C2o1g_0;
  wire n406_C2o1g_1;
  wire n407_C2o1g_0;
  wire n408_C2o1g_1;
  wire n409_C2o1g_0;
  wire n410_C2o1g_1;
  wire n411_C2o1g_0;
  wire n412_C2o1g_1;
  wire n413_C2o1g_0;
  wire n414_C2o1g_1;
  wire n415_C2o1g_0;
  wire n416_C2o1g_1;
  wire n417_C2o1g_0;
  wire n418_C2o1g_1;
  wire n419_C2o1g_0;
  wire n420_C2o1g_1;
  wire n421_C2o1g_0;
  wire n422_C2o1g_1;
  wire n423_C2o1g_0;
  wire n424_C2o1g_1;
  wire n425_C2o1g_0;
  wire n426_C2o1g_1;
  wire n427_C2o1g_0;
  wire n428_C2o1g_1;
  wire n429_C2o1g_0;
  wire n430_C2o1g_1;
  wire n431_C2o1g_0;
  wire n432_C2o1g_1;
  wire n433_C2o1g_0;
  wire n434_C2o1g_1;
  wire n435_C2o1g_0;
  wire n436_C2o1g_1;
  wire n437_C2o1g_0;
  wire n438_C2o1g_1;
  wire n439_C2o1g_0;
  wire n440_C2o1g_1;
  wire n441_C2o1g_0;
  wire n442_C2o1g_1;
  wire n443_C2o1g_0;
  wire n444_C2o1g_1;
  wire n445_ch1_21_p;
  wire n446_ch1_21_m;
  wire n447_ch1_22_p;
  wire n448_ch1_22_m;
  wire n449_ch1_23_p;
  wire n450_ch1_23_m;
  wire n451_ch1_24_p;
  wire n452_ch1_24_m;
  wire n453_ch1_25_p;
  wire n454_ch1_25_m;
  wire n455_ch1_26_p;
  wire n456_ch1_26_m;
  wire n457_ch1_27_p;
  wire n458_ch1_27_m;
  wire n459_ch1_28_p;
  wire n460_ch1_28_m;
  wire n461_ch1_29_p;
  wire n462_ch1_29_m;
  wire n463_ch1_30_p;
  wire n464_ch1_30_m;
  wire n465_ch1_31_p;
  wire n466_ch1_31_m;
  wire n467_ch1_32_p;
  wire n468_ch1_32_m;
  wire n469_ch1_33_p;
  wire n470_ch1_33_m;
  wire n471_ch1_34_p;
  wire n472_ch1_34_m;
  wire n473_ch1_35_p;
  wire n474_ch1_35_m;
  wire n475_ch1_36_p;
  wire n476_ch1_36_m;
  wire n477_ch1_37_p;
  wire n478_ch1_37_m;
  wire n513_ch1_10_p;
  wire n514_ch1_10_m;
  wire n515_ch1_11_p;
  wire n516_ch1_11_m;
  wire n517_ch1_12_p;
  wire n518_ch1_12_m;
  wire n519_ch1_13_p;
  wire n520_ch1_13_m;
  wire n521_ch1_14_p;
  wire n522_ch1_14_m;
  wire n523_ch1_15_p;
  wire n524_ch1_15_m;
  wire n525_ch1_16_p;
  wire n526_ch1_16_m;
  wire n527_ch1_17_p;
  wire n528_ch1_17_m;
  wire n529_ch1_18_p;
  wire n530_ch1_18_m;
  wire n531_ch1_19_p;
  wire n532_ch1_19_m;
  wire n533_ch1_20_p;
  wire n534_ch1_20_m;
  wire n535_ch1_21_p;
  wire n536_ch1_21_m;
  wire n537_ch1_22_p;
  wire n538_ch1_22_m;
  wire n539_ch1_23_p;
  wire n540_ch1_23_m;
  wire n541_ch1_24_p;
  wire n542_ch1_24_m;
  wire n543_ch1_25_p;
  wire n544_ch1_25_m;
  wire n545_ch1_26_p;
  wire n546_ch1_26_m;
  wire n547_ch1_27_p;
  wire n548_ch1_27_m;
  wire n549_ch1_28_p;
  wire n550_ch1_28_m;
  wire n551_ch1_29_p;
  wire n552_ch1_29_m;
  wire n553_ch1_30_p;
  wire n554_ch1_30_m;
  wire n597_ch1_13_p;
  wire n598_ch1_13_m;
  wire n599_ch1_14_p;
  wire n600_ch1_14_m;
  wire n601_ch1_15_p;
  wire n602_ch1_15_m;
  wire n603_ch1_16_p;
  wire n604_ch1_16_m;
  wire n605_ch1_17_p;
  wire n606_ch1_17_m;
  wire n607_ch1_18_p;
  wire n608_ch1_18_m;
  wire n609_ch1_19_p;
  wire n610_ch1_19_m;
  wire n611_ch1_20_p;
  wire n612_ch1_20_m;
  wire n613_ch1_21_p;
  wire n614_ch1_21_m;
  wire n615_ch1_22_p;
  wire n616_ch1_22_m;
  wire n617_ch1_23_p;
  wire n618_ch1_23_m;
  wire n619_ch1_24_p;
  wire n620_ch1_24_m;
  wire n621_ch1_25_p;
  wire n622_ch1_25_m;
  wire n623_ch1_26_p;
  wire n624_ch1_26_m;
  wire n625_ch1_27_p;
  wire n626_ch1_27_m;
  wire n627_ch1_28_p;
  wire n628_ch1_28_m;
  wire n629_ch1_29_p;
  wire n630_ch1_29_m;
  wire n631_ch1_30_p;
  wire n632_ch1_30_m;
  wire n633_ch1_31_p;
  wire n634_ch1_31_m;
  wire n635_ch1_32_p;
  wire n636_ch1_32_m;
  wire n637_ch1_33_p;
  wire n638_ch1_33_m;
  wire n681_ch1_15_p;
  wire n682_ch1_15_m;
  wire n683_ch1_16_p;
  wire n684_ch1_16_m;
  wire n685_ch1_17_p;
  wire n686_ch1_17_m;
  wire n687_ch1_18_p;
  wire n688_ch1_18_m;
  wire n689_ch1_19_p;
  wire n690_ch1_19_m;
  wire n691_ch1_20_p;
  wire n692_ch1_20_m;
  wire n693_ch1_21_p;
  wire n694_ch1_21_m;
  wire n695_ch1_22_p;
  wire n696_ch1_22_m;
  wire n697_ch1_23_p;
  wire n698_ch1_23_m;
  wire n699_ch1_24_p;
  wire n700_ch1_24_m;
  wire n701_ch1_25_p;
  wire n702_ch1_25_m;
  wire n703_ch1_26_p;
  wire n704_ch1_26_m;
  wire n705_ch1_27_p;
  wire n706_ch1_27_m;
  wire n707_ch1_28_p;
  wire n708_ch1_28_m;
  wire n709_ch1_29_p;
  wire n710_ch1_29_m;
  wire n711_ch1_30_p;
  wire n712_ch1_30_m;
  wire n713_ch1_31_p;
  wire n714_ch1_31_m;
  wire n715_ch1_32_p;
  wire n716_ch1_32_m;
  wire n717_ch1_33_p;
  wire n718_ch1_33_m;
  wire n719_ch1_34_p;
  wire n720_ch1_34_m;
  wire n721_ch1_35_p;
  wire n722_ch1_35_m;
  wire n765_ch1_20_p;
  wire n766_ch1_20_m;
  wire n767_ch1_21_p;
  wire n768_ch1_21_m;
  wire n769_ch1_22_p;
  wire n770_ch1_22_m;
  wire n771_ch1_23_p;
  wire n772_ch1_23_m;
  wire n773_ch1_24_p;
  wire n774_ch1_24_m;
  wire n775_ch1_25_p;
  wire n776_ch1_25_m;
  wire n777_ch1_26_p;
  wire n778_ch1_26_m;
  wire n779_ch1_27_p;
  wire n780_ch1_27_m;
  wire n781_ch1_28_p;
  wire n782_ch1_28_m;
  wire n783_ch1_29_p;
  wire n784_ch1_29_m;
  wire n785_ch1_30_p;
  wire n786_ch1_30_m;
  wire n787_ch1_31_p;
  wire n788_ch1_31_m;
  wire n789_ch1_32_p;
  wire n790_ch1_32_m;
  wire n791_ch1_33_p;
  wire n792_ch1_33_m;
  wire n793_ch1_34_p;
  wire n794_ch1_34_m;
  wire n795_ch1_35_p;
  wire n796_ch1_35_m;
  wire n797_ch1_36_p;
  wire n798_ch1_36_m;
  wire n799_ch1_37_p;
  wire n800_ch1_37_m;
  wire n801_ch1_38_p;
  wire n802_ch1_38_m;
  wire n803_ch1_39_p;
  wire n804_ch1_39_m;
  wire n805_ch1_40_p;
  wire n806_ch1_40_m;
  wire n849_C1o1g_0;
  wire n850_C1o1g_1;
  wire n851_C1o2g_0;
  wire n852_C1o2g_1;
  wire n853_C1o2g_0;
  wire n854_C1o2g_1;
  wire n855_C1o2g_0;
  wire n856_C1o2g_1;
  wire n857_C1o2g_0;
  wire n858_C1o2g_1;
  wire n859_C1o2g_0;
  wire n860_C1o2g_1;
  wire n861_C1o2g_0;
  wire n862_C1o2g_1;
  wire n863_C2o1g_0;
  wire n864_C2o1g_1;
  wire n865_C2o1g_0;
  wire n866_C2o1g_1;
  wire n867_C2o1g_0;
  wire n868_C2o1g_1;
  wire n869_C2o1g_0;
  wire n870_C2o1g_1;
  wire n871_C2o1g_0;
  wire n872_C2o1g_1;
  wire n873_C2o1g_0;
  wire n874_C2o1g_1;
  wire n875_C2o1g_0;
  wire n876_C2o1g_1;
  wire n877_C2o1g_0;
  wire n878_C2o1g_1;
  wire n879_C2o1g_0;
  wire n880_C2o1g_1;
  wire n881_C2o1g_0;
  wire n882_C2o1g_1;
  wire n883_C2o1g_0;
  wire n884_C2o1g_1;
  wire n885_C2o1g_0;
  wire n886_C2o1g_1;
  wire n887_C2o1g_0;
  wire n888_C2o1g_1;
  wire n889_C2o1g_0;
  wire n890_C2o1g_1;
  wire n891_C2o1g_0;
  wire n892_C2o1g_1;
  wire n893_C2o1g_0;
  wire n894_C2o1g_1;
  wire n895_C2o1g_0;
  wire n896_C2o1g_1;
  wire n897_C2o1g_0;
  wire n898_C2o1g_1;
  wire n899_C2o1g_0;
  wire n900_C2o1g_1;
  wire n901_C2o1g_0;
  wire n902_C2o1g_1;
  wire n903_C2o1g_0;
  wire n904_C2o1g_1;
  wire n905_C2o1g_0;
  wire n906_C2o1g_1;
  wire n907_C2o1g_0;
  wire n908_C2o1g_1;
  wire n909_C2o1g_0;
  wire n910_C2o1g_1;
  wire n911_C2o1g_0;
  wire n912_C2o1g_1;
  wire n913_C2o1g_0;
  wire n914_C2o1g_1;
  wire n915_C2o1g_0;
  wire n916_C2o1g_1;
  wire n917_ch2_10_p;
  wire n918_ch2_10_m;
  wire n919_ch2_11_p;
  wire n920_ch2_11_m;
  wire n921_ch2_12_p;
  wire n922_ch2_12_m;
  wire n923_ch2_13_p;
  wire n924_ch2_13_m;
  wire n925_ch2_14_p;
  wire n926_ch2_14_m;
  wire n927_ch2_15_p;
  wire n928_ch2_15_m;
  wire n929_ch2_16_p;
  wire n930_ch2_16_m;
  wire n931_ch2_17_p;
  wire n932_ch2_17_m;
  wire n933_ch2_18_p;
  wire n934_ch2_18_m;
  wire n935_ch2_19_p;
  wire n936_ch2_19_m;
  wire n937_ch2_20_p;
  wire n938_ch2_20_m;
  wire n939_ch2_21_p;
  wire n940_ch2_21_m;
  wire n941_ch2_22_p;
  wire n942_ch2_22_m;
  wire n943_ch2_23_p;
  wire n944_ch2_23_m;
  wire n945_ch2_24_p;
  wire n946_ch2_24_m;
  wire n947_ch2_25_p;
  wire n948_ch2_25_m;
  wire n949_ch2_26_p;
  wire n950_ch2_26_m;
  wire n951_ch2_27_p;
  wire n952_ch2_27_m;
  wire n953_ch2_28_p;
  wire n954_ch2_28_m;
  wire n955_ch2_29_p;
  wire n956_ch2_29_m;
  wire n957_ch2_30_p;
  wire n958_ch2_30_m;
  wire n959_ch2_31_p;
  wire n960_ch2_31_m;
  wire n961_ch2_32_p;
  wire n962_ch2_32_m;
  wire n963_ch2_33_p;
  wire n964_ch2_33_m;
  wire n965_ch2_34_p;
  wire n966_ch2_34_m;
  wire n967_ch2_35_p;
  wire n968_ch2_35_m;
  wire n969_ch2_36_p;
  wire n970_ch2_36_m;
  wire n971_ch2_37_p;
  wire n972_ch2_37_m;
  wire n973_ch2_38_p;
  wire n974_ch2_38_m;
  wire n975_ch2_39_p;
  wire n976_ch2_39_m;
  wire n977_ch2_40_p;
  wire n978_ch2_40_m;
  wire n979_ch2_41_p;
  wire n980_ch2_41_m;
  wire n981_ch2_42_p;
  wire n982_ch2_42_m;
  wire n1049_ch2_5_p;
  wire n1050_ch2_5_m;
  wire n1051_ch2_6_p;
  wire n1052_ch2_6_m;
  wire n1053_ch2_7_p;
  wire n1054_ch2_7_m;
  wire n1055_ch2_8_p;
  wire n1056_ch2_8_m;
  wire n1057_ch2_9_p;
  wire n1058_ch2_9_m;
  wire n1059_ch2_10_p;
  wire n1060_ch2_10_m;
  wire n1061_ch2_11_p;
  wire n1062_ch2_11_m;
  wire n1063_ch2_12_p;
  wire n1064_ch2_12_m;
  wire n1065_ch2_13_p;
  wire n1066_ch2_13_m;
  wire n1067_ch2_14_p;
  wire n1068_ch2_14_m;
  wire n1069_ch2_15_p;
  wire n1070_ch2_15_m;
  wire n1071_ch2_16_p;
  wire n1072_ch2_16_m;
  wire n1073_ch2_17_p;
  wire n1074_ch2_17_m;
  wire n1075_ch2_18_p;
  wire n1076_ch2_18_m;
  wire n1077_ch2_19_p;
  wire n1078_ch2_19_m;
  wire n1079_ch2_20_p;
  wire n1080_ch2_20_m;
  wire n1081_ch2_21_p;
  wire n1082_ch2_21_m;
  wire n1083_ch2_22_p;
  wire n1084_ch2_22_m;
  wire n1085_ch2_23_p;
  wire n1086_ch2_23_m;
  wire n1087_ch2_24_p;
  wire n1088_ch2_24_m;
  wire n1089_ch2_25_p;
  wire n1090_ch2_25_m;
  wire n1091_ch2_26_p;
  wire n1092_ch2_26_m;
  wire n1093_ch2_27_p;
  wire n1094_ch2_27_m;
  wire n1095_ch2_28_p;
  wire n1096_ch2_28_m;
  wire n1097_ch2_29_p;
  wire n1098_ch2_29_m;
  wire n1099_ch2_30_p;
  wire n1100_ch2_30_m;
  wire n1101_ch2_31_p;
  wire n1102_ch2_31_m;
  wire n1103_ch2_32_p;
  wire n1104_ch2_32_m;
  wire n1105_ch2_33_p;
  wire n1106_ch2_33_m;
  wire n1107_ch2_34_p;
  wire n1108_ch2_34_m;
  wire n1109_ch2_35_p;
  wire n1110_ch2_35_m;
  wire n1111_ch2_36_p;
  wire n1112_ch2_36_m;
  wire n1113_ch2_37_p;
  wire n1114_ch2_37_m;
  wire n1115_ch2_38_p;
  wire n1116_ch2_38_m;
  wire n1117_ch2_39_p;
  wire n1118_ch2_39_m;
  wire n1119_ch2_40_p;
  wire n1120_ch2_40_m;
  wire n1121_ch2_41_p;
  wire n1122_ch2_41_m;
  wire n1123_ch2_42_p;
  wire n1124_ch2_42_m;
  wire n1125_ch2_43_p;
  wire n1126_ch2_43_m;
  wire n1127_ch2_44_p;
  wire n1128_ch2_44_m;
  wire n1129_ch2_45_p;
  wire n1130_ch2_45_m;
  wire n1213_C0o3g_0;
  wire n1214_C0o3g_1;
  wire n1215_C2o1g_0;
  wire n1216_C2o1g_1;
  wire n1217_C2o1g_0;
  wire n1218_C2o1g_1;
  wire n1219_C2o1g_0;
  wire n1220_C2o1g_1;
  wire n1221_ch3_4_p;
  wire n1222_ch3_4_m;
  wire n1223_ch3_5_p;
  wire n1224_ch3_5_m;
  wire n1225_ch3_6_p;
  wire n1226_ch3_6_m;
  wire n1227_ch3_7_p;
  wire n1228_ch3_7_m;
  wire n1229_ch3_8_p;
  wire n1230_ch3_8_m;
  wire n1231_ch3_9_p;
  wire n1232_ch3_9_m;
  wire n1233_ch3_10_p;
  wire n1234_ch3_10_m;
  wire n1235_ch3_11_p;
  wire n1236_ch3_11_m;
  wire n1237_ch3_12_p;
  wire n1238_ch3_12_m;
  wire n1239_ch3_13_p;
  wire n1240_ch3_13_m;
  wire n1241_ch3_14_p;
  wire n1242_ch3_14_m;
  wire n1243_ch3_15_p;
  wire n1244_ch3_15_m;
  wire n1245_ch3_16_p;
  wire n1246_ch3_16_m;
  wire n1247_ch3_17_p;
  wire n1248_ch3_17_m;
  wire n1249_ch3_18_p;
  wire n1250_ch3_18_m;
  wire n1251_ch3_19_p;
  wire n1252_ch3_19_m;
  wire n1253_ch3_20_p;
  wire n1254_ch3_20_m;
  wire n1255_ch3_21_p;
  wire n1256_ch3_21_m;
  wire n1257_ch3_22_p;
  wire n1258_ch3_22_m;
  wire n1259_ch3_23_p;
  wire n1260_ch3_23_m;
  wire n1261_ch3_24_p;
  wire n1262_ch3_24_m;
  wire n1263_ch3_25_p;
  wire n1264_ch3_25_m;
  wire n1265_ch3_26_p;
  wire n1266_ch3_26_m;
  wire n1267_ch3_27_p;
  wire n1268_ch3_27_m;
  wire n1269_ch3_28_p;
  wire n1270_ch3_28_m;
  wire n1271_ch3_29_p;
  wire n1272_ch3_29_m;
  wire n1273_ch3_30_p;
  wire n1274_ch3_30_m;
  wire n1275_ch3_31_p;
  wire n1276_ch3_31_m;
  wire n1277_ch3_32_p;
  wire n1278_ch3_32_m;
  wire n1279_ch3_33_p;
  wire n1280_ch3_33_m;
  wire n1281_ch3_34_p;
  wire n1282_ch3_34_m;
  wire n1283_ch3_35_p;
  wire n1284_ch3_35_m;
  wire n1285_ch3_36_p;
  wire n1286_ch3_36_m;
  wire n1287_ch3_37_p;
  wire n1288_ch3_37_m;
  wire n1289_ch3_38_p;
  wire n1290_ch3_38_m;
  wire n1291_ch3_39_p;
  wire n1292_ch3_39_m;
  wire n1293_ch3_40_p;
  wire n1294_ch3_40_m;
  wire n1295_ch3_41_p;
  wire n1296_ch3_41_m;
  wire n1297_ch3_42_p;
  wire n1298_ch3_42_m;
  wire n1299_ch3_43_p;
  wire n1300_ch3_43_m;
  wire n1301_ch3_44_p;
  wire n1302_ch3_44_m;
  wire n1303_ch3_45_p;
  wire n1304_ch3_45_m;
  wire n1305_ch3_46_p;
  wire n1306_ch3_46_m;
  wire n1307_ch3_47_p;
  wire n1308_ch3_47_m;
  wire n479_sum1_21;
  wire n480_co1_21;
  wire n481_sum1_22;
  wire n482_co1_22;
  wire n483_sum1_23;
  wire n484_co1_23;
  wire n485_sum1_24;
  wire n486_co1_24;
  wire n487_sum1_25;
  wire n488_co1_25;
  wire n489_sum1_26;
  wire n490_co1_26;
  wire n491_sum1_27;
  wire n492_co1_27;
  wire n493_sum1_28;
  wire n494_co1_28;
  wire n495_sum1_29;
  wire n496_co1_29;
  wire n497_sum1_30;
  wire n498_co1_30;
  wire n499_sum1_31;
  wire n500_co1_31;
  wire n501_sum1_32;
  wire n502_co1_32;
  wire n503_sum1_33;
  wire n504_co1_33;
  wire n505_sum1_34;
  wire n506_co1_34;
  wire n507_sum1_35;
  wire n508_co1_35;
  wire n509_sum1_36;
  wire n510_co1_36;
  wire n511_sum1_37;
  wire n512_co1_37;
  wire n555_sum1_10;
  wire n556_co1_10;
  wire n557_sum1_11;
  wire n558_co1_11;
  wire n559_sum1_12;
  wire n560_co1_12;
  wire n561_sum1_13;
  wire n562_co1_13;
  wire n563_sum1_14;
  wire n564_co1_14;
  wire n565_sum1_15;
  wire n566_co1_15;
  wire n567_sum1_16;
  wire n568_co1_16;
  wire n569_sum1_17;
  wire n570_co1_17;
  wire n571_sum1_18;
  wire n572_co1_18;
  wire n573_sum1_19;
  wire n574_co1_19;
  wire n575_sum1_20;
  wire n576_co1_20;
  wire n577_sum1_21;
  wire n578_co1_21;
  wire n579_sum1_22;
  wire n580_co1_22;
  wire n581_sum1_23;
  wire n582_co1_23;
  wire n583_sum1_24;
  wire n584_co1_24;
  wire n585_sum1_25;
  wire n586_co1_25;
  wire n587_sum1_26;
  wire n588_co1_26;
  wire n589_sum1_27;
  wire n590_co1_27;
  wire n591_sum1_28;
  wire n592_co1_28;
  wire n593_sum1_29;
  wire n594_co1_29;
  wire n595_sum1_30;
  wire n596_co1_30;
  wire n639_sum1_13;
  wire n640_co1_13;
  wire n641_sum1_14;
  wire n642_co1_14;
  wire n643_sum1_15;
  wire n644_co1_15;
  wire n645_sum1_16;
  wire n646_co1_16;
  wire n647_sum1_17;
  wire n648_co1_17;
  wire n649_sum1_18;
  wire n650_co1_18;
  wire n651_sum1_19;
  wire n652_co1_19;
  wire n653_sum1_20;
  wire n654_co1_20;
  wire n655_sum1_21;
  wire n656_co1_21;
  wire n657_sum1_22;
  wire n658_co1_22;
  wire n659_sum1_23;
  wire n660_co1_23;
  wire n661_sum1_24;
  wire n662_co1_24;
  wire n663_sum1_25;
  wire n664_co1_25;
  wire n665_sum1_26;
  wire n666_co1_26;
  wire n667_sum1_27;
  wire n668_co1_27;
  wire n669_sum1_28;
  wire n670_co1_28;
  wire n671_sum1_29;
  wire n672_co1_29;
  wire n673_sum1_30;
  wire n674_co1_30;
  wire n675_sum1_31;
  wire n676_co1_31;
  wire n677_sum1_32;
  wire n678_co1_32;
  wire n679_sum1_33;
  wire n680_co1_33;
  wire n723_sum1_15;
  wire n724_co1_15;
  wire n725_sum1_16;
  wire n726_co1_16;
  wire n727_sum1_17;
  wire n728_co1_17;
  wire n729_sum1_18;
  wire n730_co1_18;
  wire n731_sum1_19;
  wire n732_co1_19;
  wire n733_sum1_20;
  wire n734_co1_20;
  wire n735_sum1_21;
  wire n736_co1_21;
  wire n737_sum1_22;
  wire n738_co1_22;
  wire n739_sum1_23;
  wire n740_co1_23;
  wire n741_sum1_24;
  wire n742_co1_24;
  wire n743_sum1_25;
  wire n744_co1_25;
  wire n745_sum1_26;
  wire n746_co1_26;
  wire n747_sum1_27;
  wire n748_co1_27;
  wire n749_sum1_28;
  wire n750_co1_28;
  wire n751_sum1_29;
  wire n752_co1_29;
  wire n753_sum1_30;
  wire n754_co1_30;
  wire n755_sum1_31;
  wire n756_co1_31;
  wire n757_sum1_32;
  wire n758_co1_32;
  wire n759_sum1_33;
  wire n760_co1_33;
  wire n761_sum1_34;
  wire n762_co1_34;
  wire n763_sum1_35;
  wire n764_co1_35;
  wire n807_sum1_20;
  wire n808_co1_20;
  wire n809_sum1_21;
  wire n810_co1_21;
  wire n811_sum1_22;
  wire n812_co1_22;
  wire n813_sum1_23;
  wire n814_co1_23;
  wire n815_sum1_24;
  wire n816_co1_24;
  wire n817_sum1_25;
  wire n818_co1_25;
  wire n819_sum1_26;
  wire n820_co1_26;
  wire n821_sum1_27;
  wire n822_co1_27;
  wire n823_sum1_28;
  wire n824_co1_28;
  wire n825_sum1_29;
  wire n826_co1_29;
  wire n827_sum1_30;
  wire n828_co1_30;
  wire n829_sum1_31;
  wire n830_co1_31;
  wire n831_sum1_32;
  wire n832_co1_32;
  wire n833_sum1_33;
  wire n834_co1_33;
  wire n835_sum1_34;
  wire n836_co1_34;
  wire n837_sum1_35;
  wire n838_co1_35;
  wire n839_sum1_36;
  wire n840_co1_36;
  wire n841_sum1_37;
  wire n842_co1_37;
  wire n843_sum1_38;
  wire n844_co1_38;
  wire n845_sum1_39;
  wire n846_co1_39;
  wire n847_sum1_40;
  wire n848_co1_40;
  wire n983_sum2_10;
  wire n984_co2_10;
  wire n985_sum2_11;
  wire n986_co2_11;
  wire n987_sum2_12;
  wire n988_co2_12;
  wire n989_sum2_13;
  wire n990_co2_13;
  wire n991_sum2_14;
  wire n992_co2_14;
  wire n993_sum2_15;
  wire n994_co2_15;
  wire n995_sum2_16;
  wire n996_co2_16;
  wire n997_sum2_17;
  wire n998_co2_17;
  wire n999_sum2_18;
  wire n1000_co2_18;
  wire n1001_sum2_19;
  wire n1002_co2_19;
  wire n1003_sum2_20;
  wire n1004_co2_20;
  wire n1005_sum2_21;
  wire n1006_co2_21;
  wire n1007_sum2_22;
  wire n1008_co2_22;
  wire n1009_sum2_23;
  wire n1010_co2_23;
  wire n1011_sum2_24;
  wire n1012_co2_24;
  wire n1013_sum2_25;
  wire n1014_co2_25;
  wire n1015_sum2_26;
  wire n1016_co2_26;
  wire n1017_sum2_27;
  wire n1018_co2_27;
  wire n1019_sum2_28;
  wire n1020_co2_28;
  wire n1021_sum2_29;
  wire n1022_co2_29;
  wire n1023_sum2_30;
  wire n1024_co2_30;
  wire n1025_sum2_31;
  wire n1026_co2_31;
  wire n1027_sum2_32;
  wire n1028_co2_32;
  wire n1029_sum2_33;
  wire n1030_co2_33;
  wire n1031_sum2_34;
  wire n1032_co2_34;
  wire n1033_sum2_35;
  wire n1034_co2_35;
  wire n1035_sum2_36;
  wire n1036_co2_36;
  wire n1037_sum2_37;
  wire n1038_co2_37;
  wire n1039_sum2_38;
  wire n1040_co2_38;
  wire n1041_sum2_39;
  wire n1042_co2_39;
  wire n1043_sum2_40;
  wire n1044_co2_40;
  wire n1045_sum2_41;
  wire n1046_co2_41;
  wire n1047_sum2_42;
  wire n1048_co2_42;
  wire n1131_sum2_5;
  wire n1132_co2_5;
  wire n1133_sum2_6;
  wire n1134_co2_6;
  wire n1135_sum2_7;
  wire n1136_co2_7;
  wire n1137_sum2_8;
  wire n1138_co2_8;
  wire n1139_sum2_9;
  wire n1140_co2_9;
  wire n1141_sum2_10;
  wire n1142_co2_10;
  wire n1143_sum2_11;
  wire n1144_co2_11;
  wire n1145_sum2_12;
  wire n1146_co2_12;
  wire n1147_sum2_13;
  wire n1148_co2_13;
  wire n1149_sum2_14;
  wire n1150_co2_14;
  wire n1151_sum2_15;
  wire n1152_co2_15;
  wire n1153_sum2_16;
  wire n1154_co2_16;
  wire n1155_sum2_17;
  wire n1156_co2_17;
  wire n1157_sum2_18;
  wire n1158_co2_18;
  wire n1159_sum2_19;
  wire n1160_co2_19;
  wire n1161_sum2_20;
  wire n1162_co2_20;
  wire n1163_sum2_21;
  wire n1164_co2_21;
  wire n1165_sum2_22;
  wire n1166_co2_22;
  wire n1167_sum2_23;
  wire n1168_co2_23;
  wire n1169_sum2_24;
  wire n1170_co2_24;
  wire n1171_sum2_25;
  wire n1172_co2_25;
  wire n1173_sum2_26;
  wire n1174_co2_26;
  wire n1175_sum2_27;
  wire n1176_co2_27;
  wire n1177_sum2_28;
  wire n1178_co2_28;
  wire n1179_sum2_29;
  wire n1180_co2_29;
  wire n1181_sum2_30;
  wire n1182_co2_30;
  wire n1183_sum2_31;
  wire n1184_co2_31;
  wire n1185_sum2_32;
  wire n1186_co2_32;
  wire n1187_sum2_33;
  wire n1188_co2_33;
  wire n1189_sum2_34;
  wire n1190_co2_34;
  wire n1191_sum2_35;
  wire n1192_co2_35;
  wire n1193_sum2_36;
  wire n1194_co2_36;
  wire n1195_sum2_37;
  wire n1196_co2_37;
  wire n1197_sum2_38;
  wire n1198_co2_38;
  wire n1199_sum2_39;
  wire n1200_co2_39;
  wire n1201_sum2_40;
  wire n1202_co2_40;
  wire n1203_sum2_41;
  wire n1204_co2_41;
  wire n1205_sum2_42;
  wire n1206_co2_42;
  wire n1207_sum2_43;
  wire n1208_co2_43;
  wire n1209_sum2_44;
  wire n1210_co2_44;
  wire n1211_sum2_45;
  wire n1212_co2_45;
  wire n1309_sum3_4;
  wire n1310_co3_4;
  wire n1311_sum3_5;
  wire n1312_co3_5;
  wire n1313_sum3_6;
  wire n1314_co3_6;
  wire n1315_sum3_7;
  wire n1316_co3_7;
  wire n1317_sum3_8;
  wire n1318_co3_8;
  wire n1319_sum3_9;
  wire n1320_co3_9;
  wire n1321_sum3_10;
  wire n1322_co3_10;
  wire n1323_sum3_11;
  wire n1324_co3_11;
  wire n1325_sum3_12;
  wire n1326_co3_12;
  wire n1327_sum3_13;
  wire n1328_co3_13;
  wire n1329_sum3_14;
  wire n1330_co3_14;
  wire n1331_sum3_15;
  wire n1332_co3_15;
  wire n1333_sum3_16;
  wire n1334_co3_16;
  wire n1335_sum3_17;
  wire n1336_co3_17;
  wire n1337_sum3_18;
  wire n1338_co3_18;
  wire n1339_sum3_19;
  wire n1340_co3_19;
  wire n1341_sum3_20;
  wire n1342_co3_20;
  wire n1343_sum3_21;
  wire n1344_co3_21;
  wire n1345_sum3_22;
  wire n1346_co3_22;
  wire n1347_sum3_23;
  wire n1348_co3_23;
  wire n1349_sum3_24;
  wire n1350_co3_24;
  wire n1351_sum3_25;
  wire n1352_co3_25;
  wire n1353_sum3_26;
  wire n1354_co3_26;
  wire n1355_sum3_27;
  wire n1356_co3_27;
  wire n1357_sum3_28;
  wire n1358_co3_28;
  wire n1359_sum3_29;
  wire n1360_co3_29;
  wire n1361_sum3_30;
  wire n1362_co3_30;
  wire n1363_sum3_31;
  wire n1364_co3_31;
  wire n1365_sum3_32;
  wire n1366_co3_32;
  wire n1367_sum3_33;
  wire n1368_co3_33;
  wire n1369_sum3_34;
  wire n1370_co3_34;
  wire n1371_sum3_35;
  wire n1372_co3_35;
  wire n1373_sum3_36;
  wire n1374_co3_36;
  wire n1375_sum3_37;
  wire n1376_co3_37;
  wire n1377_sum3_38;
  wire n1378_co3_38;
  wire n1379_sum3_39;
  wire n1380_co3_39;
  wire n1381_sum3_40;
  wire n1382_co3_40;
  wire n1383_sum3_41;
  wire n1384_co3_41;
  wire n1385_sum3_42;
  wire n1386_co3_42;
  wire n1387_sum3_43;
  wire n1388_co3_43;
  wire n1389_sum3_44;
  wire n1390_co3_44;
  wire n1391_sum3_45;
  wire n1392_co3_45;
  wire n1393_sum3_46;
  wire n1394_co3_46;
  wire n1395_sum3_47;
  wire n1396_co3_47;
  (* RLOC = "X0Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[3]), .I1(b[9]), .I2(b[10]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[0]), .I1(a[1]), .I2(b[14]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n5_R2x1_0), .O5(n6_R2x1_1),
    .I0(a[5]), .I1(a[6]), .I2(b[11]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u3 (.O6(n7_R2x1_0), .O5(n8_R2x1_1),
    .I0(a[7]), .I1(a[8]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u4 (.O6(n9_R2x1_0), .O5(n10_R2x1_1),
    .I0(a[22]), .I1(a[23]), .I2(b[23]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u5 (.O6(n11_R2x2_0), .O5(n12_R2x2_1),
    .I0(a[10]), .I1(a[11]), .I2(b[18]), .I3(b[19]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u6 (.O6(n13_R2x2_2), .O5(n14_R2x2_3),
    .I0(a[10]), .I1(a[11]), .I2(b[18]), .I3(b[19]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u7 (.O6(n15_R2x2_0), .O5(n16_R2x2_1),
    .I0(a[14]), .I1(a[15]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u8 (.O6(n17_R2x2_2), .O5(n18_R2x2_3),
    .I0(a[14]), .I1(a[15]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n19_R2x2_0), .O5(n20_R2x2_1),
    .I0(a[22]), .I1(a[23]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h4C004C0080008000)) u10 (.O6(n21_R2x2_2), .O5(n22_R2x2_3),
    .I0(a[22]), .I1(a[23]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u11 (.O6(n23_R2x3_0), .O5(n24_R2x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[19]), .I3(b[20]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u12 (.O6(n25_R2x3_2), .O5(n26_R2x3_3),
    .I0(a[6]), .I1(a[7]), .I2(b[19]), .I3(b[20]), .I4(b[21]), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u13 (.O(n27_R2x3_4),
    .I0(a[6]), .I1(a[7]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X4Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u14 (.O6(n28_R3x2_0), .O5(n29_R3x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u15 (.O6(n30_R3x2_2), .O5(n31_R3x2_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[12]), .I4(b[13]), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u16 (.O(n32_R3x2_4),
    .I0(a[1]), .I1(a[2]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u17 (.O6(n33_R3x2_0), .O5(n34_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[22]), .I3(b[23]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u18 (.O6(n35_R3x2_2), .O5(n36_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[22]), .I4(b[23]), .I5(1'b1));
  (* RLOC = "X6Y10", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u19 (.O(n37_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[22]), .I3(b[23]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X6Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u20 (.O6(n38_R3x2_0), .O5(n39_R3x2_1),
    .I0(a[10]), .I1(a[11]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u21 (.O6(n40_R3x2_2), .O5(n41_R3x2_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[20]), .I4(b[21]), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u22 (.O(n42_R3x2_4),
    .I0(a[11]), .I1(a[12]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u23 (.O6(n43_R3x2_0), .O5(n44_R3x2_1),
    .I0(a[11]), .I1(a[12]), .I2(b[16]), .I3(b[17]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u24 (.O6(n45_R3x2_2), .O5(n46_R3x2_3),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[16]), .I4(b[17]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u25 (.O(n47_R3x2_4),
    .I0(a[12]), .I1(a[13]), .I2(b[16]), .I3(b[17]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u26 (.O6(n48_R3x2_0), .O5(n49_R3x2_1),
    .I0(a[17]), .I1(a[18]), .I2(b[15]), .I3(b[16]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u27 (.O6(n50_R3x2_2), .O5(n51_R3x2_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[15]), .I4(b[16]), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u28 (.O(n52_R3x2_4),
    .I0(a[18]), .I1(a[19]), .I2(b[15]), .I3(b[16]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u29 (.O6(n53_R3x3_0), .O5(n54_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u30 (.O(n55_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u31 (.O(n56_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u32 (.O(n57_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u33 (.O(n58_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u34 (.O6(n59_R3x3_0), .O5(n60_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[18]), .I3(b[19]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u35 (.O(n61_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X1Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u36 (.O(n62_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u37 (.O(n63_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u38 (.O(n64_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X1Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u39 (.O6(n65_R3x3_0), .O5(n66_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u40 (.O(n67_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u41 (.O(n68_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u42 (.O(n69_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u43 (.O(n70_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[5]), .I4(b[6]), .I5(b[7]));
  (* RLOC = "X2Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u44 (.O6(n71_R3x3_0), .O5(n72_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[21]), .I3(b[22]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u45 (.O(n73_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u46 (.O(n74_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u47 (.O(n75_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X2Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u48 (.O(n76_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u49 (.O6(n77_R3x3_0), .O5(n78_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u50 (.O(n79_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u51 (.O(n80_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X3Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u52 (.O(n81_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u53 (.O(n82_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u54 (.O6(n83_R3x3_0), .O5(n84_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u55 (.O(n85_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X3Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u56 (.O(n86_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X4Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u57 (.O(n87_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X4Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u58 (.O(n88_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X4Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u59 (.O6(n89_R3x3_0), .O5(n90_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u60 (.O(n91_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u61 (.O(n92_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u62 (.O(n93_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u63 (.O(n94_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u64 (.O6(n95_R3x3_0), .O5(n96_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u65 (.O(n97_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X8Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u66 (.O(n98_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X8Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u67 (.O(n99_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X8Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u68 (.O(n100_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X8Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u69 (.O6(n101_R3x3_0), .O5(n102_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u70 (.O(n103_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X8Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u71 (.O(n104_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X8Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u72 (.O(n105_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X8Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u73 (.O(n106_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X8Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u74 (.O6(n107_R3x3_0), .O5(n108_R3x3_1),
    .I0(a[11]), .I1(a[12]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u75 (.O(n109_R3x3_2),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X8Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u76 (.O(n110_R3x3_3),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X8Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u77 (.O(n111_R3x3_4),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X8Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u78 (.O(n112_R3x3_5),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X8Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u79 (.O6(n113_R3x3_0), .O5(n114_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u80 (.O(n115_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X8Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u81 (.O(n116_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X8Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u82 (.O(n117_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X8Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u83 (.O(n118_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X8Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u84 (.O6(n119_R3x3_0), .O5(n120_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u85 (.O(n121_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X8Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u86 (.O(n122_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X8Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u87 (.O(n123_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X8Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u88 (.O(n124_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X8Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u89 (.O6(n125_R3x3_0), .O5(n126_R3x3_1),
    .I0(a[14]), .I1(a[15]), .I2(b[21]), .I3(b[22]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u90 (.O(n127_R3x3_2),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X8Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u91 (.O(n128_R3x3_3),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X8Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u92 (.O(n129_R3x3_4),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X8Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u93 (.O(n130_R3x3_5),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[21]), .I4(b[22]), .I5(b[23]));
  (* RLOC = "X8Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u94 (.O6(n131_R3x3_0), .O5(n132_R3x3_1),
    .I0(a[15]), .I1(a[16]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u95 (.O(n133_R3x3_2),
    .I0(a[15]), .I1(a[16]), .I2(a[17]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X8Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u96 (.O(n134_R3x3_3),
    .I0(a[15]), .I1(a[16]), .I2(a[17]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u97 (.O(n135_R3x3_4),
    .I0(a[15]), .I1(a[16]), .I2(a[17]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u98 (.O(n136_R3x3_5),
    .I0(a[15]), .I1(a[16]), .I2(a[17]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u99 (.O6(n137_R3x3_0), .O5(n138_R3x3_1),
    .I0(a[16]), .I1(a[17]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u100 (.O(n139_R3x3_2),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X9Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u101 (.O(n140_R3x3_3),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X9Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u102 (.O(n141_R3x3_4),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X9Y1", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u103 (.O(n142_R3x3_5),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X9Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u104 (.O6(n143_R3x3_0), .O5(n144_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u105 (.O(n145_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X9Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u106 (.O(n146_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X9Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u107 (.O(n147_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X9Y2", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u108 (.O(n148_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X9Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u109 (.O6(n149_R3x3_0), .O5(n150_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u110 (.O(n151_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X9Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u111 (.O(n152_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X9Y3", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u112 (.O(n153_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X9Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u113 (.O(n154_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X9Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u114 (.O6(n155_R3x3_0), .O5(n156_R3x3_1),
    .I0(a[18]), .I1(a[19]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u115 (.O(n157_R3x3_2),
    .I0(a[18]), .I1(a[19]), .I2(a[20]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y4", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u116 (.O(n158_R3x3_3),
    .I0(a[18]), .I1(a[19]), .I2(a[20]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u117 (.O(n159_R3x3_4),
    .I0(a[18]), .I1(a[19]), .I2(a[20]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u118 (.O(n160_R3x3_5),
    .I0(a[18]), .I1(a[19]), .I2(a[20]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X9Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u119 (.O6(n161_R3x3_0), .O5(n162_R3x3_1),
    .I0(a[19]), .I1(a[20]), .I2(b[19]), .I3(b[20]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u120 (.O(n163_R3x3_2),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X9Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u121 (.O(n164_R3x3_3),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X9Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u122 (.O(n165_R3x3_4),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X9Y6", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u123 (.O(n166_R3x3_5),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X9Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u124 (.O6(n167_R3x3_0), .O5(n168_R3x3_1),
    .I0(a[20]), .I1(a[21]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u125 (.O(n169_R3x3_2),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X9Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u126 (.O(n170_R3x3_3),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X9Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u127 (.O(n171_R3x3_4),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X9Y7", U_SET = "sff_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u128 (.O(n172_R3x3_5),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X10Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u129 (.O6(n173_C1o2g_0), .O5(n174_C1o2g_1),
    .I0(a[19]), .I1(b[23]), .I2(n19_R2x2_0), .I3(n165_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u130 (.O6(n175_C2o1g_0), .O5(n176_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n56_R3x3_3), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u131 (.O6(n177_C2o1g_0), .O5(n178_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n57_R3x3_4), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u132 (.O6(n179_C2o1g_0), .O5(n180_C2o1g_1),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n58_R3x3_5), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u133 (.O6(n181_C2o1g_0), .O5(n182_C2o1g_1),
    .I0(a[0]), .I1(b[6]), .I2(a[2]), .I3(b[4]), .I4(n65_R3x3_0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u134 (.O6(n183_C2o1g_0), .O5(n184_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[3]), .I3(b[4]), .I4(n66_R3x3_1), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u135 (.O6(n185_C2o1g_0), .O5(n186_C2o1g_1),
    .I0(a[0]), .I1(b[8]), .I2(a[4]), .I3(b[4]), .I4(n67_R3x3_2), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u136 (.O6(n187_C2o1g_0), .O5(n188_C2o1g_1),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n68_R3x3_3), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u137 (.O6(n189_C2o1g_0), .O5(n190_C2o1g_1),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n7_R2x1_0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u138 (.O6(n191_C2o1g_0), .O5(n192_C2o1g_1),
    .I0(a[2]), .I1(b[8]), .I2(a[4]), .I3(b[6]), .I4(n69_R3x3_4), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u139 (.O6(n193_C2o1g_0), .O5(n194_C2o1g_1),
    .I0(a[5]), .I1(b[5]), .I2(a[8]), .I3(b[2]), .I4(n89_R3x3_0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u140 (.O6(n195_C2o1g_0), .O5(n196_C2o1g_1),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n8_R2x1_1), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u141 (.O6(n197_C2o1g_0), .O5(n198_C2o1g_1),
    .I0(a[2]), .I1(b[9]), .I2(a[3]), .I3(b[8]), .I4(n70_R3x3_5), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u142 (.O6(n199_C2o1g_0), .O5(n200_C2o1g_1),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n90_R3x3_1), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u143 (.O6(n201_C2o1g_0), .O5(n202_C2o1g_1),
    .I0(a[1]), .I1(b[11]), .I2(a[2]), .I3(b[10]), .I4(n1_R1x2_0), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u144 (.O6(n203_C2o1g_0), .O5(n204_C2o1g_1),
    .I0(a[4]), .I1(b[8]), .I2(a[5]), .I3(b[7]), .I4(n28_R3x2_0), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u145 (.O6(n205_C2o1g_0), .O5(n206_C2o1g_1),
    .I0(a[9]), .I1(b[3]), .I2(a[10]), .I3(b[2]), .I4(n91_R3x3_2), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u146 (.O6(n207_C2o1g_0), .O5(n208_C2o1g_1),
    .I0(a[2]), .I1(b[11]), .I2(a[4]), .I3(b[9]), .I4(n2_R1x2_1), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u147 (.O6(n209_C2o1g_0), .O5(n210_C2o1g_1),
    .I0(a[5]), .I1(b[8]), .I2(a[6]), .I3(b[7]), .I4(n29_R3x2_1), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u148 (.O6(n211_C2o1g_0), .O5(n212_C2o1g_1),
    .I0(a[9]), .I1(b[4]), .I2(a[10]), .I3(b[3]), .I4(n92_R3x3_3), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n213_C2o1g_0), .O5(n214_C2o1g_1),
    .I0(a[11]), .I1(b[2]), .I2(a[13]), .I3(b[0]), .I4(n113_R3x3_0), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n215_C2o1g_0), .O5(n216_C2o1g_1),
    .I0(a[3]), .I1(b[11]), .I2(a[4]), .I3(b[10]), .I4(n3_R2x1_0), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u151 (.O6(n217_C2o1g_0), .O5(n218_C2o1g_1),
    .I0(a[5]), .I1(b[9]), .I2(a[7]), .I3(b[7]), .I4(n30_R3x2_2), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u152 (.O6(n219_C2o1g_0), .O5(n220_C2o1g_1),
    .I0(a[9]), .I1(b[5]), .I2(a[10]), .I3(b[4]), .I4(n93_R3x3_4), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u153 (.O6(n221_C2o1g_0), .O5(n222_C2o1g_1),
    .I0(a[11]), .I1(b[3]), .I2(a[14]), .I3(b[0]), .I4(n95_R3x3_0), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u154 (.O6(n223_C2o1g_0), .O5(n224_C2o1g_1),
    .I0(a[0]), .I1(b[15]), .I2(a[3]), .I3(b[12]), .I4(n4_R2x1_1), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u155 (.O6(n225_C2o1g_0), .O5(n226_C2o1g_1),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n31_R3x2_3), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u156 (.O6(n227_C2o1g_0), .O5(n228_C2o1g_1),
    .I0(a[0]), .I1(b[16]), .I2(a[1]), .I3(b[15]), .I4(n5_R2x1_0), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u157 (.O6(n229_C2o1g_0), .O5(n230_C2o1g_1),
    .I0(a[3]), .I1(b[13]), .I2(a[4]), .I3(b[12]), .I4(n32_R3x2_4), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u158 (.O6(n231_C2o1g_0), .O5(n232_C2o1g_1),
    .I0(a[9]), .I1(b[7]), .I2(a[10]), .I3(b[6]), .I4(n77_R3x3_0), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u159 (.O6(n233_C2o1g_0), .O5(n234_C2o1g_1),
    .I0(a[15]), .I1(b[1]), .I2(a[16]), .I3(b[0]), .I4(n97_R3x3_2), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u160 (.O6(n235_C2o1g_0), .O5(n236_C2o1g_1),
    .I0(a[0]), .I1(b[17]), .I2(a[1]), .I3(b[16]), .I4(n6_R2x1_1), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u161 (.O6(n237_C2o1g_0), .O5(n238_C2o1g_1),
    .I0(a[4]), .I1(b[13]), .I2(a[5]), .I3(b[12]), .I4(n78_R3x3_1), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u162 (.O6(n239_C2o1g_0), .O5(n240_C2o1g_1),
    .I0(a[9]), .I1(b[8]), .I2(a[10]), .I3(b[7]), .I4(n98_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u163 (.O6(n241_C2o1g_0), .O5(n242_C2o1g_1),
    .I0(a[15]), .I1(b[2]), .I2(a[16]), .I3(b[1]), .I4(n109_R3x3_2), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u164 (.O6(n243_C2o1g_0), .O5(n244_C2o1g_1),
    .I0(a[1]), .I1(b[17]), .I2(a[5]), .I3(b[13]), .I4(n59_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u165 (.O6(n245_C2o1g_0), .O5(n246_C2o1g_1),
    .I0(a[6]), .I1(b[12]), .I2(a[7]), .I3(b[11]), .I4(n79_R3x3_2), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u166 (.O6(n247_C2o1g_0), .O5(n248_C2o1g_1),
    .I0(a[9]), .I1(b[9]), .I2(a[10]), .I3(b[8]), .I4(n99_R3x3_4), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u167 (.O6(n249_C2o1g_0), .O5(n250_C2o1g_1),
    .I0(a[11]), .I1(b[7]), .I2(a[14]), .I3(b[4]), .I4(n110_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u168 (.O6(n251_C2o1g_0), .O5(n252_C2o1g_1),
    .I0(a[2]), .I1(b[17]), .I2(a[6]), .I3(b[13]), .I4(n60_R3x3_1), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u169 (.O6(n253_C2o1g_0), .O5(n254_C2o1g_1),
    .I0(a[7]), .I1(b[12]), .I2(a[8]), .I3(b[11]), .I4(n80_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u170 (.O6(n255_C2o1g_0), .O5(n256_C2o1g_1),
    .I0(a[9]), .I1(b[10]), .I2(a[10]), .I3(b[9]), .I4(n83_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u171 (.O6(n257_C2o1g_0), .O5(n258_C2o1g_1),
    .I0(a[11]), .I1(b[8]), .I2(a[12]), .I3(b[7]), .I4(n100_R3x3_5), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u172 (.O6(n259_C2o1g_0), .O5(n260_C2o1g_1),
    .I0(a[14]), .I1(b[5]), .I2(a[15]), .I3(b[4]), .I4(n111_R3x3_4), .I5(1'b1));
  (* RLOC = "X11Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u173 (.O6(n261_C2o1g_0), .O5(n262_C2o1g_1),
    .I0(a[3]), .I1(b[17]), .I2(a[7]), .I3(b[13]), .I4(n61_R3x3_2), .I5(1'b1));
  (* RLOC = "X11Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u174 (.O6(n263_C2o1g_0), .O5(n264_C2o1g_1),
    .I0(a[8]), .I1(b[12]), .I2(a[9]), .I3(b[11]), .I4(n81_R3x3_4), .I5(1'b1));
  (* RLOC = "X11Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u175 (.O6(n265_C2o1g_0), .O5(n266_C2o1g_1),
    .I0(a[10]), .I1(b[10]), .I2(a[11]), .I3(b[9]), .I4(n84_R3x3_1), .I5(1'b1));
  (* RLOC = "X11Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u176 (.O6(n267_C2o1g_0), .O5(n268_C2o1g_1),
    .I0(a[12]), .I1(b[8]), .I2(a[13]), .I3(b[7]), .I4(n112_R3x3_5), .I5(1'b1));
  (* RLOC = "X11Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u177 (.O6(n269_C2o1g_0), .O5(n270_C2o1g_1),
    .I0(a[14]), .I1(b[6]), .I2(a[15]), .I3(b[5]), .I4(n146_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u178 (.O6(n271_C2o1g_0), .O5(n272_C2o1g_1),
    .I0(a[16]), .I1(b[4]), .I2(a[20]), .I3(b[0]), .I4(n149_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u179 (.O6(n273_C2o1g_0), .O5(n274_C2o1g_1),
    .I0(a[0]), .I1(b[21]), .I2(a[3]), .I3(b[18]), .I4(n62_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u180 (.O6(n275_C2o1g_0), .O5(n276_C2o1g_1),
    .I0(a[4]), .I1(b[17]), .I2(a[8]), .I3(b[13]), .I4(n82_R3x3_5), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u181 (.O6(n277_C2o1g_0), .O5(n278_C2o1g_1),
    .I0(a[10]), .I1(b[11]), .I2(a[11]), .I3(b[10]), .I4(n85_R3x3_2), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u182 (.O6(n279_C2o1g_0), .O5(n280_C2o1g_1),
    .I0(a[12]), .I1(b[9]), .I2(a[13]), .I3(b[8]), .I4(n101_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u183 (.O6(n281_C2o1g_0), .O5(n282_C2o1g_1),
    .I0(a[14]), .I1(b[7]), .I2(a[16]), .I3(b[5]), .I4(n131_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u184 (.O6(n283_C2o1g_0), .O5(n284_C2o1g_1),
    .I0(a[20]), .I1(b[1]), .I2(a[21]), .I3(b[0]), .I4(n147_R3x3_4), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u185 (.O6(n285_C2o1g_0), .O5(n286_C2o1g_1),
    .I0(a[0]), .I1(b[22]), .I2(a[3]), .I3(b[19]), .I4(n63_R3x3_4), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u186 (.O6(n287_C2o1g_0), .O5(n288_C2o1g_1),
    .I0(a[4]), .I1(b[18]), .I2(a[5]), .I3(b[17]), .I4(n71_R3x3_0), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u187 (.O6(n289_C2o1g_0), .O5(n290_C2o1g_1),
    .I0(a[8]), .I1(b[14]), .I2(a[11]), .I3(b[11]), .I4(n86_R3x3_3), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u188 (.O6(n291_C2o1g_0), .O5(n292_C2o1g_1),
    .I0(a[12]), .I1(b[10]), .I2(a[13]), .I3(b[9]), .I4(n102_R3x3_1), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u189 (.O6(n293_C2o1g_0), .O5(n294_C2o1g_1),
    .I0(a[14]), .I1(b[8]), .I2(a[20]), .I3(b[2]), .I4(n132_R3x3_1), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u190 (.O6(n295_C2o1g_0), .O5(n296_C2o1g_1),
    .I0(a[21]), .I1(b[1]), .I2(a[22]), .I3(b[0]), .I4(n148_R3x3_5), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u191 (.O6(n297_C2o1g_0), .O5(n298_C2o1g_1),
    .I0(a[0]), .I1(b[23]), .I2(a[3]), .I3(b[20]), .I4(n64_R3x3_5), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u192 (.O6(n299_C2o1g_0), .O5(n300_C2o1g_1),
    .I0(a[4]), .I1(b[19]), .I2(a[5]), .I3(b[18]), .I4(n72_R3x3_1), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u193 (.O6(n301_C2o1g_0), .O5(n302_C2o1g_1),
    .I0(a[6]), .I1(b[17]), .I2(a[8]), .I3(b[15]), .I4(n87_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u194 (.O6(n303_C2o1g_0), .O5(n304_C2o1g_1),
    .I0(a[12]), .I1(b[11]), .I2(a[14]), .I3(b[9]), .I4(n103_R3x3_2), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u195 (.O6(n305_C2o1g_0), .O5(n306_C2o1g_1),
    .I0(a[20]), .I1(b[3]), .I2(a[21]), .I3(b[2]), .I4(n119_R3x3_0), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u196 (.O6(n307_C2o1g_0), .O5(n308_C2o1g_1),
    .I0(a[22]), .I1(b[1]), .I2(a[23]), .I3(b[0]), .I4(n133_R3x3_2), .I5(1'b1));
  (* RLOC = "X12Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u197 (.O6(n309_C2o1g_0), .O5(n310_C2o1g_1),
    .I0(a[4]), .I1(b[20]), .I2(a[5]), .I3(b[19]), .I4(n73_R3x3_2), .I5(1'b1));
  (* RLOC = "X12Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u198 (.O6(n311_C2o1g_0), .O5(n312_C2o1g_1),
    .I0(a[6]), .I1(b[18]), .I2(a[7]), .I3(b[17]), .I4(n88_R3x3_5), .I5(1'b1));
  (* RLOC = "X12Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u199 (.O6(n313_C2o1g_0), .O5(n314_C2o1g_1),
    .I0(a[8]), .I1(b[16]), .I2(a[9]), .I3(b[15]), .I4(n104_R3x3_3), .I5(1'b1));
  (* RLOC = "X12Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u200 (.O6(n315_C2o1g_0), .O5(n316_C2o1g_1),
    .I0(a[12]), .I1(b[12]), .I2(a[15]), .I3(b[9]), .I4(n120_R3x3_1), .I5(1'b1));
  (* RLOC = "X12Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u201 (.O6(n317_C2o1g_0), .O5(n318_C2o1g_1),
    .I0(a[20]), .I1(b[4]), .I2(a[21]), .I3(b[3]), .I4(n134_R3x3_3), .I5(1'b1));
  (* RLOC = "X12Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u202 (.O6(n319_C2o1g_0), .O5(n320_C2o1g_1),
    .I0(a[22]), .I1(b[2]), .I2(a[23]), .I3(b[1]), .I4(n153_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u203 (.O6(n321_C2o1g_0), .O5(n322_C2o1g_1),
    .I0(a[4]), .I1(b[21]), .I2(a[5]), .I3(b[20]), .I4(n23_R2x3_0), .I5(1'b1));
  (* RLOC = "X12Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u204 (.O6(n323_C2o1g_0), .O5(n324_C2o1g_1),
    .I0(a[7]), .I1(b[18]), .I2(a[8]), .I3(b[17]), .I4(n74_R3x3_3), .I5(1'b1));
  (* RLOC = "X12Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u205 (.O6(n325_C2o1g_0), .O5(n326_C2o1g_1),
    .I0(a[9]), .I1(b[16]), .I2(a[10]), .I3(b[15]), .I4(n105_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u206 (.O6(n327_C2o1g_0), .O5(n328_C2o1g_1),
    .I0(a[12]), .I1(b[13]), .I2(a[16]), .I3(b[9]), .I4(n121_R3x3_2), .I5(1'b1));
  (* RLOC = "X12Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u207 (.O6(n329_C2o1g_0), .O5(n330_C2o1g_1),
    .I0(a[20]), .I1(b[5]), .I2(a[21]), .I3(b[4]), .I4(n135_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u208 (.O6(n331_C2o1g_0), .O5(n332_C2o1g_1),
    .I0(a[22]), .I1(b[3]), .I2(a[23]), .I3(b[2]), .I4(n154_R3x3_5), .I5(1'b1));
  (* RLOC = "X12Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u209 (.O6(n333_C2o1g_0), .O5(n334_C2o1g_1),
    .I0(a[4]), .I1(b[22]), .I2(a[5]), .I3(b[21]), .I4(n24_R2x3_1), .I5(1'b1));
  (* RLOC = "X12Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u210 (.O6(n335_C2o1g_0), .O5(n336_C2o1g_1),
    .I0(a[8]), .I1(b[18]), .I2(a[9]), .I3(b[17]), .I4(n75_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u211 (.O6(n337_C2o1g_0), .O5(n338_C2o1g_1),
    .I0(a[10]), .I1(b[16]), .I2(a[11]), .I3(b[15]), .I4(n106_R3x3_5), .I5(1'b1));
  (* RLOC = "X12Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u212 (.O6(n339_C2o1g_0), .O5(n340_C2o1g_1),
    .I0(a[12]), .I1(b[14]), .I2(a[13]), .I3(b[13]), .I4(n122_R3x3_3), .I5(1'b1));
  (* RLOC = "X12Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u213 (.O6(n341_C2o1g_0), .O5(n342_C2o1g_1),
    .I0(a[17]), .I1(b[9]), .I2(a[21]), .I3(b[5]), .I4(n136_R3x3_5), .I5(1'b1));
  (* RLOC = "X12Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u214 (.O6(n343_C2o1g_0), .O5(n344_C2o1g_1),
    .I0(a[22]), .I1(b[4]), .I2(a[23]), .I3(b[3]), .I4(n137_R3x3_0), .I5(1'b1));
  (* RLOC = "X12Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u215 (.O6(n345_C2o1g_0), .O5(n346_C2o1g_1),
    .I0(a[4]), .I1(b[23]), .I2(a[5]), .I3(b[22]), .I4(n25_R2x3_2), .I5(1'b1));
  (* RLOC = "X12Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u216 (.O6(n347_C2o1g_0), .O5(n348_C2o1g_1),
    .I0(a[8]), .I1(b[19]), .I2(a[9]), .I3(b[18]), .I4(n43_R3x2_0), .I5(1'b1));
  (* RLOC = "X12Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u217 (.O6(n349_C2o1g_0), .O5(n350_C2o1g_1),
    .I0(a[10]), .I1(b[17]), .I2(a[12]), .I3(b[15]), .I4(n76_R3x3_5), .I5(1'b1));
  (* RLOC = "X12Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u218 (.O6(n351_C2o1g_0), .O5(n352_C2o1g_1),
    .I0(a[13]), .I1(b[14]), .I2(a[14]), .I3(b[13]), .I4(n123_R3x3_4), .I5(1'b1));
  (* RLOC = "X12Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u219 (.O6(n353_C2o1g_0), .O5(n354_C2o1g_1),
    .I0(a[18]), .I1(b[9]), .I2(a[21]), .I3(b[6]), .I4(n138_R3x3_1), .I5(1'b1));
  (* RLOC = "X12Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u220 (.O6(n355_C2o1g_0), .O5(n356_C2o1g_1),
    .I0(a[22]), .I1(b[5]), .I2(a[23]), .I3(b[4]), .I4(n158_R3x3_3), .I5(1'b1));
  (* RLOC = "X12Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u221 (.O6(n357_C2o1g_0), .O5(n358_C2o1g_1),
    .I0(a[5]), .I1(b[23]), .I2(a[6]), .I3(b[22]), .I4(n11_R2x2_0), .I5(1'b1));
  (* RLOC = "X12Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u222 (.O6(n359_C2o1g_0), .O5(n360_C2o1g_1),
    .I0(a[8]), .I1(b[20]), .I2(a[9]), .I3(b[19]), .I4(n15_R2x2_0), .I5(1'b1));
  (* RLOC = "X12Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u223 (.O6(n361_C2o1g_0), .O5(n362_C2o1g_1),
    .I0(a[13]), .I1(b[15]), .I2(a[15]), .I3(b[13]), .I4(n26_R2x3_3), .I5(1'b1));
  (* RLOC = "X12Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u224 (.O6(n363_C2o1g_0), .O5(n364_C2o1g_1),
    .I0(a[19]), .I1(b[9]), .I2(a[21]), .I3(b[7]), .I4(n44_R3x2_1), .I5(1'b1));
  (* RLOC = "X13Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u225 (.O6(n365_C2o1g_0), .O5(n366_C2o1g_1),
    .I0(a[22]), .I1(b[6]), .I2(a[23]), .I3(b[5]), .I4(n124_R3x3_5), .I5(1'b1));
  (* RLOC = "X13Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u226 (.O6(n367_C2o1g_0), .O5(n368_C2o1g_1),
    .I0(a[6]), .I1(b[23]), .I2(a[7]), .I3(b[22]), .I4(n12_R2x2_1), .I5(1'b1));
  (* RLOC = "X13Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u227 (.O6(n369_C2o1g_0), .O5(n370_C2o1g_1),
    .I0(a[8]), .I1(b[21]), .I2(a[9]), .I3(b[20]), .I4(n16_R2x2_1), .I5(1'b1));
  (* RLOC = "X13Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u228 (.O6(n371_C2o1g_0), .O5(n372_C2o1g_1),
    .I0(a[16]), .I1(b[13]), .I2(a[19]), .I3(b[10]), .I4(n27_R2x3_4), .I5(1'b1));
  (* RLOC = "X13Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u229 (.O6(n373_C2o1g_0), .O5(n374_C2o1g_1),
    .I0(a[20]), .I1(b[9]), .I2(a[21]), .I3(b[8]), .I4(n45_R3x2_2), .I5(1'b1));
  (* RLOC = "X13Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u230 (.O6(n375_C2o1g_0), .O5(n376_C2o1g_1),
    .I0(a[22]), .I1(b[7]), .I2(a[23]), .I3(b[6]), .I4(n140_R3x3_3), .I5(1'b1));
  (* RLOC = "X13Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u231 (.O6(n377_C2o1g_0), .O5(n378_C2o1g_1),
    .I0(a[7]), .I1(b[23]), .I2(a[9]), .I3(b[21]), .I4(n13_R2x2_2), .I5(1'b1));
  (* RLOC = "X13Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u232 (.O6(n379_C2o1g_0), .O5(n380_C2o1g_1),
    .I0(a[12]), .I1(b[18]), .I2(a[14]), .I3(b[16]), .I4(n17_R2x2_2), .I5(1'b1));
  (* RLOC = "X13Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u233 (.O6(n381_C2o1g_0), .O5(n382_C2o1g_1),
    .I0(a[16]), .I1(b[14]), .I2(a[17]), .I3(b[13]), .I4(n33_R3x2_0), .I5(1'b1));
  (* RLOC = "X13Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u234 (.O6(n383_C2o1g_0), .O5(n384_C2o1g_1),
    .I0(a[19]), .I1(b[11]), .I2(a[20]), .I3(b[10]), .I4(n38_R3x2_0), .I5(1'b1));
  (* RLOC = "X13Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u235 (.O6(n385_C2o1g_0), .O5(n386_C2o1g_1),
    .I0(a[21]), .I1(b[9]), .I2(a[22]), .I3(b[8]), .I4(n46_R3x2_3), .I5(1'b1));
  (* RLOC = "X13Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u236 (.O6(n387_C2o1g_0), .O5(n388_C2o1g_1),
    .I0(a[12]), .I1(b[19]), .I2(a[13]), .I3(b[18]), .I4(n14_R2x2_3), .I5(1'b1));
  (* RLOC = "X13Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u237 (.O6(n389_C2o1g_0), .O5(n390_C2o1g_1),
    .I0(a[14]), .I1(b[17]), .I2(a[15]), .I3(b[16]), .I4(n18_R2x2_3), .I5(1'b1));
  (* RLOC = "X13Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u238 (.O6(n391_C2o1g_0), .O5(n392_C2o1g_1),
    .I0(a[16]), .I1(b[15]), .I2(a[17]), .I3(b[14]), .I4(n34_R3x2_1), .I5(1'b1));
  (* RLOC = "X13Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u239 (.O6(n393_C2o1g_0), .O5(n394_C2o1g_1),
    .I0(a[18]), .I1(b[13]), .I2(a[19]), .I3(b[12]), .I4(n39_R3x2_1), .I5(1'b1));
  (* RLOC = "X13Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u240 (.O6(n395_C2o1g_0), .O5(n396_C2o1g_1),
    .I0(a[20]), .I1(b[11]), .I2(a[21]), .I3(b[10]), .I4(n47_R3x2_4), .I5(1'b1));
  (* RLOC = "X13Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u241 (.O6(n397_C2o1g_0), .O5(n398_C2o1g_1),
    .I0(a[22]), .I1(b[9]), .I2(a[23]), .I3(b[8]), .I4(n142_R3x3_5), .I5(1'b1));
  (* RLOC = "X13Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u242 (.O6(n399_C2o1g_0), .O5(n400_C2o1g_1),
    .I0(a[13]), .I1(b[19]), .I2(a[14]), .I3(b[18]), .I4(n35_R3x2_2), .I5(1'b1));
  (* RLOC = "X13Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u243 (.O6(n401_C2o1g_0), .O5(n402_C2o1g_1),
    .I0(a[15]), .I1(b[17]), .I2(a[16]), .I3(b[16]), .I4(n40_R3x2_2), .I5(1'b1));
  (* RLOC = "X13Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u244 (.O6(n403_C2o1g_0), .O5(n404_C2o1g_1),
    .I0(a[18]), .I1(b[14]), .I2(a[19]), .I3(b[13]), .I4(n48_R3x2_0), .I5(1'b1));
  (* RLOC = "X13Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u245 (.O6(n405_C2o1g_0), .O5(n406_C2o1g_1),
    .I0(a[21]), .I1(b[11]), .I2(a[22]), .I3(b[10]), .I4(n167_R3x3_0), .I5(1'b1));
  (* RLOC = "X13Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u246 (.O6(n407_C2o1g_0), .O5(n408_C2o1g_1),
    .I0(a[11]), .I1(b[22]), .I2(a[13]), .I3(b[20]), .I4(n36_R3x2_3), .I5(1'b1));
  (* RLOC = "X13Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u247 (.O6(n409_C2o1g_0), .O5(n410_C2o1g_1),
    .I0(a[14]), .I1(b[19]), .I2(a[15]), .I3(b[18]), .I4(n41_R3x2_3), .I5(1'b1));
  (* RLOC = "X13Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u248 (.O6(n411_C2o1g_0), .O5(n412_C2o1g_1),
    .I0(a[16]), .I1(b[17]), .I2(a[19]), .I3(b[14]), .I4(n49_R3x2_1), .I5(1'b1));
  (* RLOC = "X13Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u249 (.O6(n413_C2o1g_0), .O5(n414_C2o1g_1),
    .I0(a[22]), .I1(b[11]), .I2(a[23]), .I3(b[10]), .I4(n168_R3x3_1), .I5(1'b1));
  (* RLOC = "X13Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u250 (.O6(n415_C2o1g_0), .O5(n416_C2o1g_1),
    .I0(a[11]), .I1(b[23]), .I2(a[12]), .I3(b[22]), .I4(n37_R3x2_4), .I5(1'b1));
  (* RLOC = "X13Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u251 (.O6(n417_C2o1g_0), .O5(n418_C2o1g_1),
    .I0(a[13]), .I1(b[21]), .I2(a[14]), .I3(b[20]), .I4(n42_R3x2_4), .I5(1'b1));
  (* RLOC = "X13Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u252 (.O6(n419_C2o1g_0), .O5(n420_C2o1g_1),
    .I0(a[15]), .I1(b[19]), .I2(a[16]), .I3(b[18]), .I4(n50_R3x2_2), .I5(1'b1));
  (* RLOC = "X13Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u253 (.O6(n421_C2o1g_0), .O5(n422_C2o1g_1),
    .I0(a[17]), .I1(b[17]), .I2(a[23]), .I3(b[11]), .I4(n169_R3x3_2), .I5(1'b1));
  (* RLOC = "X13Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u254 (.O6(n423_C2o1g_0), .O5(n424_C2o1g_1),
    .I0(a[12]), .I1(b[23]), .I2(a[13]), .I3(b[22]), .I4(n51_R3x2_3), .I5(1'b1));
  (* RLOC = "X13Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u255 (.O6(n425_C2o1g_0), .O5(n426_C2o1g_1),
    .I0(a[15]), .I1(b[20]), .I2(a[16]), .I3(b[19]), .I4(n125_R3x3_0), .I5(1'b1));
  (* RLOC = "X13Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u256 (.O6(n427_C2o1g_0), .O5(n428_C2o1g_1),
    .I0(a[13]), .I1(b[23]), .I2(a[16]), .I3(b[20]), .I4(n52_R3x2_4), .I5(1'b1));
  (* RLOC = "X14Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u257 (.O6(n429_C2o1g_0), .O5(n430_C2o1g_1),
    .I0(a[17]), .I1(b[19]), .I2(a[18]), .I3(b[18]), .I4(n126_R3x3_1), .I5(1'b1));
  (* RLOC = "X14Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u258 (.O6(n431_C2o1g_0), .O5(n432_C2o1g_1),
    .I0(a[19]), .I1(b[17]), .I2(a[20]), .I3(b[16]), .I4(n171_R3x3_4), .I5(1'b1));
  (* RLOC = "X14Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u259 (.O6(n433_C2o1g_0), .O5(n434_C2o1g_1),
    .I0(a[17]), .I1(b[20]), .I2(a[18]), .I3(b[19]), .I4(n127_R3x3_2), .I5(1'b1));
  (* RLOC = "X14Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u260 (.O6(n435_C2o1g_0), .O5(n436_C2o1g_1),
    .I0(a[19]), .I1(b[18]), .I2(a[20]), .I3(b[17]), .I4(n172_R3x3_5), .I5(1'b1));
  (* RLOC = "X14Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u261 (.O6(n437_C2o1g_0), .O5(n438_C2o1g_1),
    .I0(a[17]), .I1(b[21]), .I2(a[18]), .I3(b[20]), .I4(n128_R3x3_3), .I5(1'b1));
  (* RLOC = "X14Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u262 (.O6(n439_C2o1g_0), .O5(n440_C2o1g_1),
    .I0(a[20]), .I1(b[18]), .I2(a[21]), .I3(b[17]), .I4(n161_R3x3_0), .I5(1'b1));
  (* RLOC = "X14Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u263 (.O6(n441_C2o1g_0), .O5(n442_C2o1g_1),
    .I0(a[18]), .I1(b[23]), .I2(a[19]), .I3(b[22]), .I4(n164_R3x3_3), .I5(1'b1));
  (* RLOC = "X14Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u264 (.O6(n443_C2o1g_0), .O5(n444_C2o1g_1),
    .I0(a[21]), .I1(b[23]), .I2(a[22]), .I3(b[22]), .I4(n21_R2x2_2), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h9696969600000000)) u265 (.O6(n445_ch1_21_p), .O5(n446_ch1_21_m),
    .I0(n150_R3x3_1), .I1(n262_C2o1g_1), .I2(n264_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u266 (.O6(n447_ch1_22_p), .O5(n448_ch1_22_m),
    .I0(n150_R3x3_1), .I1(n262_C2o1g_1), .I2(n264_C2o1g_1), .I3(n151_R3x3_2), .I4(n274_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u267 (.O6(n449_ch1_23_p), .O5(n450_ch1_23_m),
    .I0(n151_R3x3_2), .I1(n274_C2o1g_1), .I2(n152_R3x3_3), .I3(n286_C2o1g_1), .I4(n288_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u268 (.O6(n451_ch1_24_p), .O5(n452_ch1_24_m),
    .I0(n152_R3x3_3), .I1(n286_C2o1g_1), .I2(n288_C2o1g_1), .I3(n155_R3x3_0), .I4(n298_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u269 (.O6(n453_ch1_25_p), .O5(n454_ch1_25_m),
    .I0(n155_R3x3_0), .I1(n298_C2o1g_1), .I2(n156_R3x3_1), .I3(n310_C2o1g_1), .I4(n312_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u270 (.O6(n455_ch1_26_p), .O5(n456_ch1_26_m),
    .I0(n156_R3x3_1), .I1(n310_C2o1g_1), .I2(n312_C2o1g_1), .I3(n157_R3x3_2), .I4(n322_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u271 (.O6(n457_ch1_27_p), .O5(n458_ch1_27_m),
    .I0(n157_R3x3_2), .I1(n322_C2o1g_1), .I2(n334_C2o1g_1), .I3(n336_C2o1g_1), .I4(n338_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u272 (.O6(n459_ch1_28_p), .O5(n460_ch1_28_m),
    .I0(n334_C2o1g_1), .I1(n336_C2o1g_1), .I2(n338_C2o1g_1), .I3(n139_R3x3_2), .I4(n159_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u273 (.O6(n461_ch1_29_p), .O5(n462_ch1_29_m),
    .I0(n139_R3x3_2), .I1(n159_R3x3_4), .I2(n160_R3x3_5), .I3(n358_C2o1g_1), .I4(n360_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u274 (.O6(n463_ch1_30_p), .O5(n464_ch1_30_m),
    .I0(n160_R3x3_5), .I1(n358_C2o1g_1), .I2(n360_C2o1g_1), .I3(n141_R3x3_4), .I4(n368_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u275 (.O6(n465_ch1_31_p), .O5(n466_ch1_31_m),
    .I0(n141_R3x3_4), .I1(n368_C2o1g_1), .I2(n378_C2o1g_1), .I3(n380_C2o1g_1), .I4(n382_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u276 (.O6(n467_ch1_32_p), .O5(n468_ch1_32_m),
    .I0(n378_C2o1g_1), .I1(n380_C2o1g_1), .I2(n382_C2o1g_1), .I3(n388_C2o1g_1), .I4(n390_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u277 (.O6(n469_ch1_33_p), .O5(n470_ch1_33_m),
    .I0(n388_C2o1g_1), .I1(n390_C2o1g_1), .I2(n400_C2o1g_1), .I3(n402_C2o1g_1), .I4(n404_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u278 (.O6(n471_ch1_34_p), .O5(n472_ch1_34_m),
    .I0(n400_C2o1g_1), .I1(n402_C2o1g_1), .I2(n404_C2o1g_1), .I3(n408_C2o1g_1), .I4(n410_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u279 (.O6(n473_ch1_35_p), .O5(n474_ch1_35_m),
    .I0(n408_C2o1g_1), .I1(n410_C2o1g_1), .I2(n170_R3x3_3), .I3(n416_C2o1g_1), .I4(n418_C2o1g_1), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u280 (.O6(n475_ch1_36_p), .O5(n476_ch1_36_m),
    .I0(n170_R3x3_3), .I1(n416_C2o1g_1), .I2(n418_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u281 (.O6(n477_ch1_37_p), .O5(n478_ch1_37_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h6666666600000000)) u282 (.O6(n513_ch1_10_p), .O5(n514_ch1_10_m),
    .I0(n188_C2o1g_1), .I1(n189_C2o1g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877888888888)) u283 (.O6(n515_ch1_11_p), .O5(n516_ch1_11_m),
    .I0(n188_C2o1g_1), .I1(n189_C2o1g_0), .I2(n190_C2o1g_1), .I3(n192_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u284 (.O6(n517_ch1_12_p), .O5(n518_ch1_12_m),
    .I0(n190_C2o1g_1), .I1(n192_C2o1g_1), .I2(n196_C2o1g_1), .I3(n198_C2o1g_1), .I4(n200_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u285 (.O6(n519_ch1_13_p), .O5(n520_ch1_13_m),
    .I0(n196_C2o1g_1), .I1(n198_C2o1g_1), .I2(n200_C2o1g_1), .I3(n202_C2o1g_1), .I4(n204_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u286 (.O6(n521_ch1_14_p), .O5(n522_ch1_14_m),
    .I0(n202_C2o1g_1), .I1(n204_C2o1g_1), .I2(n114_R3x3_1), .I3(n208_C2o1g_1), .I4(n210_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u287 (.O6(n523_ch1_15_p), .O5(n524_ch1_15_m),
    .I0(n114_R3x3_1), .I1(n208_C2o1g_1), .I2(n210_C2o1g_1), .I3(n94_R3x3_5), .I4(n96_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u288 (.O6(n525_ch1_16_p), .O5(n526_ch1_16_m),
    .I0(n94_R3x3_5), .I1(n96_R3x3_1), .I2(n108_R3x3_1), .I3(n116_R3x3_3), .I4(n224_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u289 (.O6(n527_ch1_17_p), .O5(n528_ch1_17_m),
    .I0(n108_R3x3_1), .I1(n116_R3x3_3), .I2(n224_C2o1g_1), .I3(n117_R3x3_4), .I4(n143_R3x3_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u290 (.O6(n529_ch1_18_p), .O5(n530_ch1_18_m),
    .I0(n117_R3x3_4), .I1(n143_R3x3_0), .I2(n118_R3x3_5), .I3(n144_R3x3_1), .I4(n236_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u291 (.O6(n531_ch1_19_p), .O5(n532_ch1_19_m),
    .I0(n118_R3x3_5), .I1(n144_R3x3_1), .I2(n236_C2o1g_1), .I3(n145_R3x3_2), .I4(n244_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u292 (.O6(n533_ch1_20_p), .O5(n534_ch1_20_m),
    .I0(n145_R3x3_2), .I1(n244_C2o1g_1), .I2(n252_C2o1g_1), .I3(n254_C2o1g_1), .I4(n256_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u293 (.O6(n535_ch1_21_p), .O5(n536_ch1_21_m),
    .I0(n252_C2o1g_1), .I1(n254_C2o1g_1), .I2(n256_C2o1g_1), .I3(n266_C2o1g_1), .I4(n268_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u294 (.O6(n537_ch1_22_p), .O5(n538_ch1_22_m),
    .I0(n266_C2o1g_1), .I1(n268_C2o1g_1), .I2(n276_C2o1g_1), .I3(n278_C2o1g_1), .I4(n280_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u295 (.O6(n539_ch1_23_p), .O5(n540_ch1_23_m),
    .I0(n276_C2o1g_1), .I1(n278_C2o1g_1), .I2(n280_C2o1g_1), .I3(n290_C2o1g_1), .I4(n292_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u296 (.O6(n541_ch1_24_p), .O5(n542_ch1_24_m),
    .I0(n290_C2o1g_1), .I1(n292_C2o1g_1), .I2(n300_C2o1g_1), .I3(n302_C2o1g_1), .I4(n304_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u297 (.O6(n543_ch1_25_p), .O5(n544_ch1_25_m),
    .I0(n300_C2o1g_1), .I1(n302_C2o1g_1), .I2(n304_C2o1g_1), .I3(n314_C2o1g_1), .I4(n316_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u298 (.O6(n545_ch1_26_p), .O5(n546_ch1_26_m),
    .I0(n314_C2o1g_1), .I1(n316_C2o1g_1), .I2(n324_C2o1g_1), .I3(n326_C2o1g_1), .I4(n328_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u299 (.O6(n547_ch1_27_p), .O5(n548_ch1_27_m),
    .I0(n324_C2o1g_1), .I1(n326_C2o1g_1), .I2(n328_C2o1g_1), .I3(n340_C2o1g_1), .I4(n342_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u300 (.O6(n549_ch1_28_p), .O5(n550_ch1_28_m),
    .I0(n340_C2o1g_1), .I1(n342_C2o1g_1), .I2(n346_C2o1g_1), .I3(n348_C2o1g_1), .I4(n350_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u301 (.O6(n551_ch1_29_p), .O5(n552_ch1_29_m),
    .I0(n346_C2o1g_1), .I1(n348_C2o1g_1), .I2(n350_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u302 (.O6(n553_ch1_30_p), .O5(n554_ch1_30_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h9696969600000000)) u303 (.O6(n597_ch1_13_p), .O5(n598_ch1_13_m),
    .I0(n206_C2o1g_1), .I1(n207_C2o1g_0), .I2(n209_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u304 (.O6(n599_ch1_14_p), .O5(n600_ch1_14_m),
    .I0(n206_C2o1g_1), .I1(n207_C2o1g_0), .I2(n209_C2o1g_0), .I3(n212_C2o1g_1), .I4(n214_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u305 (.O6(n601_ch1_15_p), .O5(n602_ch1_15_m),
    .I0(n212_C2o1g_1), .I1(n214_C2o1g_1), .I2(n107_R3x3_0), .I3(n115_R3x3_2), .I4(n216_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u306 (.O6(n603_ch1_16_p), .O5(n604_ch1_16_m),
    .I0(n107_R3x3_0), .I1(n115_R3x3_2), .I2(n216_C2o1g_1), .I3(n226_C2o1g_1), .I4(n227_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u307 (.O6(n605_ch1_17_p), .O5(n606_ch1_17_m),
    .I0(n226_C2o1g_1), .I1(n227_C2o1g_0), .I2(n228_C2o1g_1), .I3(n230_C2o1g_1), .I4(n232_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u308 (.O6(n607_ch1_18_p), .O5(n608_ch1_18_m),
    .I0(n228_C2o1g_1), .I1(n230_C2o1g_1), .I2(n232_C2o1g_1), .I3(n238_C2o1g_1), .I4(n240_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u309 (.O6(n609_ch1_19_p), .O5(n610_ch1_19_m),
    .I0(n238_C2o1g_1), .I1(n240_C2o1g_1), .I2(n246_C2o1g_1), .I3(n248_C2o1g_1), .I4(n250_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u310 (.O6(n611_ch1_20_p), .O5(n612_ch1_20_m),
    .I0(n246_C2o1g_1), .I1(n248_C2o1g_1), .I2(n250_C2o1g_1), .I3(n258_C2o1g_1), .I4(n260_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u311 (.O6(n613_ch1_21_p), .O5(n614_ch1_21_m),
    .I0(n258_C2o1g_1), .I1(n260_C2o1g_1), .I2(n270_C2o1g_1), .I3(n272_C2o1g_1), .I4(n273_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u312 (.O6(n615_ch1_22_p), .O5(n616_ch1_22_m),
    .I0(n270_C2o1g_1), .I1(n272_C2o1g_1), .I2(n273_C2o1g_0), .I3(n282_C2o1g_1), .I4(n284_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u313 (.O6(n617_ch1_23_p), .O5(n618_ch1_23_m),
    .I0(n282_C2o1g_1), .I1(n284_C2o1g_1), .I2(n294_C2o1g_1), .I3(n296_C2o1g_1), .I4(n297_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u314 (.O6(n619_ch1_24_p), .O5(n620_ch1_24_m),
    .I0(n294_C2o1g_1), .I1(n296_C2o1g_1), .I2(n297_C2o1g_0), .I3(n306_C2o1g_1), .I4(n308_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u315 (.O6(n621_ch1_25_p), .O5(n622_ch1_25_m),
    .I0(n306_C2o1g_1), .I1(n308_C2o1g_1), .I2(n318_C2o1g_1), .I3(n320_C2o1g_1), .I4(n321_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u316 (.O6(n623_ch1_26_p), .O5(n624_ch1_26_m),
    .I0(n318_C2o1g_1), .I1(n320_C2o1g_1), .I2(n321_C2o1g_0), .I3(n330_C2o1g_1), .I4(n332_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u317 (.O6(n625_ch1_27_p), .O5(n626_ch1_27_m),
    .I0(n330_C2o1g_1), .I1(n332_C2o1g_1), .I2(n344_C2o1g_1), .I3(n345_C2o1g_0), .I4(n347_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u318 (.O6(n627_ch1_28_p), .O5(n628_ch1_28_m),
    .I0(n344_C2o1g_1), .I1(n345_C2o1g_0), .I2(n347_C2o1g_0), .I3(n352_C2o1g_1), .I4(n354_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u319 (.O6(n629_ch1_29_p), .O5(n630_ch1_29_m),
    .I0(n352_C2o1g_1), .I1(n354_C2o1g_1), .I2(n362_C2o1g_1), .I3(n364_C2o1g_1), .I4(n366_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u320 (.O6(n631_ch1_30_p), .O5(n632_ch1_30_m),
    .I0(n362_C2o1g_1), .I1(n364_C2o1g_1), .I2(n366_C2o1g_1), .I3(n370_C2o1g_1), .I4(n372_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u321 (.O6(n633_ch1_31_p), .O5(n634_ch1_31_m),
    .I0(n370_C2o1g_1), .I1(n372_C2o1g_1), .I2(n384_C2o1g_1), .I3(n386_C2o1g_1), .I4(n387_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u322 (.O6(n635_ch1_32_p), .O5(n636_ch1_32_m),
    .I0(n384_C2o1g_1), .I1(n386_C2o1g_1), .I2(n387_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u323 (.O6(n637_ch1_33_p), .O5(n638_ch1_33_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h9696969600000000)) u324 (.O6(n681_ch1_15_p), .O5(n682_ch1_15_m),
    .I0(n218_C2o1g_1), .I1(n220_C2o1g_1), .I2(n222_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u325 (.O6(n683_ch1_16_p), .O5(n684_ch1_16_m),
    .I0(n218_C2o1g_1), .I1(n220_C2o1g_1), .I2(n222_C2o1g_1), .I3(n229_C2o1g_0), .I4(n231_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u326 (.O6(n685_ch1_17_p), .O5(n686_ch1_17_m),
    .I0(n229_C2o1g_0), .I1(n231_C2o1g_0), .I2(n234_C2o1g_1), .I3(n235_C2o1g_0), .I4(n237_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u327 (.O6(n687_ch1_18_p), .O5(n688_ch1_18_m),
    .I0(n234_C2o1g_1), .I1(n235_C2o1g_0), .I2(n237_C2o1g_0), .I3(n242_C2o1g_1), .I4(n243_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u328 (.O6(n689_ch1_19_p), .O5(n690_ch1_19_m),
    .I0(n242_C2o1g_1), .I1(n243_C2o1g_0), .I2(n251_C2o1g_0), .I3(n253_C2o1g_0), .I4(n255_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u329 (.O6(n691_ch1_20_p), .O5(n692_ch1_20_m),
    .I0(n251_C2o1g_0), .I1(n253_C2o1g_0), .I2(n255_C2o1g_0), .I3(n261_C2o1g_0), .I4(n263_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u330 (.O6(n693_ch1_21_p), .O5(n694_ch1_21_m),
    .I0(n261_C2o1g_0), .I1(n263_C2o1g_0), .I2(n275_C2o1g_0), .I3(n277_C2o1g_0), .I4(n279_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u331 (.O6(n695_ch1_22_p), .O5(n696_ch1_22_m),
    .I0(n275_C2o1g_0), .I1(n277_C2o1g_0), .I2(n279_C2o1g_0), .I3(n285_C2o1g_0), .I4(n287_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u332 (.O6(n697_ch1_23_p), .O5(n698_ch1_23_m),
    .I0(n285_C2o1g_0), .I1(n287_C2o1g_0), .I2(n299_C2o1g_0), .I3(n301_C2o1g_0), .I4(n303_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u333 (.O6(n699_ch1_24_p), .O5(n700_ch1_24_m),
    .I0(n299_C2o1g_0), .I1(n301_C2o1g_0), .I2(n303_C2o1g_0), .I3(n309_C2o1g_0), .I4(n311_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u334 (.O6(n701_ch1_25_p), .O5(n702_ch1_25_m),
    .I0(n309_C2o1g_0), .I1(n311_C2o1g_0), .I2(n323_C2o1g_0), .I3(n325_C2o1g_0), .I4(n327_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u335 (.O6(n703_ch1_26_p), .O5(n704_ch1_26_m),
    .I0(n323_C2o1g_0), .I1(n325_C2o1g_0), .I2(n327_C2o1g_0), .I3(n333_C2o1g_0), .I4(n335_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u336 (.O6(n705_ch1_27_p), .O5(n706_ch1_27_m),
    .I0(n333_C2o1g_0), .I1(n335_C2o1g_0), .I2(n349_C2o1g_0), .I3(n351_C2o1g_0), .I4(n353_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u337 (.O6(n707_ch1_28_p), .O5(n708_ch1_28_m),
    .I0(n349_C2o1g_0), .I1(n351_C2o1g_0), .I2(n353_C2o1g_0), .I3(n356_C2o1g_1), .I4(n357_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u338 (.O6(n709_ch1_29_p), .O5(n710_ch1_29_m),
    .I0(n356_C2o1g_1), .I1(n357_C2o1g_0), .I2(n367_C2o1g_0), .I3(n369_C2o1g_0), .I4(n371_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u339 (.O6(n711_ch1_30_p), .O5(n712_ch1_30_m),
    .I0(n367_C2o1g_0), .I1(n369_C2o1g_0), .I2(n371_C2o1g_0), .I3(n374_C2o1g_1), .I4(n376_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u340 (.O6(n713_ch1_31_p), .O5(n714_ch1_31_m),
    .I0(n374_C2o1g_1), .I1(n376_C2o1g_1), .I2(n389_C2o1g_0), .I3(n391_C2o1g_0), .I4(n393_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u341 (.O6(n715_ch1_32_p), .O5(n716_ch1_32_m),
    .I0(n389_C2o1g_0), .I1(n391_C2o1g_0), .I2(n393_C2o1g_0), .I3(n392_C2o1g_1), .I4(n394_C2o1g_1), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u342 (.O6(n717_ch1_33_p), .O5(n718_ch1_33_m),
    .I0(n392_C2o1g_1), .I1(n394_C2o1g_1), .I2(n406_C2o1g_1), .I3(n407_C2o1g_0), .I4(n409_C2o1g_0), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u343 (.O6(n719_ch1_34_p), .O5(n720_ch1_34_m),
    .I0(n406_C2o1g_1), .I1(n407_C2o1g_0), .I2(n409_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u344 (.O6(n721_ch1_35_p), .O5(n722_ch1_35_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h9696969600000000)) u345 (.O6(n765_ch1_20_p), .O5(n766_ch1_20_m),
    .I0(n265_C2o1g_0), .I1(n267_C2o1g_0), .I2(n269_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u346 (.O6(n767_ch1_21_p), .O5(n768_ch1_21_m),
    .I0(n265_C2o1g_0), .I1(n267_C2o1g_0), .I2(n269_C2o1g_0), .I3(n281_C2o1g_0), .I4(n283_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u347 (.O6(n769_ch1_22_p), .O5(n770_ch1_22_m),
    .I0(n281_C2o1g_0), .I1(n283_C2o1g_0), .I2(n289_C2o1g_0), .I3(n291_C2o1g_0), .I4(n293_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u348 (.O6(n771_ch1_23_p), .O5(n772_ch1_23_m),
    .I0(n289_C2o1g_0), .I1(n291_C2o1g_0), .I2(n293_C2o1g_0), .I3(n305_C2o1g_0), .I4(n307_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u349 (.O6(n773_ch1_24_p), .O5(n774_ch1_24_m),
    .I0(n305_C2o1g_0), .I1(n307_C2o1g_0), .I2(n313_C2o1g_0), .I3(n315_C2o1g_0), .I4(n317_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u350 (.O6(n775_ch1_25_p), .O5(n776_ch1_25_m),
    .I0(n313_C2o1g_0), .I1(n315_C2o1g_0), .I2(n317_C2o1g_0), .I3(n329_C2o1g_0), .I4(n331_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u351 (.O6(n777_ch1_26_p), .O5(n778_ch1_26_m),
    .I0(n329_C2o1g_0), .I1(n331_C2o1g_0), .I2(n337_C2o1g_0), .I3(n339_C2o1g_0), .I4(n341_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h17E817E8E8E8E8E8)) u352 (.O6(n779_ch1_27_p), .O5(n780_ch1_27_m),
    .I0(n337_C2o1g_0), .I1(n339_C2o1g_0), .I2(n341_C2o1g_0), .I3(n355_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hC33CC33C00000000)) u353 (.O6(n781_ch1_28_p), .O5(n782_ch1_28_m),
    .I0(n355_C2o1g_0), .I1(n359_C2o1g_0), .I2(n361_C2o1g_0), .I3(n363_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u354 (.O6(n783_ch1_29_p), .O5(n784_ch1_29_m),
    .I0(n359_C2o1g_0), .I1(n361_C2o1g_0), .I2(n363_C2o1g_0), .I3(n373_C2o1g_0), .I4(n375_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u355 (.O6(n785_ch1_30_p), .O5(n786_ch1_30_m),
    .I0(n373_C2o1g_0), .I1(n375_C2o1g_0), .I2(n377_C2o1g_0), .I3(n379_C2o1g_0), .I4(n381_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u356 (.O6(n787_ch1_31_p), .O5(n788_ch1_31_m),
    .I0(n377_C2o1g_0), .I1(n379_C2o1g_0), .I2(n381_C2o1g_0), .I3(n395_C2o1g_0), .I4(n397_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u357 (.O6(n789_ch1_32_p), .O5(n790_ch1_32_m),
    .I0(n395_C2o1g_0), .I1(n397_C2o1g_0), .I2(n396_C2o1g_1), .I3(n398_C2o1g_1), .I4(n399_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u358 (.O6(n791_ch1_33_p), .O5(n792_ch1_33_m),
    .I0(n396_C2o1g_1), .I1(n398_C2o1g_1), .I2(n399_C2o1g_0), .I3(n411_C2o1g_0), .I4(n413_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u359 (.O6(n793_ch1_34_p), .O5(n794_ch1_34_m),
    .I0(n411_C2o1g_0), .I1(n413_C2o1g_0), .I2(n412_C2o1g_1), .I3(n414_C2o1g_1), .I4(n415_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u360 (.O6(n795_ch1_35_p), .O5(n796_ch1_35_m),
    .I0(n412_C2o1g_1), .I1(n414_C2o1g_1), .I2(n415_C2o1g_0), .I3(n420_C2o1g_1), .I4(n422_C2o1g_1), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u361 (.O6(n797_ch1_36_p), .O5(n798_ch1_36_m),
    .I0(n420_C2o1g_1), .I1(n422_C2o1g_1), .I2(n424_C2o1g_1), .I3(n426_C2o1g_1), .I4(n427_C2o1g_0), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u362 (.O6(n799_ch1_37_p), .O5(n800_ch1_37_m),
    .I0(n424_C2o1g_1), .I1(n426_C2o1g_1), .I2(n427_C2o1g_0), .I3(n428_C2o1g_1), .I4(n430_C2o1g_1), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7878787888888888)) u363 (.O6(n801_ch1_38_p), .O5(n802_ch1_38_m),
    .I0(n428_C2o1g_1), .I1(n430_C2o1g_1), .I2(n434_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u364 (.O6(n803_ch1_39_p), .O5(n804_ch1_39_m),
    .I0(n434_C2o1g_1), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u365 (.O6(n805_ch1_40_p), .O5(n806_ch1_40_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7878787880808080)) u366 (.O6(n849_C1o1g_0), .O5(n850_C1o1g_1),
    .I0(a[23]), .I1(b[22]), .I2(n9_R2x1_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u367 (.O6(n851_C1o2g_0), .O5(n852_C1o2g_1),
    .I0(a[9]), .I1(b[2]), .I2(n194_C2o1g_1), .I3(n195_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u368 (.O6(n853_C1o2g_0), .O5(n854_C1o2g_1),
    .I0(a[16]), .I1(b[3]), .I2(n257_C2o1g_0), .I3(n259_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u369 (.O6(n855_C1o2g_0), .O5(n856_C1o2g_1),
    .I0(a[23]), .I1(b[7]), .I2(n383_C2o1g_0), .I3(n385_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u370 (.O6(n857_C1o2g_0), .O5(n858_C1o2g_1),
    .I0(a[23]), .I1(b[9]), .I2(n401_C2o1g_0), .I3(n403_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u371 (.O6(n859_C1o2g_0), .O5(n860_C1o2g_1),
    .I0(a[21]), .I1(b[16]), .I2(n432_C2o1g_1), .I3(n433_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u372 (.O6(n861_C1o2g_0), .O5(n862_C1o2g_1),
    .I0(a[17]), .I1(b[22]), .I2(n129_R3x3_4), .I3(n162_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u373 (.O6(n863_C2o1g_0), .O5(n864_C2o1g_1),
    .I0(a[3]), .I1(b[1]), .I2(a[4]), .I3(b[0]), .I4(n176_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u374 (.O6(n865_C2o1g_0), .O5(n866_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(n178_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u375 (.O6(n867_C2o1g_0), .O5(n868_C2o1g_1),
    .I0(a[3]), .I1(b[3]), .I2(a[4]), .I3(b[2]), .I4(n180_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u376 (.O6(n869_C2o1g_0), .O5(n870_C2o1g_1),
    .I0(a[5]), .I1(b[1]), .I2(a[6]), .I3(b[0]), .I4(n181_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u377 (.O6(n871_C2o1g_0), .O5(n872_C2o1g_1),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n182_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u378 (.O6(n873_C2o1g_0), .O5(n874_C2o1g_1),
    .I0(a[6]), .I1(b[1]), .I2(a[7]), .I3(b[0]), .I4(n183_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u379 (.O6(n875_C2o1g_0), .O5(n876_C2o1g_1),
    .I0(a[5]), .I1(b[3]), .I2(a[6]), .I3(b[2]), .I4(n184_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u380 (.O6(n877_C2o1g_0), .O5(n878_C2o1g_1),
    .I0(a[7]), .I1(b[1]), .I2(a[8]), .I3(b[0]), .I4(n185_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u381 (.O6(n879_C2o1g_0), .O5(n880_C2o1g_1),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n186_C2o1g_1), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u382 (.O6(n881_C2o1g_0), .O5(n882_C2o1g_1),
    .I0(a[6]), .I1(b[3]), .I2(a[7]), .I3(b[2]), .I4(n187_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u383 (.O6(n883_C2o1g_0), .O5(n884_C2o1g_1),
    .I0(a[9]), .I1(b[1]), .I2(a[10]), .I3(b[0]), .I4(n191_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u384 (.O6(n885_C2o1g_0), .O5(n886_C2o1g_1),
    .I0(a[10]), .I1(b[1]), .I2(a[11]), .I3(b[0]), .I4(n197_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u385 (.O6(n887_C2o1g_0), .O5(n888_C2o1g_1),
    .I0(a[11]), .I1(b[1]), .I2(a[12]), .I3(b[0]), .I4(n201_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u386 (.O6(n889_C2o1g_0), .O5(n890_C2o1g_1),
    .I0(a[8]), .I1(b[7]), .I2(a[9]), .I3(b[6]), .I4(n223_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u387 (.O6(n891_C2o1g_0), .O5(n892_C2o1g_1),
    .I0(a[10]), .I1(b[5]), .I2(a[15]), .I3(b[0]), .I4(n225_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u388 (.O6(n893_C2o1g_0), .O5(n894_C2o1g_1),
    .I0(a[15]), .I1(b[3]), .I2(a[16]), .I3(b[2]), .I4(n245_C2o1g_0), .I5(1'b1));
  (* RLOC = "X14Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u389 (.O6(n895_C2o1g_0), .O5(n896_C2o1g_1),
    .I0(a[17]), .I1(b[18]), .I2(a[18]), .I3(b[17]), .I4(n423_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u390 (.O6(n897_C2o1g_0), .O5(n898_C2o1g_1),
    .I0(a[20]), .I1(b[15]), .I2(a[23]), .I3(b[12]), .I4(n425_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u391 (.O6(n899_C2o1g_0), .O5(n900_C2o1g_1),
    .I0(a[21]), .I1(b[15]), .I2(a[23]), .I3(b[13]), .I4(n429_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u392 (.O6(n901_C2o1g_0), .O5(n902_C2o1g_1),
    .I0(a[22]), .I1(b[15]), .I2(a[23]), .I3(b[14]), .I4(n435_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u393 (.O6(n903_C2o1g_0), .O5(n904_C2o1g_1),
    .I0(a[22]), .I1(b[16]), .I2(a[23]), .I3(b[15]), .I4(n436_C2o1g_1), .I5(1'b1));
  (* RLOC = "X15Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u394 (.O6(n905_C2o1g_0), .O5(n906_C2o1g_1),
    .I0(a[18]), .I1(b[21]), .I2(a[21]), .I3(b[18]), .I4(n438_C2o1g_1), .I5(1'b1));
  (* RLOC = "X15Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u395 (.O6(n907_C2o1g_0), .O5(n908_C2o1g_1),
    .I0(a[22]), .I1(b[17]), .I2(a[23]), .I3(b[16]), .I4(n440_C2o1g_1), .I5(1'b1));
  (* RLOC = "X15Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u396 (.O6(n909_C2o1g_0), .O5(n910_C2o1g_1),
    .I0(a[17]), .I1(b[23]), .I2(a[18]), .I3(b[22]), .I4(n130_R3x3_5), .I5(1'b1));
  (* RLOC = "X15Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u397 (.O6(n911_C2o1g_0), .O5(n912_C2o1g_1),
    .I0(a[22]), .I1(b[18]), .I2(a[23]), .I3(b[17]), .I4(n163_R3x3_2), .I5(1'b1));
  (* RLOC = "X15Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u398 (.O6(n913_C2o1g_0), .O5(n914_C2o1g_1),
    .I0(a[22]), .I1(b[19]), .I2(a[23]), .I3(b[18]), .I4(n441_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u399 (.O6(n915_C2o1g_0), .O5(n916_C2o1g_1),
    .I0(a[20]), .I1(b[23]), .I2(a[21]), .I3(b[22]), .I4(n20_R2x2_1), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h9696969600000000)) u400 (.O6(n917_ch2_10_p), .O5(n918_ch2_10_m),
    .I0(n193_C2o1g_0), .I1(n555_sum1_10), .I2(n880_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u401 (.O6(n919_ch2_11_p), .O5(n920_ch2_11_m),
    .I0(n193_C2o1g_0), .I1(n555_sum1_10), .I2(n880_C2o1g_1), .I3(n199_C2o1g_0), .I4(n557_sum1_11), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u402 (.O6(n921_ch2_12_p), .O5(n922_ch2_12_m),
    .I0(n199_C2o1g_0), .I1(n557_sum1_11), .I2(n203_C2o1g_0), .I3(n205_C2o1g_0), .I4(n559_sum1_12), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u403 (.O6(n923_ch2_13_p), .O5(n924_ch2_13_m),
    .I0(n203_C2o1g_0), .I1(n205_C2o1g_0), .I2(n559_sum1_12), .I3(n211_C2o1g_0), .I4(n213_C2o1g_0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u404 (.O6(n925_ch2_14_p), .O5(n926_ch2_14_m),
    .I0(n211_C2o1g_0), .I1(n213_C2o1g_0), .I2(n215_C2o1g_0), .I3(n217_C2o1g_0), .I4(n219_C2o1g_0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u405 (.O6(n927_ch2_15_p), .O5(n928_ch2_15_m),
    .I0(n215_C2o1g_0), .I1(n217_C2o1g_0), .I2(n219_C2o1g_0), .I3(n565_sum1_15), .I4(n643_sum1_15), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u406 (.O6(n929_ch2_16_p), .O5(n930_ch2_16_m),
    .I0(n565_sum1_15), .I1(n643_sum1_15), .I2(n233_C2o1g_0), .I3(n567_sum1_16), .I4(n645_sum1_16), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u407 (.O6(n931_ch2_17_p), .O5(n932_ch2_17_m),
    .I0(n233_C2o1g_0), .I1(n567_sum1_16), .I2(n645_sum1_16), .I3(n239_C2o1g_0), .I4(n241_C2o1g_0), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u408 (.O6(n933_ch2_18_p), .O5(n934_ch2_18_m),
    .I0(n239_C2o1g_0), .I1(n241_C2o1g_0), .I2(n247_C2o1g_0), .I3(n249_C2o1g_0), .I4(n571_sum1_18), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u409 (.O6(n935_ch2_19_p), .O5(n936_ch2_19_m),
    .I0(n247_C2o1g_0), .I1(n249_C2o1g_0), .I2(n571_sum1_18), .I3(n573_sum1_19), .I4(n651_sum1_19), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u410 (.O6(n937_ch2_20_p), .O5(n938_ch2_20_m),
    .I0(n573_sum1_19), .I1(n651_sum1_19), .I2(n271_C2o1g_0), .I3(n575_sum1_20), .I4(n653_sum1_20), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u411 (.O6(n939_ch2_21_p), .O5(n940_ch2_21_m),
    .I0(n271_C2o1g_0), .I1(n575_sum1_20), .I2(n653_sum1_20), .I3(n479_sum1_21), .I4(n577_sum1_21), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u412 (.O6(n941_ch2_22_p), .O5(n942_ch2_22_m),
    .I0(n479_sum1_21), .I1(n577_sum1_21), .I2(n295_C2o1g_0), .I3(n481_sum1_22), .I4(n579_sum1_22), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u413 (.O6(n943_ch2_23_p), .O5(n944_ch2_23_m),
    .I0(n295_C2o1g_0), .I1(n481_sum1_22), .I2(n579_sum1_22), .I3(n483_sum1_23), .I4(n581_sum1_23), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u414 (.O6(n945_ch2_24_p), .O5(n946_ch2_24_m),
    .I0(n483_sum1_23), .I1(n581_sum1_23), .I2(n319_C2o1g_0), .I3(n485_sum1_24), .I4(n583_sum1_24), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u415 (.O6(n947_ch2_25_p), .O5(n948_ch2_25_m),
    .I0(n319_C2o1g_0), .I1(n485_sum1_24), .I2(n583_sum1_24), .I3(n487_sum1_25), .I4(n585_sum1_25), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u416 (.O6(n949_ch2_26_p), .O5(n950_ch2_26_m),
    .I0(n487_sum1_25), .I1(n585_sum1_25), .I2(n343_C2o1g_0), .I3(n489_sum1_26), .I4(n587_sum1_26), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u417 (.O6(n951_ch2_27_p), .O5(n952_ch2_27_m),
    .I0(n343_C2o1g_0), .I1(n489_sum1_26), .I2(n587_sum1_26), .I3(n491_sum1_27), .I4(n589_sum1_27), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u418 (.O6(n953_ch2_28_p), .O5(n954_ch2_28_m),
    .I0(n491_sum1_27), .I1(n589_sum1_27), .I2(n365_C2o1g_0), .I3(n493_sum1_28), .I4(n591_sum1_28), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u419 (.O6(n955_ch2_29_p), .O5(n956_ch2_29_m),
    .I0(n365_C2o1g_0), .I1(n493_sum1_28), .I2(n591_sum1_28), .I3(n495_sum1_29), .I4(n593_sum1_29), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u420 (.O6(n957_ch2_30_p), .O5(n958_ch2_30_m),
    .I0(n495_sum1_29), .I1(n593_sum1_29), .I2(n497_sum1_30), .I3(n595_sum1_30), .I4(n673_sum1_30), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u421 (.O6(n959_ch2_31_p), .O5(n960_ch2_31_m),
    .I0(n497_sum1_30), .I1(n595_sum1_30), .I2(n673_sum1_30), .I3(n499_sum1_31), .I4(n675_sum1_31), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u422 (.O6(n961_ch2_32_p), .O5(n962_ch2_32_m),
    .I0(n499_sum1_31), .I1(n675_sum1_31), .I2(n405_C2o1g_0), .I3(n501_sum1_32), .I4(n677_sum1_32), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u423 (.O6(n963_ch2_33_p), .O5(n964_ch2_33_m),
    .I0(n405_C2o1g_0), .I1(n501_sum1_32), .I2(n677_sum1_32), .I3(n503_sum1_33), .I4(n679_sum1_33), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u424 (.O6(n965_ch2_34_p), .O5(n966_ch2_34_m),
    .I0(n503_sum1_33), .I1(n679_sum1_33), .I2(n417_C2o1g_0), .I3(n419_C2o1g_0), .I4(n421_C2o1g_0), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u425 (.O6(n967_ch2_35_p), .O5(n968_ch2_35_m),
    .I0(n417_C2o1g_0), .I1(n419_C2o1g_0), .I2(n421_C2o1g_0), .I3(n507_sum1_35), .I4(n763_sum1_35), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u426 (.O6(n969_ch2_36_p), .O5(n970_ch2_36_m),
    .I0(n507_sum1_35), .I1(n763_sum1_35), .I2(n431_C2o1g_0), .I3(n509_sum1_36), .I4(n839_sum1_36), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u427 (.O6(n971_ch2_37_p), .O5(n972_ch2_37_m),
    .I0(n431_C2o1g_0), .I1(n509_sum1_36), .I2(n839_sum1_36), .I3(n511_sum1_37), .I4(n841_sum1_37), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u428 (.O6(n973_ch2_38_p), .O5(n974_ch2_38_m),
    .I0(n511_sum1_37), .I1(n841_sum1_37), .I2(n437_C2o1g_0), .I3(n439_C2o1g_0), .I4(n843_sum1_38), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u429 (.O6(n975_ch2_39_p), .O5(n976_ch2_39_m),
    .I0(n437_C2o1g_0), .I1(n439_C2o1g_0), .I2(n843_sum1_38), .I3(n845_sum1_39), .I4(n861_C1o2g_0), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u430 (.O6(n977_ch2_40_p), .O5(n978_ch2_40_m),
    .I0(n845_sum1_39), .I1(n861_C1o2g_0), .I2(n847_sum1_40), .I3(n862_C1o2g_1), .I4(n906_C2o1g_1), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u431 (.O6(n979_ch2_41_p), .O5(n980_ch2_41_m),
    .I0(n847_sum1_40), .I1(n862_C1o2g_1), .I2(n906_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u432 (.O6(n981_ch2_42_p), .O5(n982_ch2_42_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h6666666600000000)) u433 (.O6(n1049_ch2_5_p), .O5(n1050_ch2_5_m),
    .I0(n179_C2o1g_0), .I1(n864_C2o1g_1), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877888888888)) u434 (.O6(n1051_ch2_6_p), .O5(n1052_ch2_6_m),
    .I0(n179_C2o1g_0), .I1(n864_C2o1g_1), .I2(n866_C2o1g_1), .I3(n867_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u435 (.O6(n1053_ch2_7_p), .O5(n1054_ch2_7_m),
    .I0(n866_C2o1g_1), .I1(n867_C2o1g_0), .I2(n868_C2o1g_1), .I3(n870_C2o1g_1), .I4(n871_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u436 (.O6(n1055_ch2_8_p), .O5(n1056_ch2_8_m),
    .I0(n868_C2o1g_1), .I1(n870_C2o1g_1), .I2(n871_C2o1g_0), .I3(n872_C2o1g_1), .I4(n874_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u437 (.O6(n1057_ch2_9_p), .O5(n1058_ch2_9_m),
    .I0(n872_C2o1g_1), .I1(n874_C2o1g_1), .I2(n876_C2o1g_1), .I3(n878_C2o1g_1), .I4(n879_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u438 (.O6(n1059_ch2_10_p), .O5(n1060_ch2_10_m),
    .I0(n876_C2o1g_1), .I1(n878_C2o1g_1), .I2(n879_C2o1g_0), .I3(n882_C2o1g_1), .I4(n883_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u439 (.O6(n1061_ch2_11_p), .O5(n1062_ch2_11_m),
    .I0(n882_C2o1g_1), .I1(n883_C2o1g_0), .I2(n851_C1o2g_0), .I3(n884_C2o1g_1), .I4(n885_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u440 (.O6(n1063_ch2_12_p), .O5(n1064_ch2_12_m),
    .I0(n851_C1o2g_0), .I1(n884_C2o1g_1), .I2(n885_C2o1g_0), .I3(n852_C1o2g_1), .I4(n886_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u441 (.O6(n1065_ch2_13_p), .O5(n1066_ch2_13_m),
    .I0(n852_C1o2g_1), .I1(n886_C2o1g_1), .I2(n561_sum1_13), .I3(n639_sum1_13), .I4(n888_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u442 (.O6(n1067_ch2_14_p), .O5(n1068_ch2_14_m),
    .I0(n561_sum1_13), .I1(n639_sum1_13), .I2(n888_C2o1g_1), .I3(n221_C2o1g_0), .I4(n563_sum1_14), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u443 (.O6(n1069_ch2_15_p), .O5(n1070_ch2_15_m),
    .I0(n221_C2o1g_0), .I1(n563_sum1_14), .I2(n723_sum1_15), .I3(n889_C2o1g_0), .I4(n891_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u444 (.O6(n1071_ch2_16_p), .O5(n1072_ch2_16_m),
    .I0(n723_sum1_15), .I1(n889_C2o1g_0), .I2(n891_C2o1g_0), .I3(n725_sum1_16), .I4(n890_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u445 (.O6(n1073_ch2_17_p), .O5(n1074_ch2_17_m),
    .I0(n725_sum1_16), .I1(n890_C2o1g_1), .I2(n569_sum1_17), .I3(n647_sum1_17), .I4(n727_sum1_17), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u446 (.O6(n1075_ch2_18_p), .O5(n1076_ch2_18_m),
    .I0(n569_sum1_17), .I1(n647_sum1_17), .I2(n727_sum1_17), .I3(n649_sum1_18), .I4(n729_sum1_18), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u447 (.O6(n1077_ch2_19_p), .O5(n1078_ch2_19_m),
    .I0(n649_sum1_18), .I1(n729_sum1_18), .I2(n731_sum1_19), .I3(n853_C1o2g_0), .I4(n894_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u448 (.O6(n1079_ch2_20_p), .O5(n1080_ch2_20_m),
    .I0(n731_sum1_19), .I1(n853_C1o2g_0), .I2(n894_C2o1g_1), .I3(n733_sum1_20), .I4(n807_sum1_20), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u449 (.O6(n1081_ch2_21_p), .O5(n1082_ch2_21_m),
    .I0(n733_sum1_20), .I1(n807_sum1_20), .I2(n655_sum1_21), .I3(n735_sum1_21), .I4(n809_sum1_21), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u450 (.O6(n1083_ch2_22_p), .O5(n1084_ch2_22_m),
    .I0(n655_sum1_21), .I1(n735_sum1_21), .I2(n809_sum1_21), .I3(n657_sum1_22), .I4(n737_sum1_22), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u451 (.O6(n1085_ch2_23_p), .O5(n1086_ch2_23_m),
    .I0(n657_sum1_22), .I1(n737_sum1_22), .I2(n659_sum1_23), .I3(n739_sum1_23), .I4(n813_sum1_23), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u452 (.O6(n1087_ch2_24_p), .O5(n1088_ch2_24_m),
    .I0(n659_sum1_23), .I1(n739_sum1_23), .I2(n813_sum1_23), .I3(n661_sum1_24), .I4(n741_sum1_24), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u453 (.O6(n1089_ch2_25_p), .O5(n1090_ch2_25_m),
    .I0(n661_sum1_24), .I1(n741_sum1_24), .I2(n663_sum1_25), .I3(n743_sum1_25), .I4(n817_sum1_25), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u454 (.O6(n1091_ch2_26_p), .O5(n1092_ch2_26_m),
    .I0(n663_sum1_25), .I1(n743_sum1_25), .I2(n817_sum1_25), .I3(n665_sum1_26), .I4(n745_sum1_26), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u455 (.O6(n1093_ch2_27_p), .O5(n1094_ch2_27_m),
    .I0(n665_sum1_26), .I1(n745_sum1_26), .I2(n667_sum1_27), .I3(n747_sum1_27), .I4(n821_sum1_27), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u456 (.O6(n1095_ch2_28_p), .O5(n1096_ch2_28_m),
    .I0(n667_sum1_27), .I1(n747_sum1_27), .I2(n821_sum1_27), .I3(n669_sum1_28), .I4(n749_sum1_28), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u457 (.O6(n1097_ch2_29_p), .O5(n1098_ch2_29_m),
    .I0(n669_sum1_28), .I1(n749_sum1_28), .I2(n671_sum1_29), .I3(n751_sum1_29), .I4(n825_sum1_29), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u458 (.O6(n1099_ch2_30_p), .O5(n1100_ch2_30_m),
    .I0(n671_sum1_29), .I1(n751_sum1_29), .I2(n825_sum1_29), .I3(n753_sum1_30), .I4(n827_sum1_30), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u459 (.O6(n1101_ch2_31_p), .O5(n1102_ch2_31_m),
    .I0(n753_sum1_30), .I1(n827_sum1_30), .I2(n755_sum1_31), .I3(n829_sum1_31), .I4(n856_C1o2g_1), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u460 (.O6(n1103_ch2_32_p), .O5(n1104_ch2_32_m),
    .I0(n755_sum1_31), .I1(n829_sum1_31), .I2(n856_C1o2g_1), .I3(n757_sum1_32), .I4(n831_sum1_32), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u461 (.O6(n1105_ch2_33_p), .O5(n1106_ch2_33_m),
    .I0(n757_sum1_32), .I1(n831_sum1_32), .I2(n759_sum1_33), .I3(n833_sum1_33), .I4(n858_C1o2g_1), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u462 (.O6(n1107_ch2_34_p), .O5(n1108_ch2_34_m),
    .I0(n759_sum1_33), .I1(n833_sum1_33), .I2(n858_C1o2g_1), .I3(n505_sum1_34), .I4(n761_sum1_34), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u463 (.O6(n1109_ch2_35_p), .O5(n1110_ch2_35_m),
    .I0(n505_sum1_34), .I1(n761_sum1_34), .I2(n837_sum1_35), .I3(n895_C2o1g_0), .I4(n897_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u464 (.O6(n1111_ch2_36_p), .O5(n1112_ch2_36_m),
    .I0(n837_sum1_35), .I1(n895_C2o1g_0), .I2(n897_C2o1g_0), .I3(n896_C2o1g_1), .I4(n898_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u465 (.O6(n1113_ch2_37_p), .O5(n1114_ch2_37_m),
    .I0(n896_C2o1g_1), .I1(n898_C2o1g_1), .I2(n859_C1o2g_0), .I3(n900_C2o1g_1), .I4(n901_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u466 (.O6(n1115_ch2_38_p), .O5(n1116_ch2_38_m),
    .I0(n859_C1o2g_0), .I1(n900_C2o1g_1), .I2(n901_C2o1g_0), .I3(n860_C1o2g_1), .I4(n902_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u467 (.O6(n1117_ch2_39_p), .O5(n1118_ch2_39_m),
    .I0(n860_C1o2g_1), .I1(n902_C2o1g_1), .I2(n904_C2o1g_1), .I3(n905_C2o1g_0), .I4(n907_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u468 (.O6(n1119_ch2_40_p), .O5(n1120_ch2_40_m),
    .I0(n904_C2o1g_1), .I1(n905_C2o1g_0), .I2(n907_C2o1g_0), .I3(n908_C2o1g_1), .I4(n909_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u469 (.O6(n1121_ch2_41_p), .O5(n1122_ch2_41_m),
    .I0(n908_C2o1g_1), .I1(n909_C2o1g_0), .I2(n910_C2o1g_1), .I3(n912_C2o1g_1), .I4(n913_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u470 (.O6(n1123_ch2_42_p), .O5(n1124_ch2_42_m),
    .I0(n910_C2o1g_1), .I1(n912_C2o1g_1), .I2(n913_C2o1g_0), .I3(n173_C1o2g_0), .I4(n442_C2o1g_1), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u471 (.O6(n1125_ch2_43_p), .O5(n1126_ch2_43_m),
    .I0(n173_C1o2g_0), .I1(n442_C2o1g_1), .I2(n166_R3x3_5), .I3(n174_C1o2g_1), .I4(n915_C2o1g_0), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u472 (.O6(n1127_ch2_44_p), .O5(n1128_ch2_44_m),
    .I0(n166_R3x3_5), .I1(n174_C1o2g_1), .I2(n915_C2o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h0000000000000000)) u473 (.O6(n1129_ch2_45_p), .O5(n1130_ch2_45_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X15Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h96969696E8E8E8E8)) u474 (.O6(n1213_C0o3g_0), .O5(n1214_C0o3g_1),
    .I0(n22_R2x2_3), .I1(n444_C2o1g_1), .I2(n849_C1o1g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X15Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u475 (.O6(n1215_C2o1g_0), .O5(n1216_C2o1g_1),
    .I0(a[4]), .I1(b[1]), .I2(a[5]), .I3(b[0]), .I4(n865_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u476 (.O6(n1217_C2o1g_0), .O5(n1218_C2o1g_1),
    .I0(a[8]), .I1(b[1]), .I2(a[9]), .I3(b[0]), .I4(n881_C2o1g_0), .I5(1'b1));
  (* RLOC = "X15Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u477 (.O6(n1219_C2o1g_0), .O5(n1220_C2o1g_1),
    .I0(a[20]), .I1(b[22]), .I2(a[23]), .I3(b[19]), .I4(n914_C2o1g_1), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h6666666600000000)) u478 (.O6(n1221_ch3_4_p), .O5(n1222_ch3_4_m),
    .I0(n177_C2o1g_0), .I1(n863_C2o1g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877888888888)) u479 (.O6(n1223_ch3_5_p), .O5(n1224_ch3_5_m),
    .I0(n177_C2o1g_0), .I1(n863_C2o1g_0), .I2(n1131_sum2_5), .I3(n1215_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u480 (.O6(n1225_ch3_6_p), .O5(n1226_ch3_6_m),
    .I0(n1131_sum2_5), .I1(n1215_C2o1g_0), .I2(n869_C2o1g_0), .I3(n1133_sum2_6), .I4(n1216_C2o1g_1), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u481 (.O6(n1227_ch3_7_p), .O5(n1228_ch3_7_m),
    .I0(n869_C2o1g_0), .I1(n1133_sum2_6), .I2(n1216_C2o1g_1), .I3(n873_C2o1g_0), .I4(n1135_sum2_7), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u482 (.O6(n1229_ch3_8_p), .O5(n1230_ch3_8_m),
    .I0(n873_C2o1g_0), .I1(n1135_sum2_7), .I2(n875_C2o1g_0), .I3(n877_C2o1g_0), .I4(n1137_sum2_8), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u483 (.O6(n1231_ch3_9_p), .O5(n1232_ch3_9_m),
    .I0(n875_C2o1g_0), .I1(n877_C2o1g_0), .I2(n1137_sum2_8), .I3(n1139_sum2_9), .I4(n1217_C2o1g_0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u484 (.O6(n1233_ch3_10_p), .O5(n1234_ch3_10_m),
    .I0(n1139_sum2_9), .I1(n1217_C2o1g_0), .I2(n983_sum2_10), .I3(n1141_sum2_10), .I4(n1218_C2o1g_1), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u485 (.O6(n1235_ch3_11_p), .O5(n1236_ch3_11_m),
    .I0(n983_sum2_10), .I1(n1141_sum2_10), .I2(n1218_C2o1g_1), .I3(n985_sum2_11), .I4(n1143_sum2_11), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u486 (.O6(n1237_ch3_12_p), .O5(n1238_ch3_12_m),
    .I0(n985_sum2_11), .I1(n1143_sum2_11), .I2(n887_C2o1g_0), .I3(n987_sum2_12), .I4(n1145_sum2_12), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u487 (.O6(n1239_ch3_13_p), .O5(n1240_ch3_13_m),
    .I0(n887_C2o1g_0), .I1(n987_sum2_12), .I2(n1145_sum2_12), .I3(n989_sum2_13), .I4(n1147_sum2_13), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u488 (.O6(n1241_ch3_14_p), .O5(n1242_ch3_14_m),
    .I0(n989_sum2_13), .I1(n1147_sum2_13), .I2(n641_sum1_14), .I3(n991_sum2_14), .I4(n1149_sum2_14), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u489 (.O6(n1243_ch3_15_p), .O5(n1244_ch3_15_m),
    .I0(n641_sum1_14), .I1(n991_sum2_14), .I2(n1149_sum2_14), .I3(n993_sum2_15), .I4(n1151_sum2_15), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u490 (.O6(n1245_ch3_16_p), .O5(n1246_ch3_16_m),
    .I0(n993_sum2_15), .I1(n1151_sum2_15), .I2(n892_C2o1g_1), .I3(n995_sum2_16), .I4(n1153_sum2_16), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u491 (.O6(n1247_ch3_17_p), .O5(n1248_ch3_17_m),
    .I0(n892_C2o1g_1), .I1(n995_sum2_16), .I2(n1153_sum2_16), .I3(n997_sum2_17), .I4(n1155_sum2_17), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u492 (.O6(n1249_ch3_18_p), .O5(n1250_ch3_18_m),
    .I0(n997_sum2_17), .I1(n1155_sum2_17), .I2(n893_C2o1g_0), .I3(n999_sum2_18), .I4(n1157_sum2_18), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u493 (.O6(n1251_ch3_19_p), .O5(n1252_ch3_19_m),
    .I0(n893_C2o1g_0), .I1(n999_sum2_18), .I2(n1157_sum2_18), .I3(n1001_sum2_19), .I4(n1159_sum2_19), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u494 (.O6(n1253_ch3_20_p), .O5(n1254_ch3_20_m),
    .I0(n1001_sum2_19), .I1(n1159_sum2_19), .I2(n854_C1o2g_1), .I3(n1003_sum2_20), .I4(n1161_sum2_20), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u495 (.O6(n1255_ch3_21_p), .O5(n1256_ch3_21_m),
    .I0(n854_C1o2g_1), .I1(n1003_sum2_20), .I2(n1161_sum2_20), .I3(n1005_sum2_21), .I4(n1163_sum2_21), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u496 (.O6(n1257_ch3_22_p), .O5(n1258_ch3_22_m),
    .I0(n1005_sum2_21), .I1(n1163_sum2_21), .I2(n811_sum1_22), .I3(n1007_sum2_22), .I4(n1165_sum2_22), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u497 (.O6(n1259_ch3_23_p), .O5(n1260_ch3_23_m),
    .I0(n811_sum1_22), .I1(n1007_sum2_22), .I2(n1165_sum2_22), .I3(n1009_sum2_23), .I4(n1167_sum2_23), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u498 (.O6(n1261_ch3_24_p), .O5(n1262_ch3_24_m),
    .I0(n1009_sum2_23), .I1(n1167_sum2_23), .I2(n815_sum1_24), .I3(n1011_sum2_24), .I4(n1169_sum2_24), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u499 (.O6(n1263_ch3_25_p), .O5(n1264_ch3_25_m),
    .I0(n815_sum1_24), .I1(n1011_sum2_24), .I2(n1169_sum2_24), .I3(n1013_sum2_25), .I4(n1171_sum2_25), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u500 (.O6(n1265_ch3_26_p), .O5(n1266_ch3_26_m),
    .I0(n1013_sum2_25), .I1(n1171_sum2_25), .I2(n819_sum1_26), .I3(n1015_sum2_26), .I4(n1173_sum2_26), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u501 (.O6(n1267_ch3_27_p), .O5(n1268_ch3_27_m),
    .I0(n819_sum1_26), .I1(n1015_sum2_26), .I2(n1173_sum2_26), .I3(n1017_sum2_27), .I4(n1175_sum2_27), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u502 (.O6(n1269_ch3_28_p), .O5(n1270_ch3_28_m),
    .I0(n1017_sum2_27), .I1(n1175_sum2_27), .I2(n823_sum1_28), .I3(n1019_sum2_28), .I4(n1177_sum2_28), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u503 (.O6(n1271_ch3_29_p), .O5(n1272_ch3_29_m),
    .I0(n823_sum1_28), .I1(n1019_sum2_28), .I2(n1177_sum2_28), .I3(n1021_sum2_29), .I4(n1179_sum2_29), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u504 (.O6(n1273_ch3_30_p), .O5(n1274_ch3_30_m),
    .I0(n1021_sum2_29), .I1(n1179_sum2_29), .I2(n855_C1o2g_0), .I3(n1023_sum2_30), .I4(n1181_sum2_30), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u505 (.O6(n1275_ch3_31_p), .O5(n1276_ch3_31_m),
    .I0(n855_C1o2g_0), .I1(n1023_sum2_30), .I2(n1181_sum2_30), .I3(n1025_sum2_31), .I4(n1183_sum2_31), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u506 (.O6(n1277_ch3_32_p), .O5(n1278_ch3_32_m),
    .I0(n1025_sum2_31), .I1(n1183_sum2_31), .I2(n857_C1o2g_0), .I3(n1027_sum2_32), .I4(n1185_sum2_32), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u507 (.O6(n1279_ch3_33_p), .O5(n1280_ch3_33_m),
    .I0(n857_C1o2g_0), .I1(n1027_sum2_32), .I2(n1185_sum2_32), .I3(n1029_sum2_33), .I4(n1187_sum2_33), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u508 (.O6(n1281_ch3_34_p), .O5(n1282_ch3_34_m),
    .I0(n1029_sum2_33), .I1(n1187_sum2_33), .I2(n835_sum1_34), .I3(n1031_sum2_34), .I4(n1189_sum2_34), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u509 (.O6(n1283_ch3_35_p), .O5(n1284_ch3_35_m),
    .I0(n835_sum1_34), .I1(n1031_sum2_34), .I2(n1189_sum2_34), .I3(n1033_sum2_35), .I4(n1191_sum2_35), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u510 (.O6(n1285_ch3_36_p), .O5(n1286_ch3_36_m),
    .I0(n1033_sum2_35), .I1(n1191_sum2_35), .I2(n899_C2o1g_0), .I3(n1035_sum2_36), .I4(n1193_sum2_36), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u511 (.O6(n1287_ch3_37_p), .O5(n1288_ch3_37_m),
    .I0(n899_C2o1g_0), .I1(n1035_sum2_36), .I2(n1193_sum2_36), .I3(n1037_sum2_37), .I4(n1195_sum2_37), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u512 (.O6(n1289_ch3_38_p), .O5(n1290_ch3_38_m),
    .I0(n1037_sum2_37), .I1(n1195_sum2_37), .I2(n903_C2o1g_0), .I3(n1039_sum2_38), .I4(n1197_sum2_38), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u513 (.O6(n1291_ch3_39_p), .O5(n1292_ch3_39_m),
    .I0(n903_C2o1g_0), .I1(n1039_sum2_38), .I2(n1197_sum2_38), .I3(n1041_sum2_39), .I4(n1199_sum2_39), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u514 (.O6(n1293_ch3_40_p), .O5(n1294_ch3_40_m),
    .I0(n1041_sum2_39), .I1(n1199_sum2_39), .I2(n911_C2o1g_0), .I3(n1043_sum2_40), .I4(n1201_sum2_40), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u515 (.O6(n1295_ch3_41_p), .O5(n1296_ch3_41_m),
    .I0(n911_C2o1g_0), .I1(n1043_sum2_40), .I2(n1201_sum2_40), .I3(n1045_sum2_41), .I4(n1203_sum2_41), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u516 (.O6(n1297_ch3_42_p), .O5(n1298_ch3_42_m),
    .I0(n1045_sum2_41), .I1(n1203_sum2_41), .I2(n1047_sum2_42), .I3(n1205_sum2_42), .I4(n1219_C2o1g_0), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u517 (.O6(n1299_ch3_43_p), .O5(n1300_ch3_43_m),
    .I0(n1047_sum2_42), .I1(n1205_sum2_42), .I2(n1219_C2o1g_0), .I3(n1207_sum2_43), .I4(n1220_C2o1g_1), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u518 (.O6(n1301_ch3_44_p), .O5(n1302_ch3_44_m),
    .I0(n1207_sum2_43), .I1(n1220_C2o1g_1), .I2(n443_C2o1g_0), .I3(n916_C2o1g_1), .I4(n1209_sum2_44), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u519 (.O6(n1303_ch3_45_p), .O5(n1304_ch3_45_m),
    .I0(n443_C2o1g_0), .I1(n916_C2o1g_1), .I2(n1209_sum2_44), .I3(n1211_sum2_45), .I4(n1213_C0o3g_0), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'h7887877888888888)) u520 (.O6(n1305_ch3_46_p), .O5(n1306_ch3_46_m),
    .I0(n1211_sum2_45), .I1(n1213_C0o3g_0), .I2(n10_R2x1_1), .I3(n850_C1o1g_1), .I4(n1214_C0o3g_1), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sff_mult_24x24" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u521 (.O6(n1307_ch3_47_p), .O5(n1308_ch3_47_m),
    .I0(n10_R2x1_1), .I1(n850_C1o1g_1), .I2(n1214_C0o3g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_21_15_0 (
    .CO({n486_co1_24,n484_co1_23,n482_co1_22,n480_co1_21}), .O({n485_sum1_24,n483_sum1_23,n481_sum1_22,n479_sum1_21}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n452_ch1_24_m,n450_ch1_23_m,n448_ch1_22_m,n446_ch1_21_m}), .S({n451_ch1_24_p,n449_ch1_23_p,n447_ch1_22_p,n445_ch1_21_p}));
  (* RLOC = "X0Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_21_15_4 (
    .CO({n494_co1_28,n492_co1_27,n490_co1_26,n488_co1_25}), .O({n493_sum1_28,n491_sum1_27,n489_sum1_26,n487_sum1_25}),
    .CI(n486_co1_24), .CYINIT(1'b0), .DI({n460_ch1_28_m,n458_ch1_27_m,n456_ch1_26_m,n454_ch1_25_m}), .S({n459_ch1_28_p,n457_ch1_27_p,n455_ch1_26_p,n453_ch1_25_p}));
  (* RLOC = "X0Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_21_15_8 (
    .CO({n502_co1_32,n500_co1_31,n498_co1_30,n496_co1_29}), .O({n501_sum1_32,n499_sum1_31,n497_sum1_30,n495_sum1_29}),
    .CI(n494_co1_28), .CYINIT(1'b0), .DI({n468_ch1_32_m,n466_ch1_31_m,n464_ch1_30_m,n462_ch1_29_m}), .S({n467_ch1_32_p,n465_ch1_31_p,n463_ch1_30_p,n461_ch1_29_p}));
  (* RLOC = "X0Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_21_15_12 (
    .CO({n510_co1_36,n508_co1_35,n506_co1_34,n504_co1_33}), .O({n509_sum1_36,n507_sum1_35,n505_sum1_34,n503_sum1_33}),
    .CI(n502_co1_32), .CYINIT(1'b0), .DI({n476_ch1_36_m,n474_ch1_35_m,n472_ch1_34_m,n470_ch1_33_m}), .S({n475_ch1_36_p,n473_ch1_35_p,n471_ch1_34_p,n469_ch1_33_p}));
  wire cy_1_21_15_16_pad_o1, cy_1_21_15_16_pad_c1;
  wire cy_1_21_15_16_pad_o2, cy_1_21_15_16_pad_c2;
  wire cy_1_21_15_16_pad_o3, cy_1_21_15_16_pad_c3;
  (* RLOC = "X0Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_21_15_16 (
    .CO({cy_1_21_15_16_pad_c3,cy_1_21_15_16_pad_c2,cy_1_21_15_16_pad_c1,n512_co1_37}), .O({cy_1_21_15_16_pad_o3,cy_1_21_15_16_pad_o2,cy_1_21_15_16_pad_o1,n511_sum1_37}),
    .CI(n510_co1_36), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n478_ch1_37_m}), .S({n5_R2x1_0,n3_R2x1_0,n1_R1x2_0,n477_ch1_37_p}));
  (* RLOC = "X1Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_0 (
    .CO({n562_co1_13,n560_co1_12,n558_co1_11,n556_co1_10}), .O({n561_sum1_13,n559_sum1_12,n557_sum1_11,n555_sum1_10}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n520_ch1_13_m,n518_ch1_12_m,n516_ch1_11_m,n514_ch1_10_m}), .S({n519_ch1_13_p,n517_ch1_12_p,n515_ch1_11_p,n513_ch1_10_p}));
  (* RLOC = "X1Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_4 (
    .CO({n570_co1_17,n568_co1_16,n566_co1_15,n564_co1_14}), .O({n569_sum1_17,n567_sum1_16,n565_sum1_15,n563_sum1_14}),
    .CI(n562_co1_13), .CYINIT(1'b0), .DI({n528_ch1_17_m,n526_ch1_16_m,n524_ch1_15_m,n522_ch1_14_m}), .S({n527_ch1_17_p,n525_ch1_16_p,n523_ch1_15_p,n521_ch1_14_p}));
  (* RLOC = "X1Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_8 (
    .CO({n578_co1_21,n576_co1_20,n574_co1_19,n572_co1_18}), .O({n577_sum1_21,n575_sum1_20,n573_sum1_19,n571_sum1_18}),
    .CI(n570_co1_17), .CYINIT(1'b0), .DI({n536_ch1_21_m,n534_ch1_20_m,n532_ch1_19_m,n530_ch1_18_m}), .S({n535_ch1_21_p,n533_ch1_20_p,n531_ch1_19_p,n529_ch1_18_p}));
  (* RLOC = "X1Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_12 (
    .CO({n586_co1_25,n584_co1_24,n582_co1_23,n580_co1_22}), .O({n585_sum1_25,n583_sum1_24,n581_sum1_23,n579_sum1_22}),
    .CI(n578_co1_21), .CYINIT(1'b0), .DI({n544_ch1_25_m,n542_ch1_24_m,n540_ch1_23_m,n538_ch1_22_m}), .S({n543_ch1_25_p,n541_ch1_24_p,n539_ch1_23_p,n537_ch1_22_p}));
  (* RLOC = "X1Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_16 (
    .CO({n594_co1_29,n592_co1_28,n590_co1_27,n588_co1_26}), .O({n593_sum1_29,n591_sum1_28,n589_sum1_27,n587_sum1_26}),
    .CI(n586_co1_25), .CYINIT(1'b0), .DI({n552_ch1_29_m,n550_ch1_28_m,n548_ch1_27_m,n546_ch1_26_m}), .S({n551_ch1_29_p,n549_ch1_28_p,n547_ch1_27_p,n545_ch1_26_p}));
  wire cy_1_10_19_20_pad_o1, cy_1_10_19_20_pad_c1;
  wire cy_1_10_19_20_pad_o2, cy_1_10_19_20_pad_c2;
  wire cy_1_10_19_20_pad_o3, cy_1_10_19_20_pad_c3;
  (* RLOC = "X1Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_10_19_20 (
    .CO({cy_1_10_19_20_pad_c3,cy_1_10_19_20_pad_c2,cy_1_10_19_20_pad_c1,n596_co1_30}), .O({cy_1_10_19_20_pad_o3,cy_1_10_19_20_pad_o2,cy_1_10_19_20_pad_o1,n595_sum1_30}),
    .CI(n594_co1_29), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n554_ch1_30_m}), .S({n11_R2x2_0,n9_R2x1_0,n7_R2x1_0,n553_ch1_30_p}));
  (* RLOC = "X2Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_0 (
    .CO({n646_co1_16,n644_co1_15,n642_co1_14,n640_co1_13}), .O({n645_sum1_16,n643_sum1_15,n641_sum1_14,n639_sum1_13}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n604_ch1_16_m,n602_ch1_15_m,n600_ch1_14_m,n598_ch1_13_m}), .S({n603_ch1_16_p,n601_ch1_15_p,n599_ch1_14_p,n597_ch1_13_p}));
  (* RLOC = "X2Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_4 (
    .CO({n654_co1_20,n652_co1_19,n650_co1_18,n648_co1_17}), .O({n653_sum1_20,n651_sum1_19,n649_sum1_18,n647_sum1_17}),
    .CI(n646_co1_16), .CYINIT(1'b0), .DI({n612_ch1_20_m,n610_ch1_19_m,n608_ch1_18_m,n606_ch1_17_m}), .S({n611_ch1_20_p,n609_ch1_19_p,n607_ch1_18_p,n605_ch1_17_p}));
  (* RLOC = "X2Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_8 (
    .CO({n662_co1_24,n660_co1_23,n658_co1_22,n656_co1_21}), .O({n661_sum1_24,n659_sum1_23,n657_sum1_22,n655_sum1_21}),
    .CI(n654_co1_20), .CYINIT(1'b0), .DI({n620_ch1_24_m,n618_ch1_23_m,n616_ch1_22_m,n614_ch1_21_m}), .S({n619_ch1_24_p,n617_ch1_23_p,n615_ch1_22_p,n613_ch1_21_p}));
  (* RLOC = "X2Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_12 (
    .CO({n670_co1_28,n668_co1_27,n666_co1_26,n664_co1_25}), .O({n669_sum1_28,n667_sum1_27,n665_sum1_26,n663_sum1_25}),
    .CI(n662_co1_24), .CYINIT(1'b0), .DI({n628_ch1_28_m,n626_ch1_27_m,n624_ch1_26_m,n622_ch1_25_m}), .S({n627_ch1_28_p,n625_ch1_27_p,n623_ch1_26_p,n621_ch1_25_p}));
  (* RLOC = "X2Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_16 (
    .CO({n678_co1_32,n676_co1_31,n674_co1_30,n672_co1_29}), .O({n677_sum1_32,n675_sum1_31,n673_sum1_30,n671_sum1_29}),
    .CI(n670_co1_28), .CYINIT(1'b0), .DI({n636_ch1_32_m,n634_ch1_31_m,n632_ch1_30_m,n630_ch1_29_m}), .S({n635_ch1_32_p,n633_ch1_31_p,n631_ch1_30_p,n629_ch1_29_p}));
  wire cy_1_13_19_20_pad_o1, cy_1_13_19_20_pad_c1;
  wire cy_1_13_19_20_pad_o2, cy_1_13_19_20_pad_c2;
  wire cy_1_13_19_20_pad_o3, cy_1_13_19_20_pad_c3;
  (* RLOC = "X2Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_13_19_20 (
    .CO({cy_1_13_19_20_pad_c3,cy_1_13_19_20_pad_c2,cy_1_13_19_20_pad_c1,n680_co1_33}), .O({cy_1_13_19_20_pad_o3,cy_1_13_19_20_pad_o2,cy_1_13_19_20_pad_o1,n679_sum1_33}),
    .CI(n678_co1_32), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n638_ch1_33_m}), .S({n17_R2x2_2,n15_R2x2_0,n13_R2x2_2,n637_ch1_33_p}));
  (* RLOC = "X3Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_0 (
    .CO({n730_co1_18,n728_co1_17,n726_co1_16,n724_co1_15}), .O({n729_sum1_18,n727_sum1_17,n725_sum1_16,n723_sum1_15}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n688_ch1_18_m,n686_ch1_17_m,n684_ch1_16_m,n682_ch1_15_m}), .S({n687_ch1_18_p,n685_ch1_17_p,n683_ch1_16_p,n681_ch1_15_p}));
  (* RLOC = "X3Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_4 (
    .CO({n738_co1_22,n736_co1_21,n734_co1_20,n732_co1_19}), .O({n737_sum1_22,n735_sum1_21,n733_sum1_20,n731_sum1_19}),
    .CI(n730_co1_18), .CYINIT(1'b0), .DI({n696_ch1_22_m,n694_ch1_21_m,n692_ch1_20_m,n690_ch1_19_m}), .S({n695_ch1_22_p,n693_ch1_21_p,n691_ch1_20_p,n689_ch1_19_p}));
  (* RLOC = "X3Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_8 (
    .CO({n746_co1_26,n744_co1_25,n742_co1_24,n740_co1_23}), .O({n745_sum1_26,n743_sum1_25,n741_sum1_24,n739_sum1_23}),
    .CI(n738_co1_22), .CYINIT(1'b0), .DI({n704_ch1_26_m,n702_ch1_25_m,n700_ch1_24_m,n698_ch1_23_m}), .S({n703_ch1_26_p,n701_ch1_25_p,n699_ch1_24_p,n697_ch1_23_p}));
  (* RLOC = "X3Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_12 (
    .CO({n754_co1_30,n752_co1_29,n750_co1_28,n748_co1_27}), .O({n753_sum1_30,n751_sum1_29,n749_sum1_28,n747_sum1_27}),
    .CI(n746_co1_26), .CYINIT(1'b0), .DI({n712_ch1_30_m,n710_ch1_29_m,n708_ch1_28_m,n706_ch1_27_m}), .S({n711_ch1_30_p,n709_ch1_29_p,n707_ch1_28_p,n705_ch1_27_p}));
  (* RLOC = "X3Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_16 (
    .CO({n762_co1_34,n760_co1_33,n758_co1_32,n756_co1_31}), .O({n761_sum1_34,n759_sum1_33,n757_sum1_32,n755_sum1_31}),
    .CI(n754_co1_30), .CYINIT(1'b0), .DI({n720_ch1_34_m,n718_ch1_33_m,n716_ch1_32_m,n714_ch1_31_m}), .S({n719_ch1_34_p,n717_ch1_33_p,n715_ch1_32_p,n713_ch1_31_p}));
  wire cy_1_15_19_20_pad_o1, cy_1_15_19_20_pad_c1;
  wire cy_1_15_19_20_pad_o2, cy_1_15_19_20_pad_c2;
  wire cy_1_15_19_20_pad_o3, cy_1_15_19_20_pad_c3;
  (* RLOC = "X3Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_15_19_20 (
    .CO({cy_1_15_19_20_pad_c3,cy_1_15_19_20_pad_c2,cy_1_15_19_20_pad_c1,n764_co1_35}), .O({cy_1_15_19_20_pad_o3,cy_1_15_19_20_pad_o2,cy_1_15_19_20_pad_o1,n763_sum1_35}),
    .CI(n762_co1_34), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n722_ch1_35_m}), .S({n23_R2x3_0,n21_R2x2_2,n19_R2x2_0,n721_ch1_35_p}));
  (* RLOC = "X4Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_0 (
    .CO({n814_co1_23,n812_co1_22,n810_co1_21,n808_co1_20}), .O({n813_sum1_23,n811_sum1_22,n809_sum1_21,n807_sum1_20}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n772_ch1_23_m,n770_ch1_22_m,n768_ch1_21_m,n766_ch1_20_m}), .S({n771_ch1_23_p,n769_ch1_22_p,n767_ch1_21_p,n765_ch1_20_p}));
  (* RLOC = "X4Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_4 (
    .CO({n822_co1_27,n820_co1_26,n818_co1_25,n816_co1_24}), .O({n821_sum1_27,n819_sum1_26,n817_sum1_25,n815_sum1_24}),
    .CI(n814_co1_23), .CYINIT(1'b0), .DI({n780_ch1_27_m,n778_ch1_26_m,n776_ch1_25_m,n774_ch1_24_m}), .S({n779_ch1_27_p,n777_ch1_26_p,n775_ch1_25_p,n773_ch1_24_p}));
  (* RLOC = "X4Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_8 (
    .CO({n830_co1_31,n828_co1_30,n826_co1_29,n824_co1_28}), .O({n829_sum1_31,n827_sum1_30,n825_sum1_29,n823_sum1_28}),
    .CI(n822_co1_27), .CYINIT(1'b0), .DI({n788_ch1_31_m,n786_ch1_30_m,n784_ch1_29_m,n782_ch1_28_m}), .S({n787_ch1_31_p,n785_ch1_30_p,n783_ch1_29_p,n781_ch1_28_p}));
  (* RLOC = "X4Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_12 (
    .CO({n838_co1_35,n836_co1_34,n834_co1_33,n832_co1_32}), .O({n837_sum1_35,n835_sum1_34,n833_sum1_33,n831_sum1_32}),
    .CI(n830_co1_31), .CYINIT(1'b0), .DI({n796_ch1_35_m,n794_ch1_34_m,n792_ch1_33_m,n790_ch1_32_m}), .S({n795_ch1_35_p,n793_ch1_34_p,n791_ch1_33_p,n789_ch1_32_p}));
  (* RLOC = "X4Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_16 (
    .CO({n846_co1_39,n844_co1_38,n842_co1_37,n840_co1_36}), .O({n845_sum1_39,n843_sum1_38,n841_sum1_37,n839_sum1_36}),
    .CI(n838_co1_35), .CYINIT(1'b0), .DI({n804_ch1_39_m,n802_ch1_38_m,n800_ch1_37_m,n798_ch1_36_m}), .S({n803_ch1_39_p,n801_ch1_38_p,n799_ch1_37_p,n797_ch1_36_p}));
  wire cy_1_20_19_20_pad_o1, cy_1_20_19_20_pad_c1;
  wire cy_1_20_19_20_pad_o2, cy_1_20_19_20_pad_c2;
  wire cy_1_20_19_20_pad_o3, cy_1_20_19_20_pad_c3;
  (* RLOC = "X4Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_1_20_19_20 (
    .CO({cy_1_20_19_20_pad_c3,cy_1_20_19_20_pad_c2,cy_1_20_19_20_pad_c1,n848_co1_40}), .O({cy_1_20_19_20_pad_o3,cy_1_20_19_20_pad_o2,cy_1_20_19_20_pad_o1,n847_sum1_40}),
    .CI(n846_co1_39), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n806_ch1_40_m}), .S({n28_R3x2_0,n27_R2x3_4,n25_R2x3_2,n805_ch1_40_p}));
  (* RLOC = "X5Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_0 (
    .CO({n990_co2_13,n988_co2_12,n986_co2_11,n984_co2_10}), .O({n989_sum2_13,n987_sum2_12,n985_sum2_11,n983_sum2_10}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n924_ch2_13_m,n922_ch2_12_m,n920_ch2_11_m,n918_ch2_10_m}), .S({n923_ch2_13_p,n921_ch2_12_p,n919_ch2_11_p,n917_ch2_10_p}));
  (* RLOC = "X5Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_4 (
    .CO({n998_co2_17,n996_co2_16,n994_co2_15,n992_co2_14}), .O({n997_sum2_17,n995_sum2_16,n993_sum2_15,n991_sum2_14}),
    .CI(n990_co2_13), .CYINIT(1'b0), .DI({n932_ch2_17_m,n930_ch2_16_m,n928_ch2_15_m,n926_ch2_14_m}), .S({n931_ch2_17_p,n929_ch2_16_p,n927_ch2_15_p,n925_ch2_14_p}));
  (* RLOC = "X5Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_8 (
    .CO({n1006_co2_21,n1004_co2_20,n1002_co2_19,n1000_co2_18}), .O({n1005_sum2_21,n1003_sum2_20,n1001_sum2_19,n999_sum2_18}),
    .CI(n998_co2_17), .CYINIT(1'b0), .DI({n940_ch2_21_m,n938_ch2_20_m,n936_ch2_19_m,n934_ch2_18_m}), .S({n939_ch2_21_p,n937_ch2_20_p,n935_ch2_19_p,n933_ch2_18_p}));
  (* RLOC = "X5Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_12 (
    .CO({n1014_co2_25,n1012_co2_24,n1010_co2_23,n1008_co2_22}), .O({n1013_sum2_25,n1011_sum2_24,n1009_sum2_23,n1007_sum2_22}),
    .CI(n1006_co2_21), .CYINIT(1'b0), .DI({n948_ch2_25_m,n946_ch2_24_m,n944_ch2_23_m,n942_ch2_22_m}), .S({n947_ch2_25_p,n945_ch2_24_p,n943_ch2_23_p,n941_ch2_22_p}));
  (* RLOC = "X5Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_16 (
    .CO({n1022_co2_29,n1020_co2_28,n1018_co2_27,n1016_co2_26}), .O({n1021_sum2_29,n1019_sum2_28,n1017_sum2_27,n1015_sum2_26}),
    .CI(n1014_co2_25), .CYINIT(1'b0), .DI({n956_ch2_29_m,n954_ch2_28_m,n952_ch2_27_m,n950_ch2_26_m}), .S({n955_ch2_29_p,n953_ch2_28_p,n951_ch2_27_p,n949_ch2_26_p}));
  (* RLOC = "X5Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_20 (
    .CO({n1030_co2_33,n1028_co2_32,n1026_co2_31,n1024_co2_30}), .O({n1029_sum2_33,n1027_sum2_32,n1025_sum2_31,n1023_sum2_30}),
    .CI(n1022_co2_29), .CYINIT(1'b0), .DI({n964_ch2_33_m,n962_ch2_32_m,n960_ch2_31_m,n958_ch2_30_m}), .S({n963_ch2_33_p,n961_ch2_32_p,n959_ch2_31_p,n957_ch2_30_p}));
  (* RLOC = "X5Y6", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_24 (
    .CO({n1038_co2_37,n1036_co2_36,n1034_co2_35,n1032_co2_34}), .O({n1037_sum2_37,n1035_sum2_36,n1033_sum2_35,n1031_sum2_34}),
    .CI(n1030_co2_33), .CYINIT(1'b0), .DI({n972_ch2_37_m,n970_ch2_36_m,n968_ch2_35_m,n966_ch2_34_m}), .S({n971_ch2_37_p,n969_ch2_36_p,n967_ch2_35_p,n965_ch2_34_p}));
  (* RLOC = "X5Y7", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_28 (
    .CO({n1046_co2_41,n1044_co2_40,n1042_co2_39,n1040_co2_38}), .O({n1045_sum2_41,n1043_sum2_40,n1041_sum2_39,n1039_sum2_38}),
    .CI(n1038_co2_37), .CYINIT(1'b0), .DI({n980_ch2_41_m,n978_ch2_40_m,n976_ch2_39_m,n974_ch2_38_m}), .S({n979_ch2_41_p,n977_ch2_40_p,n975_ch2_39_p,n973_ch2_38_p}));
  wire cy_2_10_31_32_pad_o1, cy_2_10_31_32_pad_c1;
  wire cy_2_10_31_32_pad_o2, cy_2_10_31_32_pad_c2;
  wire cy_2_10_31_32_pad_o3, cy_2_10_31_32_pad_c3;
  (* RLOC = "X5Y8", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_10_31_32 (
    .CO({cy_2_10_31_32_pad_c3,cy_2_10_31_32_pad_c2,cy_2_10_31_32_pad_c1,n1048_co2_42}), .O({cy_2_10_31_32_pad_o3,cy_2_10_31_32_pad_o2,cy_2_10_31_32_pad_o1,n1047_sum2_42}),
    .CI(n1046_co2_41), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n982_ch2_42_m}), .S({n33_R3x2_0,n32_R3x2_4,n30_R3x2_2,n981_ch2_42_p}));
  (* RLOC = "X6Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_0 (
    .CO({n1138_co2_8,n1136_co2_7,n1134_co2_6,n1132_co2_5}), .O({n1137_sum2_8,n1135_sum2_7,n1133_sum2_6,n1131_sum2_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1056_ch2_8_m,n1054_ch2_7_m,n1052_ch2_6_m,n1050_ch2_5_m}), .S({n1055_ch2_8_p,n1053_ch2_7_p,n1051_ch2_6_p,n1049_ch2_5_p}));
  (* RLOC = "X6Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_4 (
    .CO({n1146_co2_12,n1144_co2_11,n1142_co2_10,n1140_co2_9}), .O({n1145_sum2_12,n1143_sum2_11,n1141_sum2_10,n1139_sum2_9}),
    .CI(n1138_co2_8), .CYINIT(1'b0), .DI({n1064_ch2_12_m,n1062_ch2_11_m,n1060_ch2_10_m,n1058_ch2_9_m}), .S({n1063_ch2_12_p,n1061_ch2_11_p,n1059_ch2_10_p,n1057_ch2_9_p}));
  (* RLOC = "X6Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_8 (
    .CO({n1154_co2_16,n1152_co2_15,n1150_co2_14,n1148_co2_13}), .O({n1153_sum2_16,n1151_sum2_15,n1149_sum2_14,n1147_sum2_13}),
    .CI(n1146_co2_12), .CYINIT(1'b0), .DI({n1072_ch2_16_m,n1070_ch2_15_m,n1068_ch2_14_m,n1066_ch2_13_m}), .S({n1071_ch2_16_p,n1069_ch2_15_p,n1067_ch2_14_p,n1065_ch2_13_p}));
  (* RLOC = "X6Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_12 (
    .CO({n1162_co2_20,n1160_co2_19,n1158_co2_18,n1156_co2_17}), .O({n1161_sum2_20,n1159_sum2_19,n1157_sum2_18,n1155_sum2_17}),
    .CI(n1154_co2_16), .CYINIT(1'b0), .DI({n1080_ch2_20_m,n1078_ch2_19_m,n1076_ch2_18_m,n1074_ch2_17_m}), .S({n1079_ch2_20_p,n1077_ch2_19_p,n1075_ch2_18_p,n1073_ch2_17_p}));
  (* RLOC = "X6Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_16 (
    .CO({n1170_co2_24,n1168_co2_23,n1166_co2_22,n1164_co2_21}), .O({n1169_sum2_24,n1167_sum2_23,n1165_sum2_22,n1163_sum2_21}),
    .CI(n1162_co2_20), .CYINIT(1'b0), .DI({n1088_ch2_24_m,n1086_ch2_23_m,n1084_ch2_22_m,n1082_ch2_21_m}), .S({n1087_ch2_24_p,n1085_ch2_23_p,n1083_ch2_22_p,n1081_ch2_21_p}));
  (* RLOC = "X6Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_20 (
    .CO({n1178_co2_28,n1176_co2_27,n1174_co2_26,n1172_co2_25}), .O({n1177_sum2_28,n1175_sum2_27,n1173_sum2_26,n1171_sum2_25}),
    .CI(n1170_co2_24), .CYINIT(1'b0), .DI({n1096_ch2_28_m,n1094_ch2_27_m,n1092_ch2_26_m,n1090_ch2_25_m}), .S({n1095_ch2_28_p,n1093_ch2_27_p,n1091_ch2_26_p,n1089_ch2_25_p}));
  (* RLOC = "X6Y6", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_24 (
    .CO({n1186_co2_32,n1184_co2_31,n1182_co2_30,n1180_co2_29}), .O({n1185_sum2_32,n1183_sum2_31,n1181_sum2_30,n1179_sum2_29}),
    .CI(n1178_co2_28), .CYINIT(1'b0), .DI({n1104_ch2_32_m,n1102_ch2_31_m,n1100_ch2_30_m,n1098_ch2_29_m}), .S({n1103_ch2_32_p,n1101_ch2_31_p,n1099_ch2_30_p,n1097_ch2_29_p}));
  (* RLOC = "X6Y7", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_28 (
    .CO({n1194_co2_36,n1192_co2_35,n1190_co2_34,n1188_co2_33}), .O({n1193_sum2_36,n1191_sum2_35,n1189_sum2_34,n1187_sum2_33}),
    .CI(n1186_co2_32), .CYINIT(1'b0), .DI({n1112_ch2_36_m,n1110_ch2_35_m,n1108_ch2_34_m,n1106_ch2_33_m}), .S({n1111_ch2_36_p,n1109_ch2_35_p,n1107_ch2_34_p,n1105_ch2_33_p}));
  (* RLOC = "X6Y8", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_32 (
    .CO({n1202_co2_40,n1200_co2_39,n1198_co2_38,n1196_co2_37}), .O({n1201_sum2_40,n1199_sum2_39,n1197_sum2_38,n1195_sum2_37}),
    .CI(n1194_co2_36), .CYINIT(1'b0), .DI({n1120_ch2_40_m,n1118_ch2_39_m,n1116_ch2_38_m,n1114_ch2_37_m}), .S({n1119_ch2_40_p,n1117_ch2_39_p,n1115_ch2_38_p,n1113_ch2_37_p}));
  (* RLOC = "X6Y9", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_36 (
    .CO({n1210_co2_44,n1208_co2_43,n1206_co2_42,n1204_co2_41}), .O({n1209_sum2_44,n1207_sum2_43,n1205_sum2_42,n1203_sum2_41}),
    .CI(n1202_co2_40), .CYINIT(1'b0), .DI({n1128_ch2_44_m,n1126_ch2_43_m,n1124_ch2_42_m,n1122_ch2_41_m}), .S({n1127_ch2_44_p,n1125_ch2_43_p,n1123_ch2_42_p,n1121_ch2_41_p}));
  wire cy_2_5_39_40_pad_o1, cy_2_5_39_40_pad_c1;
  wire cy_2_5_39_40_pad_o2, cy_2_5_39_40_pad_c2;
  wire cy_2_5_39_40_pad_o3, cy_2_5_39_40_pad_c3;
  (* RLOC = "X6Y10", U_SET = "sff_mult_24x24" *) CARRY4 cy_2_5_39_40 (
    .CO({cy_2_5_39_40_pad_c3,cy_2_5_39_40_pad_c2,cy_2_5_39_40_pad_c1,n1212_co2_45}), .O({cy_2_5_39_40_pad_o3,cy_2_5_39_40_pad_o2,cy_2_5_39_40_pad_o1,n1211_sum2_45}),
    .CI(n1210_co2_44), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n1130_ch2_45_m}), .S({n38_R3x2_0,n37_R3x2_4,n35_R3x2_2,n1129_ch2_45_p}));
  (* RLOC = "X7Y0", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_0 (
    .CO({n1316_co3_7,n1314_co3_6,n1312_co3_5,n1310_co3_4}), .O({n1315_sum3_7,n1313_sum3_6,n1311_sum3_5,n1309_sum3_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1228_ch3_7_m,n1226_ch3_6_m,n1224_ch3_5_m,n1222_ch3_4_m}), .S({n1227_ch3_7_p,n1225_ch3_6_p,n1223_ch3_5_p,n1221_ch3_4_p}));
  (* RLOC = "X7Y1", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_4 (
    .CO({n1324_co3_11,n1322_co3_10,n1320_co3_9,n1318_co3_8}), .O({n1323_sum3_11,n1321_sum3_10,n1319_sum3_9,n1317_sum3_8}),
    .CI(n1316_co3_7), .CYINIT(1'b0), .DI({n1236_ch3_11_m,n1234_ch3_10_m,n1232_ch3_9_m,n1230_ch3_8_m}), .S({n1235_ch3_11_p,n1233_ch3_10_p,n1231_ch3_9_p,n1229_ch3_8_p}));
  (* RLOC = "X7Y2", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_8 (
    .CO({n1332_co3_15,n1330_co3_14,n1328_co3_13,n1326_co3_12}), .O({n1331_sum3_15,n1329_sum3_14,n1327_sum3_13,n1325_sum3_12}),
    .CI(n1324_co3_11), .CYINIT(1'b0), .DI({n1244_ch3_15_m,n1242_ch3_14_m,n1240_ch3_13_m,n1238_ch3_12_m}), .S({n1243_ch3_15_p,n1241_ch3_14_p,n1239_ch3_13_p,n1237_ch3_12_p}));
  (* RLOC = "X7Y3", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_12 (
    .CO({n1340_co3_19,n1338_co3_18,n1336_co3_17,n1334_co3_16}), .O({n1339_sum3_19,n1337_sum3_18,n1335_sum3_17,n1333_sum3_16}),
    .CI(n1332_co3_15), .CYINIT(1'b0), .DI({n1252_ch3_19_m,n1250_ch3_18_m,n1248_ch3_17_m,n1246_ch3_16_m}), .S({n1251_ch3_19_p,n1249_ch3_18_p,n1247_ch3_17_p,n1245_ch3_16_p}));
  (* RLOC = "X7Y4", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_16 (
    .CO({n1348_co3_23,n1346_co3_22,n1344_co3_21,n1342_co3_20}), .O({n1347_sum3_23,n1345_sum3_22,n1343_sum3_21,n1341_sum3_20}),
    .CI(n1340_co3_19), .CYINIT(1'b0), .DI({n1260_ch3_23_m,n1258_ch3_22_m,n1256_ch3_21_m,n1254_ch3_20_m}), .S({n1259_ch3_23_p,n1257_ch3_22_p,n1255_ch3_21_p,n1253_ch3_20_p}));
  (* RLOC = "X7Y5", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_20 (
    .CO({n1356_co3_27,n1354_co3_26,n1352_co3_25,n1350_co3_24}), .O({n1355_sum3_27,n1353_sum3_26,n1351_sum3_25,n1349_sum3_24}),
    .CI(n1348_co3_23), .CYINIT(1'b0), .DI({n1268_ch3_27_m,n1266_ch3_26_m,n1264_ch3_25_m,n1262_ch3_24_m}), .S({n1267_ch3_27_p,n1265_ch3_26_p,n1263_ch3_25_p,n1261_ch3_24_p}));
  (* RLOC = "X7Y6", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_24 (
    .CO({n1364_co3_31,n1362_co3_30,n1360_co3_29,n1358_co3_28}), .O({n1363_sum3_31,n1361_sum3_30,n1359_sum3_29,n1357_sum3_28}),
    .CI(n1356_co3_27), .CYINIT(1'b0), .DI({n1276_ch3_31_m,n1274_ch3_30_m,n1272_ch3_29_m,n1270_ch3_28_m}), .S({n1275_ch3_31_p,n1273_ch3_30_p,n1271_ch3_29_p,n1269_ch3_28_p}));
  (* RLOC = "X7Y7", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_28 (
    .CO({n1372_co3_35,n1370_co3_34,n1368_co3_33,n1366_co3_32}), .O({n1371_sum3_35,n1369_sum3_34,n1367_sum3_33,n1365_sum3_32}),
    .CI(n1364_co3_31), .CYINIT(1'b0), .DI({n1284_ch3_35_m,n1282_ch3_34_m,n1280_ch3_33_m,n1278_ch3_32_m}), .S({n1283_ch3_35_p,n1281_ch3_34_p,n1279_ch3_33_p,n1277_ch3_32_p}));
  (* RLOC = "X7Y8", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_32 (
    .CO({n1380_co3_39,n1378_co3_38,n1376_co3_37,n1374_co3_36}), .O({n1379_sum3_39,n1377_sum3_38,n1375_sum3_37,n1373_sum3_36}),
    .CI(n1372_co3_35), .CYINIT(1'b0), .DI({n1292_ch3_39_m,n1290_ch3_38_m,n1288_ch3_37_m,n1286_ch3_36_m}), .S({n1291_ch3_39_p,n1289_ch3_38_p,n1287_ch3_37_p,n1285_ch3_36_p}));
  (* RLOC = "X7Y9", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_36 (
    .CO({n1388_co3_43,n1386_co3_42,n1384_co3_41,n1382_co3_40}), .O({n1387_sum3_43,n1385_sum3_42,n1383_sum3_41,n1381_sum3_40}),
    .CI(n1380_co3_39), .CYINIT(1'b0), .DI({n1300_ch3_43_m,n1298_ch3_42_m,n1296_ch3_41_m,n1294_ch3_40_m}), .S({n1299_ch3_43_p,n1297_ch3_42_p,n1295_ch3_41_p,n1293_ch3_40_p}));
  (* RLOC = "X7Y10", U_SET = "sff_mult_24x24" *) CARRY4 cy_3_4_43_40 (
    .CO({n1396_co3_47,n1394_co3_46,n1392_co3_45,n1390_co3_44}), .O({n1395_sum3_47,n1393_sum3_46,n1391_sum3_45,n1389_sum3_44}),
    .CI(n1388_co3_43), .CYINIT(1'b0), .DI({n1308_ch3_47_m,n1306_ch3_46_m,n1304_ch3_45_m,n1302_ch3_44_m}), .S({n1307_ch3_47_p,n1305_ch3_46_p,n1303_ch3_45_p,n1301_ch3_44_p}));
  assign r[0] = n53_R3x3_0;
  assign r[1] = n54_R3x3_1;
  assign r[2] = n55_R3x3_2;
  assign r[3] = n175_C2o1g_0;
  assign r[4] = n1309_sum3_4;
  assign r[5] = n1311_sum3_5;
  assign r[6] = n1313_sum3_6;
  assign r[7] = n1315_sum3_7;
  assign r[8] = n1317_sum3_8;
  assign r[9] = n1319_sum3_9;
  assign r[10] = n1321_sum3_10;
  assign r[11] = n1323_sum3_11;
  assign r[12] = n1325_sum3_12;
  assign r[13] = n1327_sum3_13;
  assign r[14] = n1329_sum3_14;
  assign r[15] = n1331_sum3_15;
  assign r[16] = n1333_sum3_16;
  assign r[17] = n1335_sum3_17;
  assign r[18] = n1337_sum3_18;
  assign r[19] = n1339_sum3_19;
  assign r[20] = n1341_sum3_20;
  assign r[21] = n1343_sum3_21;
  assign r[22] = n1345_sum3_22;
  assign r[23] = n1347_sum3_23;
  assign r[24] = n1349_sum3_24;
  assign r[25] = n1351_sum3_25;
  assign r[26] = n1353_sum3_26;
  assign r[27] = n1355_sum3_27;
  assign r[28] = n1357_sum3_28;
  assign r[29] = n1359_sum3_29;
  assign r[30] = n1361_sum3_30;
  assign r[31] = n1363_sum3_31;
  assign r[32] = n1365_sum3_32;
  assign r[33] = n1367_sum3_33;
  assign r[34] = n1369_sum3_34;
  assign r[35] = n1371_sum3_35;
  assign r[36] = n1373_sum3_36;
  assign r[37] = n1375_sum3_37;
  assign r[38] = n1377_sum3_38;
  assign r[39] = n1379_sum3_39;
  assign r[40] = n1381_sum3_40;
  assign r[41] = n1383_sum3_41;
  assign r[42] = n1385_sum3_42;
  assign r[43] = n1387_sum3_43;
  assign r[44] = n1389_sum3_44;
  assign r[45] = n1391_sum3_45;
  assign r[46] = n1393_sum3_46;
  assign r[47] = n1395_sum3_47;
endmodule
