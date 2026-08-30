// SliceForge: ILP-based slice-granular multiplier
// 24 x 24, 416 LUT sites, 83 CARRY4
module sfl_rpm_mult_24x24 (
  input  wire [23:0] a,
  input  wire [23:0] b,
  output wire [47:0] r);
  wire n1_R1x1_0;
  wire n2_R1x2_0;
  wire n3_R1x2_1;
  wire n4_R1x2_0;
  wire n5_R1x2_1;
  wire n6_R1x2_0;
  wire n7_R1x2_1;
  wire n8_R2x1_0;
  wire n9_R2x1_1;
  wire n10_R2x1_0;
  wire n11_R2x1_1;
  wire n12_R2x1_0;
  wire n13_R2x1_1;
  wire n14_R2x1_0;
  wire n15_R2x1_1;
  wire n16_R2x1_0;
  wire n17_R2x1_1;
  wire n18_R2x1_0;
  wire n19_R2x1_1;
  wire n20_R2x1_0;
  wire n21_R2x1_1;
  wire n22_R2x1_0;
  wire n23_R2x1_1;
  wire n24_R2x3_0;
  wire n25_R2x3_1;
  wire n26_R2x3_2;
  wire n27_R2x3_3;
  wire n28_R2x3_4;
  wire n29_R2x3_0;
  wire n30_R2x3_1;
  wire n31_R2x3_2;
  wire n32_R2x3_3;
  wire n33_R2x3_4;
  wire n34_R2x3_0;
  wire n35_R2x3_1;
  wire n36_R2x3_2;
  wire n37_R2x3_3;
  wire n38_R2x3_4;
  wire n39_R3x2_0;
  wire n40_R3x2_1;
  wire n41_R3x2_2;
  wire n42_R3x2_3;
  wire n43_R3x2_4;
  wire n44_R3x2_0;
  wire n45_R3x2_1;
  wire n46_R3x2_2;
  wire n47_R3x2_3;
  wire n48_R3x2_4;
  wire n49_R3x2_0;
  wire n50_R3x2_1;
  wire n51_R3x2_2;
  wire n52_R3x2_3;
  wire n53_R3x2_4;
  wire n54_R3x3_0;
  wire n55_R3x3_1;
  wire n56_R3x3_2;
  wire n57_R3x3_3;
  wire n58_R3x3_4;
  wire n59_R3x3_5;
  wire n60_R3x3_0;
  wire n61_R3x3_1;
  wire n62_R3x3_2;
  wire n63_R3x3_3;
  wire n64_R3x3_4;
  wire n65_R3x3_5;
  wire n66_R3x3_0;
  wire n67_R3x3_1;
  wire n68_R3x3_2;
  wire n69_R3x3_3;
  wire n70_R3x3_4;
  wire n71_R3x3_5;
  wire n72_R3x3_0;
  wire n73_R3x3_1;
  wire n74_R3x3_2;
  wire n75_R3x3_3;
  wire n76_R3x3_4;
  wire n77_R3x3_5;
  wire n78_R3x3_0;
  wire n79_R3x3_1;
  wire n80_R3x3_2;
  wire n81_R3x3_3;
  wire n82_R3x3_4;
  wire n83_R3x3_5;
  wire n84_R3x3_0;
  wire n85_R3x3_1;
  wire n86_R3x3_2;
  wire n87_R3x3_3;
  wire n88_R3x3_4;
  wire n89_R3x3_5;
  wire n90_R3x3_0;
  wire n91_R3x3_1;
  wire n92_R3x3_2;
  wire n93_R3x3_3;
  wire n94_R3x3_4;
  wire n95_R3x3_5;
  wire n96_R3x3_0;
  wire n97_R3x3_1;
  wire n98_R3x3_2;
  wire n99_R3x3_3;
  wire n100_R3x3_4;
  wire n101_R3x3_5;
  wire n102_R3x3_0;
  wire n103_R3x3_1;
  wire n104_R3x3_2;
  wire n105_R3x3_3;
  wire n106_R3x3_4;
  wire n107_R3x3_5;
  wire n108_R3x3_0;
  wire n109_R3x3_1;
  wire n110_R3x3_2;
  wire n111_R3x3_3;
  wire n112_R3x3_4;
  wire n113_R3x3_5;
  wire n114_ch0_8_p;
  wire n115_ch0_8_m;
  wire n116_ch0_9_p;
  wire n117_ch0_9_m;
  wire n118_ch0_10_p;
  wire n119_ch0_10_m;
  wire n120_ch0_11_p;
  wire n121_ch0_11_m;
  wire n122_ch0_12_p;
  wire n123_ch0_12_m;
  wire n124_ch0_13_p;
  wire n125_ch0_13_m;
  wire n126_ch0_14_p;
  wire n127_ch0_14_m;
  wire n128_ch0_15_p;
  wire n129_ch0_15_m;
  wire n130_ch0_16_p;
  wire n131_ch0_16_m;
  wire n132_ch0_17_p;
  wire n133_ch0_17_m;
  wire n134_ch0_18_p;
  wire n135_ch0_18_m;
  wire n136_ch0_19_p;
  wire n137_ch0_19_m;
  wire n138_ch0_20_p;
  wire n139_ch0_20_m;
  wire n140_ch0_21_p;
  wire n141_ch0_21_m;
  wire n142_ch0_22_p;
  wire n143_ch0_22_m;
  wire n144_ch0_23_p;
  wire n145_ch0_23_m;
  wire n146_ch0_24_p;
  wire n147_ch0_24_m;
  wire n148_ch0_25_p;
  wire n149_ch0_25_m;
  wire n150_ch0_26_p;
  wire n151_ch0_26_m;
  wire n152_ch0_27_p;
  wire n153_ch0_27_m;
  wire n154_ch0_28_p;
  wire n155_ch0_28_m;
  wire n156_ch0_29_p;
  wire n157_ch0_29_m;
  wire n158_ch0_30_p;
  wire n159_ch0_30_m;
  wire n160_ch0_31_p;
  wire n209_ch0_11_p;
  wire n210_ch0_11_m;
  wire n211_ch0_12_p;
  wire n212_ch0_12_m;
  wire n213_ch0_13_p;
  wire n214_ch0_13_m;
  wire n215_ch0_14_p;
  wire n216_ch0_14_m;
  wire n217_ch0_15_p;
  wire n218_ch0_15_m;
  wire n219_ch0_16_p;
  wire n220_ch0_16_m;
  wire n221_ch0_17_p;
  wire n222_ch0_17_m;
  wire n223_ch0_18_p;
  wire n224_ch0_18_m;
  wire n225_ch0_19_p;
  wire n226_ch0_19_m;
  wire n227_ch0_20_p;
  wire n228_ch0_20_m;
  wire n229_ch0_21_p;
  wire n230_ch0_21_m;
  wire n231_ch0_22_p;
  wire n232_ch0_22_m;
  wire n233_ch0_23_p;
  wire n234_ch0_23_m;
  wire n235_ch0_24_p;
  wire n236_ch0_24_m;
  wire n237_ch0_25_p;
  wire n238_ch0_25_m;
  wire n239_ch0_26_p;
  wire n240_ch0_26_m;
  wire n241_ch0_27_p;
  wire n242_ch0_27_m;
  wire n243_ch0_28_p;
  wire n244_ch0_28_m;
  wire n245_ch0_29_p;
  wire n246_ch0_29_m;
  wire n247_ch0_30_p;
  wire n248_ch0_30_m;
  wire n249_ch0_31_p;
  wire n250_ch0_31_m;
  wire n251_ch0_32_p;
  wire n252_ch0_32_m;
  wire n253_ch0_33_p;
  wire n254_ch0_33_m;
  wire n255_ch0_34_p;
  wire n256_ch0_34_m;
  wire n257_ch0_35_p;
  wire n258_ch0_35_m;
  wire n259_ch0_36_p;
  wire n260_ch0_36_m;
  wire n261_ch0_37_p;
  wire n262_ch0_37_m;
  wire n263_ch0_38_p;
  wire n320_ch0_12_p;
  wire n321_ch0_12_m;
  wire n322_ch0_13_p;
  wire n323_ch0_13_m;
  wire n324_ch0_14_p;
  wire n325_ch0_14_m;
  wire n326_ch0_15_p;
  wire n327_ch0_15_m;
  wire n328_ch0_16_p;
  wire n329_ch0_16_m;
  wire n330_ch0_17_p;
  wire n331_ch0_17_m;
  wire n332_ch0_18_p;
  wire n333_ch0_18_m;
  wire n334_ch0_19_p;
  wire n335_ch0_19_m;
  wire n336_ch0_20_p;
  wire n337_ch0_20_m;
  wire n338_ch0_21_p;
  wire n339_ch0_21_m;
  wire n340_ch0_22_p;
  wire n341_ch0_22_m;
  wire n342_ch0_23_p;
  wire n343_ch0_23_m;
  wire n344_ch0_24_p;
  wire n345_ch0_24_m;
  wire n346_ch0_25_p;
  wire n347_ch0_25_m;
  wire n348_ch0_26_p;
  wire n349_ch0_26_m;
  wire n350_ch0_27_p;
  wire n351_ch0_27_m;
  wire n352_ch0_28_p;
  wire n353_ch0_28_m;
  wire n354_ch0_29_p;
  wire n355_ch0_29_m;
  wire n356_ch0_30_p;
  wire n357_ch0_30_m;
  wire n358_ch0_31_p;
  wire n359_ch0_31_m;
  wire n360_ch0_32_p;
  wire n361_ch0_32_m;
  wire n362_ch0_33_p;
  wire n363_ch0_33_m;
  wire n364_ch0_34_p;
  wire n365_ch0_34_m;
  wire n366_ch0_35_p;
  wire n367_ch0_35_m;
  wire n368_ch0_36_p;
  wire n369_ch0_36_m;
  wire n370_ch0_37_p;
  wire n371_ch0_37_m;
  wire n372_ch0_38_p;
  wire n373_ch0_38_m;
  wire n374_ch0_39_p;
  wire n431_ch0_3_p;
  wire n432_ch0_3_m;
  wire n433_ch0_4_p;
  wire n434_ch0_4_m;
  wire n435_ch0_5_p;
  wire n436_ch0_5_m;
  wire n437_ch0_6_p;
  wire n438_ch0_6_m;
  wire n439_ch0_7_p;
  wire n440_ch0_7_m;
  wire n441_ch0_8_p;
  wire n442_ch0_8_m;
  wire n443_ch0_9_p;
  wire n444_ch0_9_m;
  wire n445_ch0_10_p;
  wire n446_ch0_10_m;
  wire n447_ch0_11_p;
  wire n448_ch0_11_m;
  wire n449_ch0_12_p;
  wire n450_ch0_12_m;
  wire n451_ch0_13_p;
  wire n452_ch0_13_m;
  wire n453_ch0_14_p;
  wire n454_ch0_14_m;
  wire n455_ch0_15_p;
  wire n456_ch0_15_m;
  wire n457_ch0_16_p;
  wire n458_ch0_16_m;
  wire n459_ch0_17_p;
  wire n460_ch0_17_m;
  wire n461_ch0_18_p;
  wire n462_ch0_18_m;
  wire n463_ch0_19_p;
  wire n464_ch0_19_m;
  wire n465_ch0_20_p;
  wire n466_ch0_20_m;
  wire n467_ch0_21_p;
  wire n468_ch0_21_m;
  wire n469_ch0_22_p;
  wire n470_ch0_22_m;
  wire n471_ch0_23_p;
  wire n472_ch0_23_m;
  wire n473_ch0_24_p;
  wire n474_ch0_24_m;
  wire n475_ch0_25_p;
  wire n476_ch0_25_m;
  wire n477_ch0_26_p;
  wire n478_ch0_26_m;
  wire n479_ch0_27_p;
  wire n480_ch0_27_m;
  wire n481_ch0_28_p;
  wire n482_ch0_28_m;
  wire n483_ch0_29_p;
  wire n484_ch0_29_m;
  wire n485_ch0_30_p;
  wire n486_ch0_30_m;
  wire n487_ch0_31_p;
  wire n488_ch0_31_m;
  wire n489_ch0_32_p;
  wire n490_ch0_32_m;
  wire n491_ch0_33_p;
  wire n492_ch0_33_m;
  wire n493_ch0_34_p;
  wire n558_ch0_13_p;
  wire n559_ch0_13_m;
  wire n560_ch0_14_p;
  wire n561_ch0_14_m;
  wire n562_ch0_15_p;
  wire n563_ch0_15_m;
  wire n564_ch0_16_p;
  wire n565_ch0_16_m;
  wire n566_ch0_17_p;
  wire n567_ch0_17_m;
  wire n568_ch0_18_p;
  wire n569_ch0_18_m;
  wire n570_ch0_19_p;
  wire n571_ch0_19_m;
  wire n572_ch0_20_p;
  wire n573_ch0_20_m;
  wire n574_ch0_21_p;
  wire n575_ch0_21_m;
  wire n576_ch0_22_p;
  wire n577_ch0_22_m;
  wire n578_ch0_23_p;
  wire n579_ch0_23_m;
  wire n580_ch0_24_p;
  wire n581_ch0_24_m;
  wire n582_ch0_25_p;
  wire n583_ch0_25_m;
  wire n584_ch0_26_p;
  wire n585_ch0_26_m;
  wire n586_ch0_27_p;
  wire n587_ch0_27_m;
  wire n588_ch0_28_p;
  wire n589_ch0_28_m;
  wire n590_ch0_29_p;
  wire n591_ch0_29_m;
  wire n592_ch0_30_p;
  wire n593_ch0_30_m;
  wire n594_ch0_31_p;
  wire n595_ch0_31_m;
  wire n596_ch0_32_p;
  wire n597_ch0_32_m;
  wire n598_ch0_33_p;
  wire n599_ch0_33_m;
  wire n600_ch0_34_p;
  wire n601_ch0_34_m;
  wire n602_ch0_35_p;
  wire n603_ch0_35_m;
  wire n604_ch0_36_p;
  wire n605_ch0_36_m;
  wire n606_ch0_37_p;
  wire n607_ch0_37_m;
  wire n608_ch0_38_p;
  wire n609_ch0_38_m;
  wire n610_ch0_39_p;
  wire n611_ch0_39_m;
  wire n612_ch0_40_p;
  wire n613_ch0_40_m;
  wire n614_ch0_41_p;
  wire n615_ch0_41_m;
  wire n616_ch0_42_p;
  wire n617_ch0_42_m;
  wire n618_ch0_43_p;
  wire n619_ch0_43_m;
  wire n620_ch0_44_p;
  wire n685_ch0_7_p;
  wire n686_ch0_7_m;
  wire n687_ch0_8_p;
  wire n688_ch0_8_m;
  wire n689_ch0_9_p;
  wire n690_ch0_9_m;
  wire n691_ch0_10_p;
  wire n692_ch0_10_m;
  wire n693_ch0_11_p;
  wire n694_ch0_11_m;
  wire n695_ch0_12_p;
  wire n696_ch0_12_m;
  wire n697_ch0_13_p;
  wire n698_ch0_13_m;
  wire n699_ch0_14_p;
  wire n700_ch0_14_m;
  wire n701_ch0_15_p;
  wire n702_ch0_15_m;
  wire n703_ch0_16_p;
  wire n704_ch0_16_m;
  wire n705_ch0_17_p;
  wire n706_ch0_17_m;
  wire n707_ch0_18_p;
  wire n708_ch0_18_m;
  wire n709_ch0_19_p;
  wire n710_ch0_19_m;
  wire n711_ch0_20_p;
  wire n712_ch0_20_m;
  wire n713_ch0_21_p;
  wire n714_ch0_21_m;
  wire n715_ch0_22_p;
  wire n716_ch0_22_m;
  wire n717_ch0_23_p;
  wire n718_ch0_23_m;
  wire n719_ch0_24_p;
  wire n720_ch0_24_m;
  wire n721_ch0_25_p;
  wire n722_ch0_25_m;
  wire n723_ch0_26_p;
  wire n724_ch0_26_m;
  wire n725_ch0_27_p;
  wire n726_ch0_27_m;
  wire n727_ch0_28_p;
  wire n728_ch0_28_m;
  wire n729_ch0_29_p;
  wire n730_ch0_29_m;
  wire n731_ch0_30_p;
  wire n732_ch0_30_m;
  wire n733_ch0_31_p;
  wire n734_ch0_31_m;
  wire n735_ch0_32_p;
  wire n736_ch0_32_m;
  wire n737_ch0_33_p;
  wire n738_ch0_33_m;
  wire n739_ch0_34_p;
  wire n740_ch0_34_m;
  wire n741_ch0_35_p;
  wire n742_ch0_35_m;
  wire n743_ch0_36_p;
  wire n744_ch0_36_m;
  wire n745_ch0_37_p;
  wire n746_ch0_37_m;
  wire n747_ch0_38_p;
  wire n748_ch0_38_m;
  wire n749_ch0_39_p;
  wire n750_ch0_39_m;
  wire n751_ch0_40_p;
  wire n752_ch0_40_m;
  wire n753_ch0_41_p;
  wire n754_ch0_41_m;
  wire n755_ch0_42_p;
  wire n828_C2o0g_0;
  wire n829_C2o0g_1;
  wire n830_C2o0g_0;
  wire n831_C2o0g_1;
  wire n832_C2o1g_0;
  wire n833_C2o1g_1;
  wire n834_C2o1g_0;
  wire n835_C2o1g_1;
  wire n836_ch1_5_p;
  wire n837_ch1_5_m;
  wire n838_ch1_6_p;
  wire n839_ch1_6_m;
  wire n840_ch1_7_p;
  wire n841_ch1_7_m;
  wire n842_ch1_8_p;
  wire n843_ch1_8_m;
  wire n844_ch1_9_p;
  wire n845_ch1_9_m;
  wire n846_ch1_10_p;
  wire n847_ch1_10_m;
  wire n848_ch1_11_p;
  wire n849_ch1_11_m;
  wire n850_ch1_12_p;
  wire n851_ch1_12_m;
  wire n852_ch1_13_p;
  wire n853_ch1_13_m;
  wire n854_ch1_14_p;
  wire n855_ch1_14_m;
  wire n856_ch1_15_p;
  wire n857_ch1_15_m;
  wire n858_ch1_16_p;
  wire n859_ch1_16_m;
  wire n860_ch1_17_p;
  wire n861_ch1_17_m;
  wire n862_ch1_18_p;
  wire n863_ch1_18_m;
  wire n864_ch1_19_p;
  wire n865_ch1_19_m;
  wire n866_ch1_20_p;
  wire n867_ch1_20_m;
  wire n868_ch1_21_p;
  wire n869_ch1_21_m;
  wire n870_ch1_22_p;
  wire n871_ch1_22_m;
  wire n872_ch1_23_p;
  wire n873_ch1_23_m;
  wire n874_ch1_24_p;
  wire n875_ch1_24_m;
  wire n876_ch1_25_p;
  wire n877_ch1_25_m;
  wire n878_ch1_26_p;
  wire n879_ch1_26_m;
  wire n880_ch1_27_p;
  wire n881_ch1_27_m;
  wire n882_ch1_28_p;
  wire n883_ch1_28_m;
  wire n884_ch1_29_p;
  wire n885_ch1_29_m;
  wire n886_ch1_30_p;
  wire n887_ch1_30_m;
  wire n888_ch1_31_p;
  wire n889_ch1_31_m;
  wire n890_ch1_32_p;
  wire n891_ch1_32_m;
  wire n892_ch1_33_p;
  wire n893_ch1_33_m;
  wire n894_ch1_34_p;
  wire n895_ch1_34_m;
  wire n896_ch1_35_p;
  wire n897_ch1_35_m;
  wire n898_ch1_36_p;
  wire n963_ch1_10_p;
  wire n964_ch1_10_m;
  wire n965_ch1_11_p;
  wire n966_ch1_11_m;
  wire n967_ch1_12_p;
  wire n968_ch1_12_m;
  wire n969_ch1_13_p;
  wire n970_ch1_13_m;
  wire n971_ch1_14_p;
  wire n972_ch1_14_m;
  wire n973_ch1_15_p;
  wire n974_ch1_15_m;
  wire n975_ch1_16_p;
  wire n976_ch1_16_m;
  wire n977_ch1_17_p;
  wire n978_ch1_17_m;
  wire n979_ch1_18_p;
  wire n980_ch1_18_m;
  wire n981_ch1_19_p;
  wire n982_ch1_19_m;
  wire n983_ch1_20_p;
  wire n984_ch1_20_m;
  wire n985_ch1_21_p;
  wire n986_ch1_21_m;
  wire n987_ch1_22_p;
  wire n988_ch1_22_m;
  wire n989_ch1_23_p;
  wire n990_ch1_23_m;
  wire n991_ch1_24_p;
  wire n992_ch1_24_m;
  wire n993_ch1_25_p;
  wire n994_ch1_25_m;
  wire n995_ch1_26_p;
  wire n996_ch1_26_m;
  wire n997_ch1_27_p;
  wire n998_ch1_27_m;
  wire n999_ch1_28_p;
  wire n1000_ch1_28_m;
  wire n1001_ch1_29_p;
  wire n1002_ch1_29_m;
  wire n1003_ch1_30_p;
  wire n1004_ch1_30_m;
  wire n1005_ch1_31_p;
  wire n1006_ch1_31_m;
  wire n1007_ch1_32_p;
  wire n1008_ch1_32_m;
  wire n1009_ch1_33_p;
  wire n1010_ch1_33_m;
  wire n1011_ch1_34_p;
  wire n1012_ch1_34_m;
  wire n1013_ch1_35_p;
  wire n1014_ch1_35_m;
  wire n1015_ch1_36_p;
  wire n1016_ch1_36_m;
  wire n1017_ch1_37_p;
  wire n1018_ch1_37_m;
  wire n1019_ch1_38_p;
  wire n1020_ch1_38_m;
  wire n1021_ch1_39_p;
  wire n1022_ch1_39_m;
  wire n1023_ch1_40_p;
  wire n1024_ch1_40_m;
  wire n1025_ch1_41_p;
  wire n1090_ch1_5_p;
  wire n1091_ch1_5_m;
  wire n1092_ch1_6_p;
  wire n1093_ch1_6_m;
  wire n1094_ch1_7_p;
  wire n1095_ch1_7_m;
  wire n1096_ch1_8_p;
  wire n1097_ch1_8_m;
  wire n1098_ch1_9_p;
  wire n1099_ch1_9_m;
  wire n1100_ch1_10_p;
  wire n1101_ch1_10_m;
  wire n1102_ch1_11_p;
  wire n1103_ch1_11_m;
  wire n1104_ch1_12_p;
  wire n1105_ch1_12_m;
  wire n1106_ch1_13_p;
  wire n1107_ch1_13_m;
  wire n1108_ch1_14_p;
  wire n1109_ch1_14_m;
  wire n1110_ch1_15_p;
  wire n1111_ch1_15_m;
  wire n1112_ch1_16_p;
  wire n1113_ch1_16_m;
  wire n1114_ch1_17_p;
  wire n1115_ch1_17_m;
  wire n1116_ch1_18_p;
  wire n1117_ch1_18_m;
  wire n1118_ch1_19_p;
  wire n1119_ch1_19_m;
  wire n1120_ch1_20_p;
  wire n1121_ch1_20_m;
  wire n1122_ch1_21_p;
  wire n1123_ch1_21_m;
  wire n1124_ch1_22_p;
  wire n1125_ch1_22_m;
  wire n1126_ch1_23_p;
  wire n1127_ch1_23_m;
  wire n1128_ch1_24_p;
  wire n1129_ch1_24_m;
  wire n1130_ch1_25_p;
  wire n1131_ch1_25_m;
  wire n1132_ch1_26_p;
  wire n1133_ch1_26_m;
  wire n1134_ch1_27_p;
  wire n1135_ch1_27_m;
  wire n1136_ch1_28_p;
  wire n1137_ch1_28_m;
  wire n1138_ch1_29_p;
  wire n1139_ch1_29_m;
  wire n1140_ch1_30_p;
  wire n1141_ch1_30_m;
  wire n1142_ch1_31_p;
  wire n1143_ch1_31_m;
  wire n1144_ch1_32_p;
  wire n1145_ch1_32_m;
  wire n1146_ch1_33_p;
  wire n1147_ch1_33_m;
  wire n1148_ch1_34_p;
  wire n1149_ch1_34_m;
  wire n1150_ch1_35_p;
  wire n1151_ch1_35_m;
  wire n1152_ch1_36_p;
  wire n1153_ch1_36_m;
  wire n1154_ch1_37_p;
  wire n1155_ch1_37_m;
  wire n1156_ch1_38_p;
  wire n1157_ch1_38_m;
  wire n1158_ch1_39_p;
  wire n1159_ch1_39_m;
  wire n1160_ch1_40_p;
  wire n1161_ch1_40_m;
  wire n1162_ch1_41_p;
  wire n1163_ch1_41_m;
  wire n1164_ch1_42_p;
  wire n1165_ch1_42_m;
  wire n1166_ch1_43_p;
  wire n1167_ch1_43_m;
  wire n1168_ch1_44_p;
  wire n1249_C2o1g_0;
  wire n1250_C2o1g_1;
  wire n1251_C2o1g_0;
  wire n1252_C2o1g_1;
  wire n1253_ch2_2_p;
  wire n1254_ch2_2_m;
  wire n1255_ch2_3_p;
  wire n1256_ch2_3_m;
  wire n1257_ch2_4_p;
  wire n1258_ch2_4_m;
  wire n1259_ch2_5_p;
  wire n1260_ch2_5_m;
  wire n1261_ch2_6_p;
  wire n1262_ch2_6_m;
  wire n1263_ch2_7_p;
  wire n1264_ch2_7_m;
  wire n1265_ch2_8_p;
  wire n1266_ch2_8_m;
  wire n1267_ch2_9_p;
  wire n1268_ch2_9_m;
  wire n1269_ch2_10_p;
  wire n1270_ch2_10_m;
  wire n1271_ch2_11_p;
  wire n1272_ch2_11_m;
  wire n1273_ch2_12_p;
  wire n1274_ch2_12_m;
  wire n1275_ch2_13_p;
  wire n1276_ch2_13_m;
  wire n1277_ch2_14_p;
  wire n1278_ch2_14_m;
  wire n1279_ch2_15_p;
  wire n1280_ch2_15_m;
  wire n1281_ch2_16_p;
  wire n1282_ch2_16_m;
  wire n1283_ch2_17_p;
  wire n1284_ch2_17_m;
  wire n1285_ch2_18_p;
  wire n1286_ch2_18_m;
  wire n1287_ch2_19_p;
  wire n1288_ch2_19_m;
  wire n1289_ch2_20_p;
  wire n1290_ch2_20_m;
  wire n1291_ch2_21_p;
  wire n1292_ch2_21_m;
  wire n1293_ch2_22_p;
  wire n1294_ch2_22_m;
  wire n1295_ch2_23_p;
  wire n1296_ch2_23_m;
  wire n1297_ch2_24_p;
  wire n1298_ch2_24_m;
  wire n1299_ch2_25_p;
  wire n1300_ch2_25_m;
  wire n1301_ch2_26_p;
  wire n1302_ch2_26_m;
  wire n1303_ch2_27_p;
  wire n1304_ch2_27_m;
  wire n1305_ch2_28_p;
  wire n1306_ch2_28_m;
  wire n1307_ch2_29_p;
  wire n1308_ch2_29_m;
  wire n1309_ch2_30_p;
  wire n1310_ch2_30_m;
  wire n1311_ch2_31_p;
  wire n1312_ch2_31_m;
  wire n1313_ch2_32_p;
  wire n1314_ch2_32_m;
  wire n1315_ch2_33_p;
  wire n1316_ch2_33_m;
  wire n1317_ch2_34_p;
  wire n1318_ch2_34_m;
  wire n1319_ch2_35_p;
  wire n1320_ch2_35_m;
  wire n1321_ch2_36_p;
  wire n1322_ch2_36_m;
  wire n1323_ch2_37_p;
  wire n1324_ch2_37_m;
  wire n1325_ch2_38_p;
  wire n1326_ch2_38_m;
  wire n1327_ch2_39_p;
  wire n1328_ch2_39_m;
  wire n1329_ch2_40_p;
  wire n1330_ch2_40_m;
  wire n1331_ch2_41_p;
  wire n1332_ch2_41_m;
  wire n1333_ch2_42_p;
  wire n1334_ch2_42_m;
  wire n1335_ch2_43_p;
  wire n1336_ch2_43_m;
  wire n1337_ch2_44_p;
  wire n1338_ch2_44_m;
  wire n1339_ch2_45_p;
  wire n1340_ch2_45_m;
  wire n1341_ch2_46_p;
  wire n1342_ch2_46_m;
  wire n1343_ch2_47_p;
  wire n161_sum0_8;
  wire n162_co0_8;
  wire n163_sum0_9;
  wire n164_co0_9;
  wire n165_sum0_10;
  wire n166_co0_10;
  wire n167_sum0_11;
  wire n168_co0_11;
  wire n169_sum0_12;
  wire n170_co0_12;
  wire n171_sum0_13;
  wire n172_co0_13;
  wire n173_sum0_14;
  wire n174_co0_14;
  wire n175_sum0_15;
  wire n176_co0_15;
  wire n177_sum0_16;
  wire n178_co0_16;
  wire n179_sum0_17;
  wire n180_co0_17;
  wire n181_sum0_18;
  wire n182_co0_18;
  wire n183_sum0_19;
  wire n184_co0_19;
  wire n185_sum0_20;
  wire n186_co0_20;
  wire n187_sum0_21;
  wire n188_co0_21;
  wire n189_sum0_22;
  wire n190_co0_22;
  wire n191_sum0_23;
  wire n192_co0_23;
  wire n193_sum0_24;
  wire n194_co0_24;
  wire n195_sum0_25;
  wire n196_co0_25;
  wire n197_sum0_26;
  wire n198_co0_26;
  wire n199_sum0_27;
  wire n200_co0_27;
  wire n201_sum0_28;
  wire n202_co0_28;
  wire n203_sum0_29;
  wire n204_co0_29;
  wire n205_sum0_30;
  wire n206_co0_30;
  wire n207_sum0_31;
  wire n208_co0_31;
  wire n264_sum0_11;
  wire n265_co0_11;
  wire n266_sum0_12;
  wire n267_co0_12;
  wire n268_sum0_13;
  wire n269_co0_13;
  wire n270_sum0_14;
  wire n271_co0_14;
  wire n272_sum0_15;
  wire n273_co0_15;
  wire n274_sum0_16;
  wire n275_co0_16;
  wire n276_sum0_17;
  wire n277_co0_17;
  wire n278_sum0_18;
  wire n279_co0_18;
  wire n280_sum0_19;
  wire n281_co0_19;
  wire n282_sum0_20;
  wire n283_co0_20;
  wire n284_sum0_21;
  wire n285_co0_21;
  wire n286_sum0_22;
  wire n287_co0_22;
  wire n288_sum0_23;
  wire n289_co0_23;
  wire n290_sum0_24;
  wire n291_co0_24;
  wire n292_sum0_25;
  wire n293_co0_25;
  wire n294_sum0_26;
  wire n295_co0_26;
  wire n296_sum0_27;
  wire n297_co0_27;
  wire n298_sum0_28;
  wire n299_co0_28;
  wire n300_sum0_29;
  wire n301_co0_29;
  wire n302_sum0_30;
  wire n303_co0_30;
  wire n304_sum0_31;
  wire n305_co0_31;
  wire n306_sum0_32;
  wire n307_co0_32;
  wire n308_sum0_33;
  wire n309_co0_33;
  wire n310_sum0_34;
  wire n311_co0_34;
  wire n312_sum0_35;
  wire n313_co0_35;
  wire n314_sum0_36;
  wire n315_co0_36;
  wire n316_sum0_37;
  wire n317_co0_37;
  wire n318_sum0_38;
  wire n319_co0_38;
  wire n375_sum0_12;
  wire n376_co0_12;
  wire n377_sum0_13;
  wire n378_co0_13;
  wire n379_sum0_14;
  wire n380_co0_14;
  wire n381_sum0_15;
  wire n382_co0_15;
  wire n383_sum0_16;
  wire n384_co0_16;
  wire n385_sum0_17;
  wire n386_co0_17;
  wire n387_sum0_18;
  wire n388_co0_18;
  wire n389_sum0_19;
  wire n390_co0_19;
  wire n391_sum0_20;
  wire n392_co0_20;
  wire n393_sum0_21;
  wire n394_co0_21;
  wire n395_sum0_22;
  wire n396_co0_22;
  wire n397_sum0_23;
  wire n398_co0_23;
  wire n399_sum0_24;
  wire n400_co0_24;
  wire n401_sum0_25;
  wire n402_co0_25;
  wire n403_sum0_26;
  wire n404_co0_26;
  wire n405_sum0_27;
  wire n406_co0_27;
  wire n407_sum0_28;
  wire n408_co0_28;
  wire n409_sum0_29;
  wire n410_co0_29;
  wire n411_sum0_30;
  wire n412_co0_30;
  wire n413_sum0_31;
  wire n414_co0_31;
  wire n415_sum0_32;
  wire n416_co0_32;
  wire n417_sum0_33;
  wire n418_co0_33;
  wire n419_sum0_34;
  wire n420_co0_34;
  wire n421_sum0_35;
  wire n422_co0_35;
  wire n423_sum0_36;
  wire n424_co0_36;
  wire n425_sum0_37;
  wire n426_co0_37;
  wire n427_sum0_38;
  wire n428_co0_38;
  wire n429_sum0_39;
  wire n430_co0_39;
  wire n494_sum0_3;
  wire n495_co0_3;
  wire n496_sum0_4;
  wire n497_co0_4;
  wire n498_sum0_5;
  wire n499_co0_5;
  wire n500_sum0_6;
  wire n501_co0_6;
  wire n502_sum0_7;
  wire n503_co0_7;
  wire n504_sum0_8;
  wire n505_co0_8;
  wire n506_sum0_9;
  wire n507_co0_9;
  wire n508_sum0_10;
  wire n509_co0_10;
  wire n510_sum0_11;
  wire n511_co0_11;
  wire n512_sum0_12;
  wire n513_co0_12;
  wire n514_sum0_13;
  wire n515_co0_13;
  wire n516_sum0_14;
  wire n517_co0_14;
  wire n518_sum0_15;
  wire n519_co0_15;
  wire n520_sum0_16;
  wire n521_co0_16;
  wire n522_sum0_17;
  wire n523_co0_17;
  wire n524_sum0_18;
  wire n525_co0_18;
  wire n526_sum0_19;
  wire n527_co0_19;
  wire n528_sum0_20;
  wire n529_co0_20;
  wire n530_sum0_21;
  wire n531_co0_21;
  wire n532_sum0_22;
  wire n533_co0_22;
  wire n534_sum0_23;
  wire n535_co0_23;
  wire n536_sum0_24;
  wire n537_co0_24;
  wire n538_sum0_25;
  wire n539_co0_25;
  wire n540_sum0_26;
  wire n541_co0_26;
  wire n542_sum0_27;
  wire n543_co0_27;
  wire n544_sum0_28;
  wire n545_co0_28;
  wire n546_sum0_29;
  wire n547_co0_29;
  wire n548_sum0_30;
  wire n549_co0_30;
  wire n550_sum0_31;
  wire n551_co0_31;
  wire n552_sum0_32;
  wire n553_co0_32;
  wire n554_sum0_33;
  wire n555_co0_33;
  wire n556_sum0_34;
  wire n557_co0_34;
  wire n621_sum0_13;
  wire n622_co0_13;
  wire n623_sum0_14;
  wire n624_co0_14;
  wire n625_sum0_15;
  wire n626_co0_15;
  wire n627_sum0_16;
  wire n628_co0_16;
  wire n629_sum0_17;
  wire n630_co0_17;
  wire n631_sum0_18;
  wire n632_co0_18;
  wire n633_sum0_19;
  wire n634_co0_19;
  wire n635_sum0_20;
  wire n636_co0_20;
  wire n637_sum0_21;
  wire n638_co0_21;
  wire n639_sum0_22;
  wire n640_co0_22;
  wire n641_sum0_23;
  wire n642_co0_23;
  wire n643_sum0_24;
  wire n644_co0_24;
  wire n645_sum0_25;
  wire n646_co0_25;
  wire n647_sum0_26;
  wire n648_co0_26;
  wire n649_sum0_27;
  wire n650_co0_27;
  wire n651_sum0_28;
  wire n652_co0_28;
  wire n653_sum0_29;
  wire n654_co0_29;
  wire n655_sum0_30;
  wire n656_co0_30;
  wire n657_sum0_31;
  wire n658_co0_31;
  wire n659_sum0_32;
  wire n660_co0_32;
  wire n661_sum0_33;
  wire n662_co0_33;
  wire n663_sum0_34;
  wire n664_co0_34;
  wire n665_sum0_35;
  wire n666_co0_35;
  wire n667_sum0_36;
  wire n668_co0_36;
  wire n669_sum0_37;
  wire n670_co0_37;
  wire n671_sum0_38;
  wire n672_co0_38;
  wire n673_sum0_39;
  wire n674_co0_39;
  wire n675_sum0_40;
  wire n676_co0_40;
  wire n677_sum0_41;
  wire n678_co0_41;
  wire n679_sum0_42;
  wire n680_co0_42;
  wire n681_sum0_43;
  wire n682_co0_43;
  wire n683_sum0_44;
  wire n684_co0_44;
  wire n756_sum0_7;
  wire n757_co0_7;
  wire n758_sum0_8;
  wire n759_co0_8;
  wire n760_sum0_9;
  wire n761_co0_9;
  wire n762_sum0_10;
  wire n763_co0_10;
  wire n764_sum0_11;
  wire n765_co0_11;
  wire n766_sum0_12;
  wire n767_co0_12;
  wire n768_sum0_13;
  wire n769_co0_13;
  wire n770_sum0_14;
  wire n771_co0_14;
  wire n772_sum0_15;
  wire n773_co0_15;
  wire n774_sum0_16;
  wire n775_co0_16;
  wire n776_sum0_17;
  wire n777_co0_17;
  wire n778_sum0_18;
  wire n779_co0_18;
  wire n780_sum0_19;
  wire n781_co0_19;
  wire n782_sum0_20;
  wire n783_co0_20;
  wire n784_sum0_21;
  wire n785_co0_21;
  wire n786_sum0_22;
  wire n787_co0_22;
  wire n788_sum0_23;
  wire n789_co0_23;
  wire n790_sum0_24;
  wire n791_co0_24;
  wire n792_sum0_25;
  wire n793_co0_25;
  wire n794_sum0_26;
  wire n795_co0_26;
  wire n796_sum0_27;
  wire n797_co0_27;
  wire n798_sum0_28;
  wire n799_co0_28;
  wire n800_sum0_29;
  wire n801_co0_29;
  wire n802_sum0_30;
  wire n803_co0_30;
  wire n804_sum0_31;
  wire n805_co0_31;
  wire n806_sum0_32;
  wire n807_co0_32;
  wire n808_sum0_33;
  wire n809_co0_33;
  wire n810_sum0_34;
  wire n811_co0_34;
  wire n812_sum0_35;
  wire n813_co0_35;
  wire n814_sum0_36;
  wire n815_co0_36;
  wire n816_sum0_37;
  wire n817_co0_37;
  wire n818_sum0_38;
  wire n819_co0_38;
  wire n820_sum0_39;
  wire n821_co0_39;
  wire n822_sum0_40;
  wire n823_co0_40;
  wire n824_sum0_41;
  wire n825_co0_41;
  wire n826_sum0_42;
  wire n827_co0_42;
  wire n899_sum1_5;
  wire n900_co1_5;
  wire n901_sum1_6;
  wire n902_co1_6;
  wire n903_sum1_7;
  wire n904_co1_7;
  wire n905_sum1_8;
  wire n906_co1_8;
  wire n907_sum1_9;
  wire n908_co1_9;
  wire n909_sum1_10;
  wire n910_co1_10;
  wire n911_sum1_11;
  wire n912_co1_11;
  wire n913_sum1_12;
  wire n914_co1_12;
  wire n915_sum1_13;
  wire n916_co1_13;
  wire n917_sum1_14;
  wire n918_co1_14;
  wire n919_sum1_15;
  wire n920_co1_15;
  wire n921_sum1_16;
  wire n922_co1_16;
  wire n923_sum1_17;
  wire n924_co1_17;
  wire n925_sum1_18;
  wire n926_co1_18;
  wire n927_sum1_19;
  wire n928_co1_19;
  wire n929_sum1_20;
  wire n930_co1_20;
  wire n931_sum1_21;
  wire n932_co1_21;
  wire n933_sum1_22;
  wire n934_co1_22;
  wire n935_sum1_23;
  wire n936_co1_23;
  wire n937_sum1_24;
  wire n938_co1_24;
  wire n939_sum1_25;
  wire n940_co1_25;
  wire n941_sum1_26;
  wire n942_co1_26;
  wire n943_sum1_27;
  wire n944_co1_27;
  wire n945_sum1_28;
  wire n946_co1_28;
  wire n947_sum1_29;
  wire n948_co1_29;
  wire n949_sum1_30;
  wire n950_co1_30;
  wire n951_sum1_31;
  wire n952_co1_31;
  wire n953_sum1_32;
  wire n954_co1_32;
  wire n955_sum1_33;
  wire n956_co1_33;
  wire n957_sum1_34;
  wire n958_co1_34;
  wire n959_sum1_35;
  wire n960_co1_35;
  wire n961_sum1_36;
  wire n962_co1_36;
  wire n1026_sum1_10;
  wire n1027_co1_10;
  wire n1028_sum1_11;
  wire n1029_co1_11;
  wire n1030_sum1_12;
  wire n1031_co1_12;
  wire n1032_sum1_13;
  wire n1033_co1_13;
  wire n1034_sum1_14;
  wire n1035_co1_14;
  wire n1036_sum1_15;
  wire n1037_co1_15;
  wire n1038_sum1_16;
  wire n1039_co1_16;
  wire n1040_sum1_17;
  wire n1041_co1_17;
  wire n1042_sum1_18;
  wire n1043_co1_18;
  wire n1044_sum1_19;
  wire n1045_co1_19;
  wire n1046_sum1_20;
  wire n1047_co1_20;
  wire n1048_sum1_21;
  wire n1049_co1_21;
  wire n1050_sum1_22;
  wire n1051_co1_22;
  wire n1052_sum1_23;
  wire n1053_co1_23;
  wire n1054_sum1_24;
  wire n1055_co1_24;
  wire n1056_sum1_25;
  wire n1057_co1_25;
  wire n1058_sum1_26;
  wire n1059_co1_26;
  wire n1060_sum1_27;
  wire n1061_co1_27;
  wire n1062_sum1_28;
  wire n1063_co1_28;
  wire n1064_sum1_29;
  wire n1065_co1_29;
  wire n1066_sum1_30;
  wire n1067_co1_30;
  wire n1068_sum1_31;
  wire n1069_co1_31;
  wire n1070_sum1_32;
  wire n1071_co1_32;
  wire n1072_sum1_33;
  wire n1073_co1_33;
  wire n1074_sum1_34;
  wire n1075_co1_34;
  wire n1076_sum1_35;
  wire n1077_co1_35;
  wire n1078_sum1_36;
  wire n1079_co1_36;
  wire n1080_sum1_37;
  wire n1081_co1_37;
  wire n1082_sum1_38;
  wire n1083_co1_38;
  wire n1084_sum1_39;
  wire n1085_co1_39;
  wire n1086_sum1_40;
  wire n1087_co1_40;
  wire n1088_sum1_41;
  wire n1089_co1_41;
  wire n1169_sum1_5;
  wire n1170_co1_5;
  wire n1171_sum1_6;
  wire n1172_co1_6;
  wire n1173_sum1_7;
  wire n1174_co1_7;
  wire n1175_sum1_8;
  wire n1176_co1_8;
  wire n1177_sum1_9;
  wire n1178_co1_9;
  wire n1179_sum1_10;
  wire n1180_co1_10;
  wire n1181_sum1_11;
  wire n1182_co1_11;
  wire n1183_sum1_12;
  wire n1184_co1_12;
  wire n1185_sum1_13;
  wire n1186_co1_13;
  wire n1187_sum1_14;
  wire n1188_co1_14;
  wire n1189_sum1_15;
  wire n1190_co1_15;
  wire n1191_sum1_16;
  wire n1192_co1_16;
  wire n1193_sum1_17;
  wire n1194_co1_17;
  wire n1195_sum1_18;
  wire n1196_co1_18;
  wire n1197_sum1_19;
  wire n1198_co1_19;
  wire n1199_sum1_20;
  wire n1200_co1_20;
  wire n1201_sum1_21;
  wire n1202_co1_21;
  wire n1203_sum1_22;
  wire n1204_co1_22;
  wire n1205_sum1_23;
  wire n1206_co1_23;
  wire n1207_sum1_24;
  wire n1208_co1_24;
  wire n1209_sum1_25;
  wire n1210_co1_25;
  wire n1211_sum1_26;
  wire n1212_co1_26;
  wire n1213_sum1_27;
  wire n1214_co1_27;
  wire n1215_sum1_28;
  wire n1216_co1_28;
  wire n1217_sum1_29;
  wire n1218_co1_29;
  wire n1219_sum1_30;
  wire n1220_co1_30;
  wire n1221_sum1_31;
  wire n1222_co1_31;
  wire n1223_sum1_32;
  wire n1224_co1_32;
  wire n1225_sum1_33;
  wire n1226_co1_33;
  wire n1227_sum1_34;
  wire n1228_co1_34;
  wire n1229_sum1_35;
  wire n1230_co1_35;
  wire n1231_sum1_36;
  wire n1232_co1_36;
  wire n1233_sum1_37;
  wire n1234_co1_37;
  wire n1235_sum1_38;
  wire n1236_co1_38;
  wire n1237_sum1_39;
  wire n1238_co1_39;
  wire n1239_sum1_40;
  wire n1240_co1_40;
  wire n1241_sum1_41;
  wire n1242_co1_41;
  wire n1243_sum1_42;
  wire n1244_co1_42;
  wire n1245_sum1_43;
  wire n1246_co1_43;
  wire n1247_sum1_44;
  wire n1248_co1_44;
  wire n1344_sum2_2;
  wire n1345_co2_2;
  wire n1346_sum2_3;
  wire n1347_co2_3;
  wire n1348_sum2_4;
  wire n1349_co2_4;
  wire n1350_sum2_5;
  wire n1351_co2_5;
  wire n1352_sum2_6;
  wire n1353_co2_6;
  wire n1354_sum2_7;
  wire n1355_co2_7;
  wire n1356_sum2_8;
  wire n1357_co2_8;
  wire n1358_sum2_9;
  wire n1359_co2_9;
  wire n1360_sum2_10;
  wire n1361_co2_10;
  wire n1362_sum2_11;
  wire n1363_co2_11;
  wire n1364_sum2_12;
  wire n1365_co2_12;
  wire n1366_sum2_13;
  wire n1367_co2_13;
  wire n1368_sum2_14;
  wire n1369_co2_14;
  wire n1370_sum2_15;
  wire n1371_co2_15;
  wire n1372_sum2_16;
  wire n1373_co2_16;
  wire n1374_sum2_17;
  wire n1375_co2_17;
  wire n1376_sum2_18;
  wire n1377_co2_18;
  wire n1378_sum2_19;
  wire n1379_co2_19;
  wire n1380_sum2_20;
  wire n1381_co2_20;
  wire n1382_sum2_21;
  wire n1383_co2_21;
  wire n1384_sum2_22;
  wire n1385_co2_22;
  wire n1386_sum2_23;
  wire n1387_co2_23;
  wire n1388_sum2_24;
  wire n1389_co2_24;
  wire n1390_sum2_25;
  wire n1391_co2_25;
  wire n1392_sum2_26;
  wire n1393_co2_26;
  wire n1394_sum2_27;
  wire n1395_co2_27;
  wire n1396_sum2_28;
  wire n1397_co2_28;
  wire n1398_sum2_29;
  wire n1399_co2_29;
  wire n1400_sum2_30;
  wire n1401_co2_30;
  wire n1402_sum2_31;
  wire n1403_co2_31;
  wire n1404_sum2_32;
  wire n1405_co2_32;
  wire n1406_sum2_33;
  wire n1407_co2_33;
  wire n1408_sum2_34;
  wire n1409_co2_34;
  wire n1410_sum2_35;
  wire n1411_co2_35;
  wire n1412_sum2_36;
  wire n1413_co2_36;
  wire n1414_sum2_37;
  wire n1415_co2_37;
  wire n1416_sum2_38;
  wire n1417_co2_38;
  wire n1418_sum2_39;
  wire n1419_co2_39;
  wire n1420_sum2_40;
  wire n1421_co2_40;
  wire n1422_sum2_41;
  wire n1423_co2_41;
  wire n1424_sum2_42;
  wire n1425_co2_42;
  wire n1426_sum2_43;
  wire n1427_co2_43;
  wire n1428_sum2_44;
  wire n1429_co2_44;
  wire n1430_sum2_45;
  wire n1431_co2_45;
  wire n1432_sum2_46;
  wire n1433_co2_46;
  wire n1434_sum2_47;
  wire n1435_co2_47;
  (* RLOC = "X9Y11", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[0]), .I1(b[6]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X9Y11", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n2_R1x2_0), .O5(n3_R1x2_1),
    .I0(a[6]), .I1(b[13]), .I2(b[14]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u2 (.O6(n4_R1x2_0), .O5(n5_R1x2_1),
    .I0(a[9]), .I1(b[6]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u3 (.O6(n6_R1x2_0), .O5(n7_R1x2_1),
    .I0(a[9]), .I1(b[8]), .I2(b[9]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u4 (.O6(n8_R2x1_0), .O5(n9_R2x1_1),
    .I0(a[5]), .I1(a[6]), .I2(b[23]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u5 (.O6(n10_R2x1_0), .O5(n11_R2x1_1),
    .I0(a[7]), .I1(a[8]), .I2(b[2]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u6 (.O6(n12_R2x1_0), .O5(n13_R2x1_1),
    .I0(a[8]), .I1(a[9]), .I2(b[17]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u7 (.O6(n14_R2x1_0), .O5(n15_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[17]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u8 (.O6(n16_R2x1_0), .O5(n17_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[23]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u9 (.O6(n18_R2x1_0), .O5(n19_R2x1_1),
    .I0(a[12]), .I1(a[13]), .I2(b[23]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u10 (.O6(n20_R2x1_0), .O5(n21_R2x1_1),
    .I0(a[14]), .I1(a[15]), .I2(b[11]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u11 (.O6(n22_R2x1_0), .O5(n23_R2x1_1),
    .I0(a[21]), .I1(a[22]), .I2(b[14]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u12 (.O6(n24_R2x3_0), .O5(n25_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u13 (.O6(n26_R2x3_2), .O5(n27_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u14 (.O(n28_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u15 (.O6(n29_R2x3_0), .O5(n30_R2x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u16 (.O6(n31_R2x3_2), .O5(n32_R2x3_3),
    .I0(a[2]), .I1(a[3]), .I2(b[13]), .I3(b[14]), .I4(b[15]), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u17 (.O(n33_R2x3_4),
    .I0(a[2]), .I1(a[3]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u18 (.O6(n34_R2x3_0), .O5(n35_R2x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u19 (.O6(n36_R2x3_2), .O5(n37_R2x3_3),
    .I0(a[12]), .I1(a[13]), .I2(b[5]), .I3(b[6]), .I4(b[7]), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u20 (.O(n38_R2x3_4),
    .I0(a[12]), .I1(a[13]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u21 (.O6(n39_R3x2_0), .O5(n40_R3x2_1),
    .I0(a[1]), .I1(a[2]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u22 (.O6(n41_R3x2_2), .O5(n42_R3x2_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[20]), .I4(b[21]), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u23 (.O(n43_R3x2_4),
    .I0(a[2]), .I1(a[3]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u24 (.O6(n44_R3x2_0), .O5(n45_R3x2_1),
    .I0(a[16]), .I1(a[17]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u25 (.O6(n46_R3x2_2), .O5(n47_R3x2_3),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[6]), .I4(b[7]), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u26 (.O(n48_R3x2_4),
    .I0(a[17]), .I1(a[18]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u27 (.O6(n49_R3x2_0), .O5(n50_R3x2_1),
    .I0(a[16]), .I1(a[17]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u28 (.O6(n51_R3x2_2), .O5(n52_R3x2_3),
    .I0(a[16]), .I1(a[17]), .I2(a[18]), .I3(b[14]), .I4(b[15]), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h8000800080008000)) u29 (.O(n53_R3x2_4),
    .I0(a[17]), .I1(a[18]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u30 (.O6(n54_R3x3_0), .O5(n55_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[16]), .I3(b[17]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u31 (.O(n56_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X10Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u32 (.O(n57_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X10Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u33 (.O(n58_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X10Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u34 (.O(n59_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X10Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u35 (.O6(n60_R3x3_0), .O5(n61_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[18]), .I3(b[19]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u36 (.O(n62_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u37 (.O(n63_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u38 (.O(n64_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u39 (.O(n65_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u40 (.O6(n66_R3x3_0), .O5(n67_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u41 (.O(n68_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X10Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u42 (.O(n69_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X10Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u43 (.O(n70_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X10Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u44 (.O(n71_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X10Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u45 (.O6(n72_R3x3_0), .O5(n73_R3x3_1),
    .I0(a[10]), .I1(a[11]), .I2(b[18]), .I3(b[19]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u46 (.O(n74_R3x3_2),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u47 (.O(n75_R3x3_3),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u48 (.O(n76_R3x3_4),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X10Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u49 (.O(n77_R3x3_5),
    .I0(a[10]), .I1(a[11]), .I2(a[12]), .I3(b[18]), .I4(b[19]), .I5(b[20]));
  (* RLOC = "X11Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u50 (.O6(n78_R3x3_0), .O5(n79_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u51 (.O(n80_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X11Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u52 (.O(n81_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X11Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u53 (.O(n82_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X11Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u54 (.O(n83_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X11Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u55 (.O6(n84_R3x3_0), .O5(n85_R3x3_1),
    .I0(a[14]), .I1(a[15]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u56 (.O(n86_R3x3_2),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u57 (.O(n87_R3x3_3),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u58 (.O(n88_R3x3_4),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u59 (.O(n89_R3x3_5),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u60 (.O6(n90_R3x3_0), .O5(n91_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u61 (.O(n92_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u62 (.O(n93_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u63 (.O(n94_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u64 (.O(n95_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u65 (.O6(n96_R3x3_0), .O5(n97_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u66 (.O(n98_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u67 (.O(n99_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u68 (.O(n100_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u69 (.O(n101_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X11Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u70 (.O6(n102_R3x3_0), .O5(n103_R3x3_1),
    .I0(a[19]), .I1(a[20]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u71 (.O(n104_R3x3_2),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X11Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u72 (.O(n105_R3x3_3),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X11Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u73 (.O(n106_R3x3_4),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X11Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u74 (.O(n107_R3x3_5),
    .I0(a[19]), .I1(a[20]), .I2(a[21]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X11Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u75 (.O6(n108_R3x3_0), .O5(n109_R3x3_1),
    .I0(a[20]), .I1(a[21]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u76 (.O(n110_R3x3_2),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u77 (.O(n111_R3x3_3),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'h983870F0C0000000)) u78 (.O(n112_R3x3_4),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X11Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hE0C0800000000000)) u79 (.O(n113_R3x3_5),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u80 (.O6(n114_ch0_8_p), .O5(n115_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u81 (.O6(n116_ch0_9_p), .O5(n117_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n115_ch0_8_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u82 (.O6(n118_ch0_10_p), .O5(n119_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n117_ch0_9_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u83 (.O6(n120_ch0_11_p), .O5(n121_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n119_ch0_10_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u84 (.O6(n122_ch0_12_p), .O5(n123_ch0_12_m),
    .I0(a[0]), .I1(b[12]), .I2(a[1]), .I3(b[11]), .I4(n121_ch0_11_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u85 (.O6(n124_ch0_13_p), .O5(n125_ch0_13_m),
    .I0(a[0]), .I1(b[13]), .I2(a[1]), .I3(b[12]), .I4(n123_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u86 (.O6(n126_ch0_14_p), .O5(n127_ch0_14_m),
    .I0(a[0]), .I1(b[14]), .I2(a[1]), .I3(b[13]), .I4(n125_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u87 (.O6(n128_ch0_15_p), .O5(n129_ch0_15_m),
    .I0(a[0]), .I1(b[15]), .I2(a[1]), .I3(b[14]), .I4(n127_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u88 (.O6(n130_ch0_16_p), .O5(n131_ch0_16_m),
    .I0(a[0]), .I1(b[16]), .I2(a[1]), .I3(b[15]), .I4(n129_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u89 (.O6(n132_ch0_17_p), .O5(n133_ch0_17_m),
    .I0(a[0]), .I1(b[17]), .I2(a[4]), .I3(b[13]), .I4(n131_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u90 (.O6(n134_ch0_18_p), .O5(n135_ch0_18_m),
    .I0(a[0]), .I1(b[18]), .I2(a[4]), .I3(b[14]), .I4(n133_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u91 (.O6(n136_ch0_19_p), .O5(n137_ch0_19_m),
    .I0(a[0]), .I1(b[19]), .I2(a[4]), .I3(b[15]), .I4(n135_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u92 (.O6(n138_ch0_20_p), .O5(n139_ch0_20_m),
    .I0(a[0]), .I1(b[20]), .I2(a[1]), .I3(b[19]), .I4(n137_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u93 (.O6(n140_ch0_21_p), .O5(n141_ch0_21_m),
    .I0(a[0]), .I1(b[21]), .I2(a[2]), .I3(b[19]), .I4(n139_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u94 (.O6(n142_ch0_22_p), .O5(n143_ch0_22_m),
    .I0(a[0]), .I1(b[22]), .I2(a[3]), .I3(b[19]), .I4(n141_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u95 (.O6(n144_ch0_23_p), .O5(n145_ch0_23_m),
    .I0(a[0]), .I1(b[23]), .I2(a[1]), .I3(b[22]), .I4(n143_ch0_22_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u96 (.O6(n146_ch0_24_p), .O5(n147_ch0_24_m),
    .I0(a[1]), .I1(b[23]), .I2(a[2]), .I3(b[22]), .I4(n145_ch0_23_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u97 (.O6(n148_ch0_25_p), .O5(n149_ch0_25_m),
    .I0(a[2]), .I1(b[23]), .I2(a[3]), .I3(b[22]), .I4(n147_ch0_24_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u98 (.O6(n150_ch0_26_p), .O5(n151_ch0_26_m),
    .I0(a[3]), .I1(b[23]), .I2(a[4]), .I3(b[22]), .I4(n149_ch0_25_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u99 (.O6(n152_ch0_27_p), .O5(n153_ch0_27_m),
    .I0(a[4]), .I1(b[23]), .I2(a[5]), .I3(b[22]), .I4(n151_ch0_26_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u100 (.O6(n154_ch0_28_p), .O5(n155_ch0_28_m),
    .I0(a[6]), .I1(b[22]), .I2(a[7]), .I3(b[21]), .I4(n153_ch0_27_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u101 (.O6(n156_ch0_29_p), .O5(n157_ch0_29_m),
    .I0(a[7]), .I1(b[22]), .I2(a[8]), .I3(b[21]), .I4(n155_ch0_28_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u102 (.O6(n158_ch0_30_p), .O5(n159_ch0_30_m),
    .I0(a[7]), .I1(b[23]), .I2(a[8]), .I3(b[22]), .I4(n157_ch0_29_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u103 (.O(n160_ch0_31_p),
    .I0(n159_ch0_30_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u104 (.O6(n209_ch0_11_p), .O5(n210_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(a[3]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u105 (.O6(n211_ch0_12_p), .O5(n212_ch0_12_m),
    .I0(a[2]), .I1(b[10]), .I2(a[3]), .I3(b[9]), .I4(n210_ch0_11_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u106 (.O6(n213_ch0_13_p), .O5(n214_ch0_13_m),
    .I0(a[2]), .I1(b[11]), .I2(a[3]), .I3(b[10]), .I4(n212_ch0_12_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u107 (.O6(n215_ch0_14_p), .O5(n216_ch0_14_m),
    .I0(a[2]), .I1(b[12]), .I2(a[3]), .I3(b[11]), .I4(n214_ch0_13_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u108 (.O6(n217_ch0_15_p), .O5(n218_ch0_15_m),
    .I0(a[3]), .I1(b[12]), .I2(a[4]), .I3(b[11]), .I4(n216_ch0_14_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u109 (.O6(n219_ch0_16_p), .O5(n220_ch0_16_m),
    .I0(a[4]), .I1(b[12]), .I2(a[5]), .I3(b[11]), .I4(n218_ch0_15_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u110 (.O6(n221_ch0_17_p), .O5(n222_ch0_17_m),
    .I0(a[5]), .I1(b[12]), .I2(a[6]), .I3(b[11]), .I4(n220_ch0_16_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u111 (.O6(n223_ch0_18_p), .O5(n224_ch0_18_m),
    .I0(a[5]), .I1(b[13]), .I2(a[6]), .I3(b[12]), .I4(n222_ch0_17_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u112 (.O6(n225_ch0_19_p), .O5(n226_ch0_19_m),
    .I0(a[5]), .I1(b[14]), .I2(a[7]), .I3(b[12]), .I4(n224_ch0_18_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u113 (.O6(n227_ch0_20_p), .O5(n228_ch0_20_m),
    .I0(a[4]), .I1(b[16]), .I2(a[5]), .I3(b[15]), .I4(n226_ch0_19_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u114 (.O6(n229_ch0_21_p), .O5(n230_ch0_21_m),
    .I0(a[4]), .I1(b[17]), .I2(a[5]), .I3(b[16]), .I4(n228_ch0_20_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u115 (.O6(n231_ch0_22_p), .O5(n232_ch0_22_m),
    .I0(a[5]), .I1(b[17]), .I2(a[6]), .I3(b[16]), .I4(n230_ch0_21_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u116 (.O6(n233_ch0_23_p), .O5(n234_ch0_23_m),
    .I0(a[6]), .I1(b[17]), .I2(a[7]), .I3(b[16]), .I4(n232_ch0_22_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u117 (.O6(n235_ch0_24_p), .O5(n236_ch0_24_m),
    .I0(a[7]), .I1(b[17]), .I2(a[8]), .I3(b[16]), .I4(n234_ch0_23_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u118 (.O6(n237_ch0_25_p), .O5(n238_ch0_25_m),
    .I0(a[4]), .I1(b[21]), .I2(n12_R2x1_0), .I3(n20_R2x1_0), .I4(n236_ch0_24_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u119 (.O6(n239_ch0_26_p), .O5(n240_ch0_26_m),
    .I0(a[5]), .I1(b[21]), .I2(a[7]), .I3(b[19]), .I4(n238_ch0_25_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u120 (.O6(n241_ch0_27_p), .O5(n242_ch0_27_m),
    .I0(a[6]), .I1(b[21]), .I2(a[7]), .I3(b[20]), .I4(n240_ch0_26_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u121 (.O6(n243_ch0_28_p), .O5(n244_ch0_28_m),
    .I0(a[8]), .I1(b[20]), .I2(a[9]), .I3(b[19]), .I4(n242_ch0_27_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u122 (.O6(n245_ch0_29_p), .O5(n246_ch0_29_m),
    .I0(a[9]), .I1(b[20]), .I2(a[12]), .I3(b[17]), .I4(n244_ch0_28_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u123 (.O6(n247_ch0_30_p), .O5(n248_ch0_30_m),
    .I0(a[9]), .I1(b[21]), .I2(a[13]), .I3(b[17]), .I4(n246_ch0_29_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u124 (.O6(n249_ch0_31_p), .O5(n250_ch0_31_m),
    .I0(a[8]), .I1(b[23]), .I2(a[9]), .I3(b[22]), .I4(n248_ch0_30_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u125 (.O6(n251_ch0_32_p), .O5(n252_ch0_32_m),
    .I0(a[9]), .I1(b[23]), .I2(a[10]), .I3(b[22]), .I4(n250_ch0_31_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u126 (.O6(n253_ch0_33_p), .O5(n254_ch0_33_m),
    .I0(a[11]), .I1(b[22]), .I2(a[12]), .I3(b[21]), .I4(n252_ch0_32_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u127 (.O6(n255_ch0_34_p), .O5(n256_ch0_34_m),
    .I0(a[12]), .I1(b[22]), .I2(a[13]), .I3(b[21]), .I4(n254_ch0_33_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u128 (.O6(n257_ch0_35_p), .O5(n258_ch0_35_m),
    .I0(a[13]), .I1(b[22]), .I2(a[14]), .I3(b[21]), .I4(n256_ch0_34_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u129 (.O6(n259_ch0_36_p), .O5(n260_ch0_36_m),
    .I0(a[14]), .I1(b[22]), .I2(a[15]), .I3(b[21]), .I4(n258_ch0_35_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u130 (.O6(n261_ch0_37_p), .O5(n262_ch0_37_m),
    .I0(a[14]), .I1(b[23]), .I2(a[15]), .I3(b[22]), .I4(n260_ch0_36_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u131 (.O(n263_ch0_38_p),
    .I0(n262_ch0_37_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u132 (.O6(n320_ch0_12_p), .O5(n321_ch0_12_m),
    .I0(a[4]), .I1(b[8]), .I2(a[5]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u133 (.O6(n322_ch0_13_p), .O5(n323_ch0_13_m),
    .I0(a[4]), .I1(b[9]), .I2(a[5]), .I3(b[8]), .I4(n321_ch0_12_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u134 (.O6(n324_ch0_14_p), .O5(n325_ch0_14_m),
    .I0(a[4]), .I1(b[10]), .I2(a[5]), .I3(b[9]), .I4(n323_ch0_13_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u135 (.O6(n326_ch0_15_p), .O5(n327_ch0_15_m),
    .I0(a[5]), .I1(b[10]), .I2(a[6]), .I3(b[9]), .I4(n325_ch0_14_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u136 (.O6(n328_ch0_16_p), .O5(n329_ch0_16_m),
    .I0(a[6]), .I1(b[10]), .I2(a[7]), .I3(b[9]), .I4(n327_ch0_15_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u137 (.O6(n330_ch0_17_p), .O5(n331_ch0_17_m),
    .I0(a[7]), .I1(b[10]), .I2(a[8]), .I3(b[9]), .I4(n329_ch0_16_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u138 (.O6(n332_ch0_18_p), .O5(n333_ch0_18_m),
    .I0(a[7]), .I1(b[11]), .I2(a[8]), .I3(b[10]), .I4(n331_ch0_17_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u139 (.O6(n334_ch0_19_p), .O5(n335_ch0_19_m),
    .I0(a[8]), .I1(b[11]), .I2(a[10]), .I3(b[9]), .I4(n333_ch0_18_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u140 (.O6(n336_ch0_20_p), .O5(n337_ch0_20_m),
    .I0(a[7]), .I1(b[13]), .I2(a[8]), .I3(b[12]), .I4(n335_ch0_19_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u141 (.O6(n338_ch0_21_p), .O5(n339_ch0_21_m),
    .I0(a[6]), .I1(b[15]), .I2(a[7]), .I3(b[14]), .I4(n337_ch0_20_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u142 (.O6(n340_ch0_22_p), .O5(n341_ch0_22_m),
    .I0(a[7]), .I1(b[15]), .I2(n40_R3x2_1), .I3(n44_R3x2_0), .I4(n339_ch0_21_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u143 (.O6(n342_ch0_23_p), .O5(n343_ch0_23_m),
    .I0(a[8]), .I1(b[15]), .I2(n41_R3x2_2), .I3(n45_R3x2_1), .I4(n341_ch0_22_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u144 (.O6(n344_ch0_24_p), .O5(n345_ch0_24_m),
    .I0(a[9]), .I1(b[15]), .I2(n42_R3x2_3), .I3(n46_R3x2_2), .I4(n343_ch0_23_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u145 (.O6(n346_ch0_25_p), .O5(n347_ch0_25_m),
    .I0(a[7]), .I1(b[18]), .I2(n43_R3x2_4), .I3(n47_R3x2_3), .I4(n345_ch0_24_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u146 (.O6(n348_ch0_26_p), .O5(n349_ch0_26_m),
    .I0(a[8]), .I1(b[18]), .I2(n13_R2x1_1), .I3(n21_R2x1_1), .I4(n347_ch0_25_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u147 (.O6(n350_ch0_27_p), .O5(n351_ch0_27_m),
    .I0(a[8]), .I1(b[19]), .I2(a[9]), .I3(b[18]), .I4(n349_ch0_26_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u148 (.O6(n352_ch0_28_p), .O5(n353_ch0_28_m),
    .I0(a[12]), .I1(b[16]), .I2(a[15]), .I3(b[13]), .I4(n351_ch0_27_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u149 (.O6(n354_ch0_29_p), .O5(n355_ch0_29_m),
    .I0(a[13]), .I1(b[16]), .I2(a[15]), .I3(b[14]), .I4(n353_ch0_28_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u150 (.O6(n356_ch0_30_p), .O5(n357_ch0_30_m),
    .I0(a[14]), .I1(b[16]), .I2(a[15]), .I3(b[15]), .I4(n355_ch0_29_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u151 (.O6(n358_ch0_31_p), .O5(n359_ch0_31_m),
    .I0(a[10]), .I1(b[21]), .I2(a[13]), .I3(b[18]), .I4(n357_ch0_30_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u152 (.O6(n360_ch0_32_p), .O5(n361_ch0_32_m),
    .I0(a[11]), .I1(b[21]), .I2(a[13]), .I3(b[19]), .I4(n359_ch0_31_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u153 (.O6(n362_ch0_33_p), .O5(n363_ch0_33_m),
    .I0(a[13]), .I1(b[20]), .I2(a[14]), .I3(b[19]), .I4(n361_ch0_32_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u154 (.O6(n364_ch0_34_p), .O5(n365_ch0_34_m),
    .I0(a[14]), .I1(b[20]), .I2(a[15]), .I3(b[19]), .I4(n363_ch0_33_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u155 (.O6(n366_ch0_35_p), .O5(n367_ch0_35_m),
    .I0(a[15]), .I1(b[20]), .I2(a[16]), .I3(b[19]), .I4(n365_ch0_34_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u156 (.O6(n368_ch0_36_p), .O5(n369_ch0_36_m),
    .I0(a[16]), .I1(b[20]), .I2(a[17]), .I3(b[19]), .I4(n367_ch0_35_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u157 (.O6(n370_ch0_37_p), .O5(n371_ch0_37_m),
    .I0(a[16]), .I1(b[21]), .I2(a[17]), .I3(b[20]), .I4(n369_ch0_36_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u158 (.O6(n372_ch0_38_p), .O5(n373_ch0_38_m),
    .I0(a[15]), .I1(b[23]), .I2(a[16]), .I3(b[22]), .I4(n371_ch0_37_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u159 (.O(n374_ch0_39_p),
    .I0(n373_ch0_38_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u160 (.O6(n431_ch0_3_p), .O5(n432_ch0_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[2]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u161 (.O6(n433_ch0_4_p), .O5(n434_ch0_4_m),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n432_ch0_3_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u162 (.O6(n435_ch0_5_p), .O5(n436_ch0_5_m),
    .I0(a[0]), .I1(b[5]), .I2(a[1]), .I3(b[4]), .I4(n434_ch0_4_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u163 (.O6(n437_ch0_6_p), .O5(n438_ch0_6_m),
    .I0(a[1]), .I1(b[5]), .I2(a[2]), .I3(b[4]), .I4(n436_ch0_5_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u164 (.O6(n439_ch0_7_p), .O5(n440_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(n438_ch0_6_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u165 (.O6(n441_ch0_8_p), .O5(n442_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(n440_ch0_7_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u166 (.O6(n443_ch0_9_p), .O5(n444_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n442_ch0_8_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u167 (.O6(n445_ch0_10_p), .O5(n446_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n444_ch0_9_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u168 (.O6(n447_ch0_11_p), .O5(n448_ch0_11_m),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n446_ch0_10_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u169 (.O6(n449_ch0_12_p), .O5(n450_ch0_12_m),
    .I0(a[6]), .I1(b[6]), .I2(a[7]), .I3(b[5]), .I4(n448_ch0_11_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u170 (.O6(n451_ch0_13_p), .O5(n452_ch0_13_m),
    .I0(a[6]), .I1(b[7]), .I2(a[7]), .I3(b[6]), .I4(n450_ch0_12_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u171 (.O6(n453_ch0_14_p), .O5(n454_ch0_14_m),
    .I0(a[6]), .I1(b[8]), .I2(a[7]), .I3(b[7]), .I4(n452_ch0_13_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u172 (.O6(n455_ch0_15_p), .O5(n456_ch0_15_m),
    .I0(a[7]), .I1(b[8]), .I2(a[8]), .I3(b[7]), .I4(n454_ch0_14_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u173 (.O6(n457_ch0_16_p), .O5(n458_ch0_16_m),
    .I0(a[8]), .I1(b[8]), .I2(a[10]), .I3(b[6]), .I4(n456_ch0_15_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u174 (.O6(n459_ch0_17_p), .O5(n460_ch0_17_m),
    .I0(a[10]), .I1(b[7]), .I2(a[11]), .I3(b[6]), .I4(n458_ch0_16_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u175 (.O6(n461_ch0_18_p), .O5(n462_ch0_18_m),
    .I0(a[10]), .I1(b[8]), .I2(a[11]), .I3(b[7]), .I4(n460_ch0_17_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u176 (.O6(n463_ch0_19_p), .O5(n464_ch0_19_m),
    .I0(a[11]), .I1(b[8]), .I2(n2_R1x2_0), .I3(n33_R2x3_4), .I4(n462_ch0_18_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u177 (.O6(n465_ch0_20_p), .O5(n466_ch0_20_m),
    .I0(a[11]), .I1(b[9]), .I2(n3_R1x2_1), .I3(n37_R2x3_3), .I4(n464_ch0_19_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u178 (.O6(n467_ch0_21_p), .O5(n468_ch0_21_m),
    .I0(a[8]), .I1(b[13]), .I2(n38_R2x3_4), .I3(n39_R3x2_0), .I4(n466_ch0_20_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u179 (.O6(n469_ch0_22_p), .O5(n470_ch0_22_m),
    .I0(a[8]), .I1(b[14]), .I2(n59_R3x3_5), .I3(n60_R3x3_0), .I4(n468_ch0_21_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u180 (.O6(n471_ch0_23_p), .O5(n472_ch0_23_m),
    .I0(a[9]), .I1(b[14]), .I2(n61_R3x3_1), .I3(n70_R3x3_4), .I4(n470_ch0_22_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u181 (.O6(n473_ch0_24_p), .O5(n474_ch0_24_m),
    .I0(a[10]), .I1(b[14]), .I2(n62_R3x3_2), .I3(n71_R3x3_5), .I4(n472_ch0_23_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u182 (.O6(n475_ch0_25_p), .O5(n476_ch0_25_m),
    .I0(a[9]), .I1(b[16]), .I2(n63_R3x3_3), .I3(n78_R3x3_0), .I4(n474_ch0_24_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u183 (.O6(n477_ch0_26_p), .O5(n478_ch0_26_m),
    .I0(a[10]), .I1(b[16]), .I2(n48_R3x2_4), .I3(n64_R3x3_4), .I4(n476_ch0_25_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u184 (.O6(n479_ch0_27_p), .O5(n480_ch0_27_m),
    .I0(a[11]), .I1(b[16]), .I2(n14_R2x1_0), .I3(n65_R3x3_5), .I4(n478_ch0_26_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u185 (.O6(n481_ch0_28_p), .O5(n482_ch0_28_m),
    .I0(a[16]), .I1(b[12]), .I2(n8_R2x1_0), .I3(n15_R2x1_1), .I4(n480_ch0_27_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u186 (.O6(n483_ch0_29_p), .O5(n484_ch0_29_m),
    .I0(a[16]), .I1(b[13]), .I2(a[17]), .I3(b[12]), .I4(n482_ch0_28_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u187 (.O6(n485_ch0_30_p), .O5(n486_ch0_30_m),
    .I0(a[17]), .I1(b[13]), .I2(a[18]), .I3(b[12]), .I4(n484_ch0_29_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u188 (.O6(n487_ch0_31_p), .O5(n488_ch0_31_m),
    .I0(a[14]), .I1(b[17]), .I2(a[15]), .I3(b[16]), .I4(n486_ch0_30_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u189 (.O6(n489_ch0_32_p), .O5(n490_ch0_32_m),
    .I0(a[14]), .I1(b[18]), .I2(a[15]), .I3(b[17]), .I4(n488_ch0_31_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u190 (.O6(n491_ch0_33_p), .O5(n492_ch0_33_m),
    .I0(a[15]), .I1(b[18]), .I2(a[16]), .I3(b[17]), .I4(n490_ch0_32_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u191 (.O(n493_ch0_34_p),
    .I0(n492_ch0_33_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u192 (.O6(n558_ch0_13_p), .O5(n559_ch0_13_m),
    .I0(a[8]), .I1(b[5]), .I2(a[9]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u193 (.O6(n560_ch0_14_p), .O5(n561_ch0_14_m),
    .I0(a[8]), .I1(b[6]), .I2(a[9]), .I3(b[5]), .I4(n559_ch0_13_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u194 (.O6(n562_ch0_15_p), .O5(n563_ch0_15_m),
    .I0(a[10]), .I1(b[5]), .I2(a[11]), .I3(b[4]), .I4(n561_ch0_14_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u195 (.O6(n564_ch0_16_p), .O5(n565_ch0_16_m),
    .I0(a[11]), .I1(b[5]), .I2(a[12]), .I3(b[4]), .I4(n563_ch0_15_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u196 (.O6(n566_ch0_17_p), .O5(n567_ch0_17_m),
    .I0(a[13]), .I1(b[4]), .I2(n6_R1x2_0), .I3(n31_R2x3_2), .I4(n565_ch0_16_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u197 (.O6(n568_ch0_18_p), .O5(n569_ch0_18_m),
    .I0(a[14]), .I1(b[4]), .I2(n7_R1x2_1), .I3(n32_R2x3_3), .I4(n567_ch0_17_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u198 (.O6(n570_ch0_19_p), .O5(n571_ch0_19_m),
    .I0(a[14]), .I1(b[5]), .I2(n36_R2x3_2), .I3(n56_R3x3_2), .I4(n569_ch0_18_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u199 (.O6(n572_ch0_20_p), .O5(n573_ch0_20_m),
    .I0(a[12]), .I1(b[8]), .I2(n57_R3x3_3), .I3(n67_R3x3_1), .I4(n571_ch0_19_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u200 (.O6(n574_ch0_21_p), .O5(n575_ch0_21_m),
    .I0(a[12]), .I1(b[9]), .I2(n58_R3x3_4), .I3(n68_R3x3_2), .I4(n573_ch0_20_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u201 (.O6(n576_ch0_22_p), .O5(n577_ch0_22_m),
    .I0(a[9]), .I1(b[13]), .I2(n69_R3x3_3), .I3(n84_R3x3_0), .I4(n575_ch0_21_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u202 (.O6(n578_ch0_23_p), .O5(n579_ch0_23_m),
    .I0(a[10]), .I1(b[13]), .I2(n85_R3x3_1), .I3(n93_R3x3_3), .I4(n577_ch0_22_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u203 (.O6(n580_ch0_24_p), .O5(n581_ch0_24_m),
    .I0(a[11]), .I1(b[13]), .I2(n86_R3x3_2), .I3(n94_R3x3_4), .I4(n579_ch0_23_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u204 (.O6(n582_ch0_25_p), .O5(n583_ch0_25_m),
    .I0(a[10]), .I1(b[15]), .I2(n87_R3x3_3), .I3(n95_R3x3_5), .I4(n581_ch0_24_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u205 (.O6(n584_ch0_26_p), .O5(n585_ch0_26_m),
    .I0(a[11]), .I1(b[15]), .I2(n79_R3x3_1), .I3(n88_R3x3_4), .I4(n583_ch0_25_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u206 (.O6(n586_ch0_27_p), .O5(n587_ch0_27_m),
    .I0(a[15]), .I1(b[12]), .I2(n80_R3x3_2), .I3(n89_R3x3_5), .I4(n585_ch0_26_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u207 (.O6(n588_ch0_28_p), .O5(n589_ch0_28_m),
    .I0(a[17]), .I1(b[11]), .I2(n72_R3x3_0), .I3(n81_R3x3_3), .I4(n587_ch0_27_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u208 (.O6(n590_ch0_29_p), .O5(n591_ch0_29_m),
    .I0(a[18]), .I1(b[11]), .I2(n9_R2x1_1), .I3(n73_R3x3_1), .I4(n589_ch0_28_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u209 (.O6(n592_ch0_30_p), .O5(n593_ch0_30_m),
    .I0(a[19]), .I1(b[11]), .I2(n49_R3x2_0), .I3(n74_R3x3_2), .I4(n591_ch0_29_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u210 (.O6(n594_ch0_31_p), .O5(n595_ch0_31_m),
    .I0(a[18]), .I1(b[13]), .I2(a[19]), .I3(b[12]), .I4(n593_ch0_30_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u211 (.O6(n596_ch0_32_p), .O5(n597_ch0_32_m),
    .I0(a[16]), .I1(b[16]), .I2(a[19]), .I3(b[13]), .I4(n595_ch0_31_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u212 (.O6(n598_ch0_33_p), .O5(n599_ch0_33_m),
    .I0(a[17]), .I1(b[16]), .I2(a[19]), .I3(b[14]), .I4(n597_ch0_32_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u213 (.O6(n600_ch0_34_p), .O5(n601_ch0_34_m),
    .I0(a[16]), .I1(b[18]), .I2(a[17]), .I3(b[17]), .I4(n599_ch0_33_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u214 (.O6(n602_ch0_35_p), .O5(n603_ch0_35_m),
    .I0(a[17]), .I1(b[18]), .I2(a[18]), .I3(b[17]), .I4(n601_ch0_34_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u215 (.O6(n604_ch0_36_p), .O5(n605_ch0_36_m),
    .I0(a[18]), .I1(b[18]), .I2(a[19]), .I3(b[17]), .I4(n603_ch0_35_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u216 (.O6(n606_ch0_37_p), .O5(n607_ch0_37_m),
    .I0(a[18]), .I1(b[19]), .I2(a[19]), .I3(b[18]), .I4(n605_ch0_36_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u217 (.O6(n608_ch0_38_p), .O5(n609_ch0_38_m),
    .I0(a[17]), .I1(b[21]), .I2(a[18]), .I3(b[20]), .I4(n607_ch0_37_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u218 (.O6(n610_ch0_39_p), .O5(n611_ch0_39_m),
    .I0(a[16]), .I1(b[23]), .I2(a[17]), .I3(b[22]), .I4(n609_ch0_38_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u219 (.O6(n612_ch0_40_p), .O5(n613_ch0_40_m),
    .I0(a[17]), .I1(b[23]), .I2(a[18]), .I3(b[22]), .I4(n611_ch0_39_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u220 (.O6(n614_ch0_41_p), .O5(n615_ch0_41_m),
    .I0(a[18]), .I1(b[23]), .I2(a[19]), .I3(b[22]), .I4(n613_ch0_40_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u221 (.O6(n616_ch0_42_p), .O5(n617_ch0_42_m),
    .I0(a[19]), .I1(b[23]), .I2(a[20]), .I3(b[22]), .I4(n615_ch0_41_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u222 (.O6(n618_ch0_43_p), .O5(n619_ch0_43_m),
    .I0(a[20]), .I1(b[23]), .I2(a[21]), .I3(b[22]), .I4(n617_ch0_42_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u223 (.O(n620_ch0_44_p),
    .I0(n619_ch0_43_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u224 (.O6(n685_ch0_7_p), .O5(n686_ch0_7_m),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u225 (.O6(n687_ch0_8_p), .O5(n688_ch0_8_m),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n686_ch0_7_m), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u226 (.O6(n689_ch0_9_p), .O5(n690_ch0_9_m),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n688_ch0_8_m), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u227 (.O6(n691_ch0_10_p), .O5(n692_ch0_10_m),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n690_ch0_9_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u228 (.O6(n693_ch0_11_p), .O5(n694_ch0_11_m),
    .I0(a[6]), .I1(b[5]), .I2(a[7]), .I3(b[4]), .I4(n692_ch0_10_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u229 (.O6(n695_ch0_12_p), .O5(n696_ch0_12_m),
    .I0(a[8]), .I1(b[4]), .I2(a[9]), .I3(b[3]), .I4(n694_ch0_11_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u230 (.O6(n697_ch0_13_p), .O5(n698_ch0_13_m),
    .I0(a[10]), .I1(b[3]), .I2(a[11]), .I3(b[2]), .I4(n696_ch0_12_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u231 (.O6(n699_ch0_14_p), .O5(n700_ch0_14_m),
    .I0(a[10]), .I1(b[4]), .I2(a[11]), .I3(b[3]), .I4(n698_ch0_13_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u232 (.O6(n701_ch0_15_p), .O5(n702_ch0_15_m),
    .I0(a[12]), .I1(b[3]), .I2(n4_R1x2_0), .I3(n29_R2x3_0), .I4(n700_ch0_14_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u233 (.O6(n703_ch0_16_p), .O5(n704_ch0_16_m),
    .I0(a[13]), .I1(b[3]), .I2(n5_R1x2_1), .I3(n30_R2x3_1), .I4(n702_ch0_15_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u234 (.O6(n705_ch0_17_p), .O5(n706_ch0_17_m),
    .I0(a[14]), .I1(b[3]), .I2(n34_R2x3_0), .I3(n54_R3x3_0), .I4(n704_ch0_16_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u235 (.O6(n707_ch0_18_p), .O5(n708_ch0_18_m),
    .I0(a[15]), .I1(b[3]), .I2(n35_R2x3_1), .I3(n55_R3x3_1), .I4(n706_ch0_17_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u236 (.O6(n709_ch0_19_p), .O5(n710_ch0_19_m),
    .I0(a[15]), .I1(b[4]), .I2(n66_R3x3_0), .I3(n102_R3x3_0), .I4(n708_ch0_18_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u237 (.O6(n711_ch0_20_p), .O5(n712_ch0_20_m),
    .I0(a[14]), .I1(b[6]), .I2(n90_R3x3_0), .I3(n103_R3x3_1), .I4(n710_ch0_19_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u238 (.O6(n713_ch0_21_p), .O5(n714_ch0_21_m),
    .I0(a[13]), .I1(b[8]), .I2(n91_R3x3_1), .I3(n104_R3x3_2), .I4(n712_ch0_20_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u239 (.O6(n715_ch0_22_p), .O5(n716_ch0_22_m),
    .I0(a[12]), .I1(b[10]), .I2(n92_R3x3_2), .I3(n105_R3x3_3), .I4(n714_ch0_21_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u240 (.O6(n717_ch0_23_p), .O5(n718_ch0_23_m),
    .I0(a[12]), .I1(b[11]), .I2(n106_R3x3_4), .I3(n108_R3x3_0), .I4(n716_ch0_22_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u241 (.O6(n719_ch0_24_p), .O5(n720_ch0_24_m),
    .I0(a[12]), .I1(b[12]), .I2(n107_R3x3_5), .I3(n109_R3x3_1), .I4(n718_ch0_23_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u242 (.O6(n721_ch0_25_p), .O5(n722_ch0_25_m),
    .I0(a[11]), .I1(b[14]), .I2(n96_R3x3_0), .I3(n110_R3x3_2), .I4(n720_ch0_24_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u243 (.O6(n723_ch0_26_p), .O5(n724_ch0_26_m),
    .I0(a[14]), .I1(b[12]), .I2(n97_R3x3_1), .I3(n111_R3x3_3), .I4(n722_ch0_25_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u244 (.O6(n725_ch0_27_p), .O5(n726_ch0_27_m),
    .I0(a[16]), .I1(b[11]), .I2(n98_R3x3_2), .I3(n112_R3x3_4), .I4(n724_ch0_26_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u245 (.O6(n727_ch0_28_p), .O5(n728_ch0_28_m),
    .I0(a[20]), .I1(b[8]), .I2(n99_R3x3_3), .I3(n113_R3x3_5), .I4(n726_ch0_27_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u246 (.O6(n729_ch0_29_p), .O5(n730_ch0_29_m),
    .I0(a[20]), .I1(b[9]), .I2(n82_R3x3_4), .I3(n100_R3x3_4), .I4(n728_ch0_28_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u247 (.O6(n731_ch0_30_p), .O5(n732_ch0_30_m),
    .I0(a[20]), .I1(b[10]), .I2(n83_R3x3_5), .I3(n101_R3x3_5), .I4(n730_ch0_29_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u248 (.O6(n733_ch0_31_p), .O5(n734_ch0_31_m),
    .I0(a[20]), .I1(b[11]), .I2(n50_R3x2_1), .I3(n75_R3x3_3), .I4(n732_ch0_30_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u249 (.O6(n735_ch0_32_p), .O5(n736_ch0_32_m),
    .I0(a[20]), .I1(b[12]), .I2(n51_R3x2_2), .I3(n76_R3x3_4), .I4(n734_ch0_31_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u250 (.O6(n737_ch0_33_p), .O5(n738_ch0_33_m),
    .I0(a[20]), .I1(b[13]), .I2(n16_R2x1_0), .I3(n52_R3x2_3), .I4(n736_ch0_32_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877880808080)) u251 (.O6(n739_ch0_34_p), .O5(n740_ch0_34_m),
    .I0(a[18]), .I1(b[16]), .I2(n17_R2x1_1), .I3(n738_ch0_33_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u252 (.O6(n741_ch0_35_p), .O5(n742_ch0_35_m),
    .I0(a[19]), .I1(b[16]), .I2(n18_R2x1_0), .I3(n22_R2x1_0), .I4(n740_ch0_34_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u253 (.O6(n743_ch0_36_p), .O5(n744_ch0_36_m),
    .I0(a[20]), .I1(b[16]), .I2(n19_R2x1_1), .I3(n23_R2x1_1), .I4(n742_ch0_35_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u254 (.O6(n745_ch0_37_p), .O5(n746_ch0_37_m),
    .I0(a[20]), .I1(b[17]), .I2(a[21]), .I3(b[16]), .I4(n744_ch0_36_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u255 (.O6(n747_ch0_38_p), .O5(n748_ch0_38_m),
    .I0(a[19]), .I1(b[19]), .I2(a[20]), .I3(b[18]), .I4(n746_ch0_37_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u256 (.O6(n749_ch0_39_p), .O5(n750_ch0_39_m),
    .I0(a[18]), .I1(b[21]), .I2(a[19]), .I3(b[20]), .I4(n748_ch0_38_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u257 (.O6(n751_ch0_40_p), .O5(n752_ch0_40_m),
    .I0(a[19]), .I1(b[21]), .I2(a[20]), .I3(b[20]), .I4(n750_ch0_39_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u258 (.O6(n753_ch0_41_p), .O5(n754_ch0_41_m),
    .I0(a[20]), .I1(b[21]), .I2(a[21]), .I3(b[20]), .I4(n752_ch0_40_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u259 (.O(n755_ch0_42_p),
    .I0(n754_ch0_41_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X11Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u260 (.O6(n828_C2o0g_0), .O5(n829_C2o0g_1),
    .I0(a[20]), .I1(b[19]), .I2(a[21]), .I3(b[18]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u261 (.O6(n830_C2o0g_0), .O5(n831_C2o0g_1),
    .I0(a[21]), .I1(b[21]), .I2(a[22]), .I3(b[20]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u262 (.O6(n832_C2o1g_0), .O5(n833_C2o1g_1),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n28_R2x3_4), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u263 (.O6(n834_C2o1g_0), .O5(n835_C2o1g_1),
    .I0(a[19]), .I1(b[15]), .I2(a[20]), .I3(b[14]), .I4(n53_R3x2_4), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7888788880008000)) u264 (.O6(n836_ch1_5_p), .O5(n837_ch1_5_m),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u265 (.O6(n838_ch1_6_p), .O5(n839_ch1_6_m),
    .I0(a[3]), .I1(b[3]), .I2(a[4]), .I3(b[2]), .I4(n837_ch1_5_m), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u266 (.O6(n840_ch1_7_p), .O5(n841_ch1_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n839_ch1_6_m), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u267 (.O6(n842_ch1_8_p), .O5(n843_ch1_8_m),
    .I0(a[6]), .I1(b[2]), .I2(n161_sum0_8), .I3(n504_sum0_8), .I4(n841_ch1_7_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u268 (.O6(n844_ch1_9_p), .O5(n845_ch1_9_m),
    .I0(a[6]), .I1(b[3]), .I2(n10_R2x1_0), .I3(n163_sum0_9), .I4(n843_ch1_8_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u269 (.O6(n846_ch1_10_p), .O5(n847_ch1_10_m),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n845_ch1_9_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8777788880008000)) u270 (.O6(n848_ch1_11_p), .O5(n849_ch1_11_m),
    .I0(a[8]), .I1(b[3]), .I2(a[9]), .I3(b[2]), .I4(n847_ch1_10_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u271 (.O6(n850_ch1_12_p), .O5(n851_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n169_sum0_12), .I3(n266_sum0_12), .I4(n849_ch1_11_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u272 (.O6(n852_ch1_13_p), .O5(n853_ch1_13_m),
    .I0(a[12]), .I1(b[1]), .I2(n171_sum0_13), .I3(n268_sum0_13), .I4(n851_ch1_12_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u273 (.O6(n854_ch1_14_p), .O5(n855_ch1_14_m),
    .I0(a[12]), .I1(b[2]), .I2(n173_sum0_14), .I3(n270_sum0_14), .I4(n853_ch1_13_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u274 (.O6(n856_ch1_15_p), .O5(n857_ch1_15_m),
    .I0(a[13]), .I1(b[2]), .I2(n175_sum0_15), .I3(n272_sum0_15), .I4(n855_ch1_14_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u275 (.O6(n858_ch1_16_p), .O5(n859_ch1_16_m),
    .I0(a[14]), .I1(b[2]), .I2(n177_sum0_16), .I3(n274_sum0_16), .I4(n857_ch1_15_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u276 (.O6(n860_ch1_17_p), .O5(n861_ch1_17_m),
    .I0(a[15]), .I1(b[2]), .I2(n179_sum0_17), .I3(n276_sum0_17), .I4(n859_ch1_16_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u277 (.O6(n862_ch1_18_p), .O5(n863_ch1_18_m),
    .I0(a[16]), .I1(b[2]), .I2(n181_sum0_18), .I3(n278_sum0_18), .I4(n861_ch1_17_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u278 (.O6(n864_ch1_19_p), .O5(n865_ch1_19_m),
    .I0(a[16]), .I1(b[3]), .I2(n183_sum0_19), .I3(n280_sum0_19), .I4(n863_ch1_18_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u279 (.O6(n866_ch1_20_p), .O5(n867_ch1_20_m),
    .I0(a[15]), .I1(b[5]), .I2(n185_sum0_20), .I3(n282_sum0_20), .I4(n865_ch1_19_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u280 (.O6(n868_ch1_21_p), .O5(n869_ch1_21_m),
    .I0(a[14]), .I1(b[7]), .I2(n187_sum0_21), .I3(n284_sum0_21), .I4(n867_ch1_20_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u281 (.O6(n870_ch1_22_p), .O5(n871_ch1_22_m),
    .I0(a[13]), .I1(b[9]), .I2(n189_sum0_22), .I3(n286_sum0_22), .I4(n869_ch1_21_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u282 (.O6(n872_ch1_23_p), .O5(n873_ch1_23_m),
    .I0(a[13]), .I1(b[10]), .I2(n191_sum0_23), .I3(n288_sum0_23), .I4(n871_ch1_22_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u283 (.O6(n874_ch1_24_p), .O5(n875_ch1_24_m),
    .I0(a[13]), .I1(b[11]), .I2(n193_sum0_24), .I3(n290_sum0_24), .I4(n873_ch1_23_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u284 (.O6(n876_ch1_25_p), .O5(n877_ch1_25_m),
    .I0(a[13]), .I1(b[12]), .I2(n195_sum0_25), .I3(n292_sum0_25), .I4(n875_ch1_24_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u285 (.O6(n878_ch1_26_p), .O5(n879_ch1_26_m),
    .I0(a[19]), .I1(b[7]), .I2(n197_sum0_26), .I3(n294_sum0_26), .I4(n877_ch1_25_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u286 (.O6(n880_ch1_27_p), .O5(n881_ch1_27_m),
    .I0(a[20]), .I1(b[7]), .I2(n199_sum0_27), .I3(n296_sum0_27), .I4(n879_ch1_26_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u287 (.O6(n882_ch1_28_p), .O5(n883_ch1_28_m),
    .I0(a[21]), .I1(b[7]), .I2(n201_sum0_28), .I3(n298_sum0_28), .I4(n881_ch1_27_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u288 (.O6(n884_ch1_29_p), .O5(n885_ch1_29_m),
    .I0(a[21]), .I1(b[8]), .I2(n203_sum0_29), .I3(n300_sum0_29), .I4(n883_ch1_28_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u289 (.O6(n886_ch1_30_p), .O5(n887_ch1_30_m),
    .I0(a[21]), .I1(b[9]), .I2(n205_sum0_30), .I3(n302_sum0_30), .I4(n885_ch1_29_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u290 (.O6(n888_ch1_31_p), .O5(n889_ch1_31_m),
    .I0(a[21]), .I1(b[10]), .I2(n207_sum0_31), .I3(n304_sum0_31), .I4(n887_ch1_30_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u291 (.O6(n890_ch1_32_p), .O5(n891_ch1_32_m),
    .I0(a[21]), .I1(b[11]), .I2(n208_co0_31), .I3(n306_sum0_32), .I4(n889_ch1_31_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u292 (.O6(n892_ch1_33_p), .O5(n893_ch1_33_m),
    .I0(a[21]), .I1(b[12]), .I2(n77_R3x3_5), .I3(n308_sum0_33), .I4(n891_ch1_32_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u293 (.O6(n894_ch1_34_p), .O5(n895_ch1_34_m),
    .I0(a[21]), .I1(b[13]), .I2(n310_sum0_34), .I3(n419_sum0_34), .I4(n893_ch1_33_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u294 (.O6(n896_ch1_35_p), .O5(n897_ch1_35_m),
    .I0(a[20]), .I1(b[15]), .I2(n312_sum0_35), .I3(n421_sum0_35), .I4(n895_ch1_34_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u295 (.O(n898_ch1_36_p),
    .I0(n897_ch1_35_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X7Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u296 (.O6(n963_ch1_10_p), .O5(n964_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n11_R2x1_1), .I3(n165_sum0_10), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u297 (.O6(n965_ch1_11_p), .O5(n966_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n167_sum0_11), .I3(n264_sum0_11), .I4(n964_ch1_10_m), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u298 (.O6(n967_ch1_12_p), .O5(n968_ch1_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n375_sum0_12), .I3(n512_sum0_12), .I4(n966_ch1_11_m), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877880808080)) u299 (.O6(n969_ch1_13_p), .O5(n970_ch1_13_m),
    .I0(a[13]), .I1(b[0]), .I2(n377_sum0_13), .I3(n968_ch1_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u300 (.O6(n971_ch1_14_p), .O5(n972_ch1_14_m),
    .I0(a[13]), .I1(b[1]), .I2(n379_sum0_14), .I3(n516_sum0_14), .I4(n970_ch1_13_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u301 (.O6(n973_ch1_15_p), .O5(n974_ch1_15_m),
    .I0(a[14]), .I1(b[1]), .I2(n381_sum0_15), .I3(n518_sum0_15), .I4(n972_ch1_14_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u302 (.O6(n975_ch1_16_p), .O5(n976_ch1_16_m),
    .I0(a[15]), .I1(b[1]), .I2(n383_sum0_16), .I3(n520_sum0_16), .I4(n974_ch1_15_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u303 (.O6(n977_ch1_17_p), .O5(n978_ch1_17_m),
    .I0(a[16]), .I1(b[1]), .I2(n385_sum0_17), .I3(n522_sum0_17), .I4(n976_ch1_16_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u304 (.O6(n979_ch1_18_p), .O5(n980_ch1_18_m),
    .I0(a[17]), .I1(b[1]), .I2(n387_sum0_18), .I3(n524_sum0_18), .I4(n978_ch1_17_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u305 (.O6(n981_ch1_19_p), .O5(n982_ch1_19_m),
    .I0(a[17]), .I1(b[2]), .I2(n389_sum0_19), .I3(n526_sum0_19), .I4(n980_ch1_18_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u306 (.O6(n983_ch1_20_p), .O5(n984_ch1_20_m),
    .I0(a[16]), .I1(b[4]), .I2(n391_sum0_20), .I3(n528_sum0_20), .I4(n982_ch1_19_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u307 (.O6(n985_ch1_21_p), .O5(n986_ch1_21_m),
    .I0(a[15]), .I1(b[6]), .I2(n393_sum0_21), .I3(n530_sum0_21), .I4(n984_ch1_20_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u308 (.O6(n987_ch1_22_p), .O5(n988_ch1_22_m),
    .I0(a[15]), .I1(b[7]), .I2(n395_sum0_22), .I3(n532_sum0_22), .I4(n986_ch1_21_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u309 (.O6(n989_ch1_23_p), .O5(n990_ch1_23_m),
    .I0(a[22]), .I1(b[1]), .I2(n397_sum0_23), .I3(n534_sum0_23), .I4(n988_ch1_22_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u310 (.O6(n991_ch1_24_p), .O5(n992_ch1_24_m),
    .I0(a[22]), .I1(b[2]), .I2(n399_sum0_24), .I3(n536_sum0_24), .I4(n990_ch1_23_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u311 (.O6(n993_ch1_25_p), .O5(n994_ch1_25_m),
    .I0(a[19]), .I1(b[6]), .I2(n401_sum0_25), .I3(n538_sum0_25), .I4(n992_ch1_24_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u312 (.O6(n995_ch1_26_p), .O5(n996_ch1_26_m),
    .I0(a[20]), .I1(b[6]), .I2(n403_sum0_26), .I3(n540_sum0_26), .I4(n994_ch1_25_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u313 (.O6(n997_ch1_27_p), .O5(n998_ch1_27_m),
    .I0(a[21]), .I1(b[6]), .I2(n405_sum0_27), .I3(n542_sum0_27), .I4(n996_ch1_26_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u314 (.O6(n999_ch1_28_p), .O5(n1000_ch1_28_m),
    .I0(a[22]), .I1(b[6]), .I2(n407_sum0_28), .I3(n544_sum0_28), .I4(n998_ch1_27_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u315 (.O6(n1001_ch1_29_p), .O5(n1002_ch1_29_m),
    .I0(a[22]), .I1(b[7]), .I2(n409_sum0_29), .I3(n546_sum0_29), .I4(n1000_ch1_28_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u316 (.O6(n1003_ch1_30_p), .O5(n1004_ch1_30_m),
    .I0(a[22]), .I1(b[8]), .I2(n411_sum0_30), .I3(n548_sum0_30), .I4(n1002_ch1_29_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u317 (.O6(n1005_ch1_31_p), .O5(n1006_ch1_31_m),
    .I0(a[22]), .I1(b[9]), .I2(n413_sum0_31), .I3(n550_sum0_31), .I4(n1004_ch1_30_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u318 (.O6(n1007_ch1_32_p), .O5(n1008_ch1_32_m),
    .I0(a[22]), .I1(b[10]), .I2(n415_sum0_32), .I3(n552_sum0_32), .I4(n1006_ch1_31_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u319 (.O6(n1009_ch1_33_p), .O5(n1010_ch1_33_m),
    .I0(a[22]), .I1(b[11]), .I2(n417_sum0_33), .I3(n554_sum0_33), .I4(n1008_ch1_32_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u320 (.O6(n1011_ch1_34_p), .O5(n1012_ch1_34_m),
    .I0(a[22]), .I1(b[12]), .I2(n556_sum0_34), .I3(n663_sum0_34), .I4(n1010_ch1_33_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u321 (.O6(n1013_ch1_35_p), .O5(n1014_ch1_35_m),
    .I0(a[22]), .I1(b[13]), .I2(n557_co0_34), .I3(n665_sum0_35), .I4(n1012_ch1_34_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u322 (.O6(n1015_ch1_36_p), .O5(n1016_ch1_36_m),
    .I0(a[21]), .I1(b[15]), .I2(n314_sum0_36), .I3(n423_sum0_36), .I4(n1014_ch1_35_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u323 (.O6(n1017_ch1_37_p), .O5(n1018_ch1_37_m),
    .I0(a[22]), .I1(b[15]), .I2(n316_sum0_37), .I3(n425_sum0_37), .I4(n1016_ch1_36_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u324 (.O6(n1019_ch1_38_p), .O5(n1020_ch1_38_m),
    .I0(a[21]), .I1(b[17]), .I2(n318_sum0_38), .I3(n427_sum0_38), .I4(n1018_ch1_37_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u325 (.O6(n1021_ch1_39_p), .O5(n1022_ch1_39_m),
    .I0(a[22]), .I1(b[17]), .I2(n319_co0_38), .I3(n429_sum0_39), .I4(n1020_ch1_38_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u326 (.O6(n1023_ch1_40_p), .O5(n1024_ch1_40_m),
    .I0(a[21]), .I1(b[19]), .I2(n430_co0_39), .I3(n675_sum0_40), .I4(n1022_ch1_39_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u327 (.O(n1025_ch1_41_p),
    .I0(n1024_ch1_40_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X8Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u328 (.O6(n1090_ch1_5_p), .O5(n1091_ch1_5_m),
    .I0(a[4]), .I1(b[1]), .I2(n498_sum0_5), .I3(n833_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u329 (.O6(n1092_ch1_6_p), .O5(n1093_ch1_6_m),
    .I0(a[5]), .I1(b[1]), .I2(n1_R1x1_0), .I3(n500_sum0_6), .I4(n1091_ch1_5_m), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u330 (.O6(n1094_ch1_7_p), .O5(n1095_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n502_sum0_7), .I3(n756_sum0_7), .I4(n1093_ch1_6_m), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877880808080)) u331 (.O6(n1096_ch1_8_p), .O5(n1097_ch1_8_m),
    .I0(a[7]), .I1(b[1]), .I2(n758_sum0_8), .I3(n1095_ch1_7_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u332 (.O6(n1098_ch1_9_p), .O5(n1099_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n506_sum0_9), .I3(n760_sum0_9), .I4(n1097_ch1_8_m), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u333 (.O6(n1100_ch1_10_p), .O5(n1101_ch1_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n508_sum0_10), .I3(n762_sum0_10), .I4(n1099_ch1_9_m), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u334 (.O6(n1102_ch1_11_p), .O5(n1103_ch1_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n510_sum0_11), .I3(n764_sum0_11), .I4(n1101_ch1_10_m), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877880808080)) u335 (.O6(n1104_ch1_12_p), .O5(n1105_ch1_12_m),
    .I0(a[12]), .I1(b[0]), .I2(n766_sum0_12), .I3(n1103_ch1_11_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u336 (.O6(n1106_ch1_13_p), .O5(n1107_ch1_13_m),
    .I0(n514_sum0_13), .I1(n621_sum0_13), .I2(n768_sum0_13), .I3(n1105_ch1_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u337 (.O6(n1108_ch1_14_p), .O5(n1109_ch1_14_m),
    .I0(a[14]), .I1(b[0]), .I2(n623_sum0_14), .I3(n770_sum0_14), .I4(n1107_ch1_13_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u338 (.O6(n1110_ch1_15_p), .O5(n1111_ch1_15_m),
    .I0(a[15]), .I1(b[0]), .I2(n625_sum0_15), .I3(n772_sum0_15), .I4(n1109_ch1_14_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u339 (.O6(n1112_ch1_16_p), .O5(n1113_ch1_16_m),
    .I0(a[16]), .I1(b[0]), .I2(n627_sum0_16), .I3(n774_sum0_16), .I4(n1111_ch1_15_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u340 (.O6(n1114_ch1_17_p), .O5(n1115_ch1_17_m),
    .I0(a[17]), .I1(b[0]), .I2(n629_sum0_17), .I3(n776_sum0_17), .I4(n1113_ch1_16_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u341 (.O6(n1116_ch1_18_p), .O5(n1117_ch1_18_m),
    .I0(a[18]), .I1(b[0]), .I2(n631_sum0_18), .I3(n778_sum0_18), .I4(n1115_ch1_17_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u342 (.O6(n1118_ch1_19_p), .O5(n1119_ch1_19_m),
    .I0(a[18]), .I1(b[1]), .I2(n633_sum0_19), .I3(n780_sum0_19), .I4(n1117_ch1_18_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u343 (.O6(n1120_ch1_20_p), .O5(n1121_ch1_20_m),
    .I0(a[18]), .I1(b[2]), .I2(n635_sum0_20), .I3(n782_sum0_20), .I4(n1119_ch1_19_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u344 (.O6(n1122_ch1_21_p), .O5(n1123_ch1_21_m),
    .I0(a[16]), .I1(b[5]), .I2(n637_sum0_21), .I3(n784_sum0_21), .I4(n1121_ch1_20_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u345 (.O6(n1124_ch1_22_p), .O5(n1125_ch1_22_m),
    .I0(a[22]), .I1(b[0]), .I2(n639_sum0_22), .I3(n786_sum0_22), .I4(n1123_ch1_21_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u346 (.O6(n1126_ch1_23_p), .O5(n1127_ch1_23_m),
    .I0(a[23]), .I1(b[0]), .I2(n641_sum0_23), .I3(n788_sum0_23), .I4(n1125_ch1_22_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u347 (.O6(n1128_ch1_24_p), .O5(n1129_ch1_24_m),
    .I0(a[23]), .I1(b[1]), .I2(n643_sum0_24), .I3(n790_sum0_24), .I4(n1127_ch1_23_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u348 (.O6(n1130_ch1_25_p), .O5(n1131_ch1_25_m),
    .I0(a[23]), .I1(b[2]), .I2(n645_sum0_25), .I3(n792_sum0_25), .I4(n1129_ch1_24_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u349 (.O6(n1132_ch1_26_p), .O5(n1133_ch1_26_m),
    .I0(a[23]), .I1(b[3]), .I2(n647_sum0_26), .I3(n794_sum0_26), .I4(n1131_ch1_25_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u350 (.O6(n1134_ch1_27_p), .O5(n1135_ch1_27_m),
    .I0(a[23]), .I1(b[4]), .I2(n649_sum0_27), .I3(n796_sum0_27), .I4(n1133_ch1_26_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u351 (.O6(n1136_ch1_28_p), .O5(n1137_ch1_28_m),
    .I0(a[23]), .I1(b[5]), .I2(n651_sum0_28), .I3(n798_sum0_28), .I4(n1135_ch1_27_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u352 (.O6(n1138_ch1_29_p), .O5(n1139_ch1_29_m),
    .I0(a[23]), .I1(b[6]), .I2(n653_sum0_29), .I3(n800_sum0_29), .I4(n1137_ch1_28_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u353 (.O6(n1140_ch1_30_p), .O5(n1141_ch1_30_m),
    .I0(a[23]), .I1(b[7]), .I2(n655_sum0_30), .I3(n802_sum0_30), .I4(n1139_ch1_29_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u354 (.O6(n1142_ch1_31_p), .O5(n1143_ch1_31_m),
    .I0(a[23]), .I1(b[8]), .I2(n657_sum0_31), .I3(n804_sum0_31), .I4(n1141_ch1_30_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u355 (.O6(n1144_ch1_32_p), .O5(n1145_ch1_32_m),
    .I0(a[23]), .I1(b[9]), .I2(n659_sum0_32), .I3(n806_sum0_32), .I4(n1143_ch1_31_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u356 (.O6(n1146_ch1_33_p), .O5(n1147_ch1_33_m),
    .I0(a[23]), .I1(b[10]), .I2(n661_sum0_33), .I3(n808_sum0_33), .I4(n1145_ch1_32_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u357 (.O6(n1148_ch1_34_p), .O5(n1149_ch1_34_m),
    .I0(a[23]), .I1(b[11]), .I2(n810_sum0_34), .I3(n834_C2o1g_0), .I4(n1147_ch1_33_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u358 (.O6(n1150_ch1_35_p), .O5(n1151_ch1_35_m),
    .I0(a[23]), .I1(b[12]), .I2(n812_sum0_35), .I3(n835_C2o1g_1), .I4(n1149_ch1_34_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u359 (.O6(n1152_ch1_36_p), .O5(n1153_ch1_36_m),
    .I0(a[23]), .I1(b[13]), .I2(n667_sum0_36), .I3(n814_sum0_36), .I4(n1151_ch1_35_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u360 (.O6(n1154_ch1_37_p), .O5(n1155_ch1_37_m),
    .I0(a[23]), .I1(b[14]), .I2(n669_sum0_37), .I3(n816_sum0_37), .I4(n1153_ch1_36_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u361 (.O6(n1156_ch1_38_p), .O5(n1157_ch1_38_m),
    .I0(a[22]), .I1(b[16]), .I2(n671_sum0_38), .I3(n818_sum0_38), .I4(n1155_ch1_37_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u362 (.O6(n1158_ch1_39_p), .O5(n1159_ch1_39_m),
    .I0(a[23]), .I1(b[16]), .I2(n673_sum0_39), .I3(n820_sum0_39), .I4(n1157_ch1_38_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u363 (.O6(n1160_ch1_40_p), .O5(n1161_ch1_40_m),
    .I0(a[22]), .I1(b[18]), .I2(n822_sum0_40), .I3(n829_C2o0g_1), .I4(n1159_ch1_39_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u364 (.O6(n1162_ch1_41_p), .O5(n1163_ch1_41_m),
    .I0(a[22]), .I1(b[19]), .I2(n677_sum0_41), .I3(n824_sum0_41), .I4(n1161_ch1_40_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u365 (.O6(n1164_ch1_42_p), .O5(n1165_ch1_42_m),
    .I0(n679_sum0_42), .I1(n826_sum0_42), .I2(n830_C2o0g_0), .I3(n1163_ch1_41_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u366 (.O6(n1166_ch1_43_p), .O5(n1167_ch1_43_m),
    .I0(a[22]), .I1(b[21]), .I2(n681_sum0_43), .I3(n827_co0_42), .I4(n1165_ch1_42_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u367 (.O(n1168_ch1_44_p),
    .I0(n1167_ch1_43_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X12Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u368 (.O6(n1249_C2o1g_0), .O5(n1250_C2o1g_1),
    .I0(a[21]), .I1(b[23]), .I2(a[22]), .I3(b[22]), .I4(n683_sum0_44), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u369 (.O6(n1251_C2o1g_0), .O5(n1252_C2o1g_1),
    .I0(a[22]), .I1(b[23]), .I2(a[23]), .I3(b[22]), .I4(n684_co0_44), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h7878787880808080)) u370 (.O6(n1253_ch2_2_p), .O5(n1254_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n26_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u371 (.O6(n1255_ch2_3_p), .O5(n1256_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n27_R2x3_3), .I3(n494_sum0_3), .I4(n1254_ch2_2_m), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u372 (.O6(n1257_ch2_4_p), .O5(n1258_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n496_sum0_4), .I3(n832_C2o1g_0), .I4(n1256_ch2_3_m), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u373 (.O6(n1259_ch2_5_p), .O5(n1260_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n899_sum1_5), .I3(n1169_sum1_5), .I4(n1258_ch2_4_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u374 (.O6(n1261_ch2_6_p), .O5(n1262_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n901_sum1_6), .I3(n1171_sum1_6), .I4(n1260_ch2_5_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u375 (.O6(n1263_ch2_7_p), .O5(n1264_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n903_sum1_7), .I3(n1173_sum1_7), .I4(n1262_ch2_6_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u376 (.O6(n1265_ch2_8_p), .O5(n1266_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n905_sum1_8), .I3(n1175_sum1_8), .I4(n1264_ch2_7_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u377 (.O6(n1267_ch2_9_p), .O5(n1268_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n907_sum1_9), .I3(n1177_sum1_9), .I4(n1266_ch2_8_m), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u378 (.O6(n1269_ch2_10_p), .O5(n1270_ch2_10_m),
    .I0(n909_sum1_10), .I1(n1026_sum1_10), .I2(n1179_sum1_10), .I3(n1268_ch2_9_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u379 (.O6(n1271_ch2_11_p), .O5(n1272_ch2_11_m),
    .I0(n911_sum1_11), .I1(n1028_sum1_11), .I2(n1181_sum1_11), .I3(n1270_ch2_10_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u380 (.O6(n1273_ch2_12_p), .O5(n1274_ch2_12_m),
    .I0(n913_sum1_12), .I1(n1030_sum1_12), .I2(n1183_sum1_12), .I3(n1272_ch2_11_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u381 (.O6(n1275_ch2_13_p), .O5(n1276_ch2_13_m),
    .I0(n915_sum1_13), .I1(n1032_sum1_13), .I2(n1185_sum1_13), .I3(n1274_ch2_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u382 (.O6(n1277_ch2_14_p), .O5(n1278_ch2_14_m),
    .I0(n917_sum1_14), .I1(n1034_sum1_14), .I2(n1187_sum1_14), .I3(n1276_ch2_13_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u383 (.O6(n1279_ch2_15_p), .O5(n1280_ch2_15_m),
    .I0(n919_sum1_15), .I1(n1036_sum1_15), .I2(n1189_sum1_15), .I3(n1278_ch2_14_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u384 (.O6(n1281_ch2_16_p), .O5(n1282_ch2_16_m),
    .I0(n921_sum1_16), .I1(n1038_sum1_16), .I2(n1191_sum1_16), .I3(n1280_ch2_15_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u385 (.O6(n1283_ch2_17_p), .O5(n1284_ch2_17_m),
    .I0(n923_sum1_17), .I1(n1040_sum1_17), .I2(n1193_sum1_17), .I3(n1282_ch2_16_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u386 (.O6(n1285_ch2_18_p), .O5(n1286_ch2_18_m),
    .I0(n925_sum1_18), .I1(n1042_sum1_18), .I2(n1195_sum1_18), .I3(n1284_ch2_17_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u387 (.O6(n1287_ch2_19_p), .O5(n1288_ch2_19_m),
    .I0(n927_sum1_19), .I1(n1044_sum1_19), .I2(n1197_sum1_19), .I3(n1286_ch2_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u388 (.O6(n1289_ch2_20_p), .O5(n1290_ch2_20_m),
    .I0(n929_sum1_20), .I1(n1046_sum1_20), .I2(n1199_sum1_20), .I3(n1288_ch2_19_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u389 (.O6(n1291_ch2_21_p), .O5(n1292_ch2_21_m),
    .I0(n931_sum1_21), .I1(n1048_sum1_21), .I2(n1201_sum1_21), .I3(n1290_ch2_20_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u390 (.O6(n1293_ch2_22_p), .O5(n1294_ch2_22_m),
    .I0(n933_sum1_22), .I1(n1050_sum1_22), .I2(n1203_sum1_22), .I3(n1292_ch2_21_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u391 (.O6(n1295_ch2_23_p), .O5(n1296_ch2_23_m),
    .I0(n935_sum1_23), .I1(n1052_sum1_23), .I2(n1205_sum1_23), .I3(n1294_ch2_22_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u392 (.O6(n1297_ch2_24_p), .O5(n1298_ch2_24_m),
    .I0(n937_sum1_24), .I1(n1054_sum1_24), .I2(n1207_sum1_24), .I3(n1296_ch2_23_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u393 (.O6(n1299_ch2_25_p), .O5(n1300_ch2_25_m),
    .I0(n939_sum1_25), .I1(n1056_sum1_25), .I2(n1209_sum1_25), .I3(n1298_ch2_24_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u394 (.O6(n1301_ch2_26_p), .O5(n1302_ch2_26_m),
    .I0(n941_sum1_26), .I1(n1058_sum1_26), .I2(n1211_sum1_26), .I3(n1300_ch2_25_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u395 (.O6(n1303_ch2_27_p), .O5(n1304_ch2_27_m),
    .I0(n943_sum1_27), .I1(n1060_sum1_27), .I2(n1213_sum1_27), .I3(n1302_ch2_26_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u396 (.O6(n1305_ch2_28_p), .O5(n1306_ch2_28_m),
    .I0(n945_sum1_28), .I1(n1062_sum1_28), .I2(n1215_sum1_28), .I3(n1304_ch2_27_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u397 (.O6(n1307_ch2_29_p), .O5(n1308_ch2_29_m),
    .I0(n947_sum1_29), .I1(n1064_sum1_29), .I2(n1217_sum1_29), .I3(n1306_ch2_28_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u398 (.O6(n1309_ch2_30_p), .O5(n1310_ch2_30_m),
    .I0(n949_sum1_30), .I1(n1066_sum1_30), .I2(n1219_sum1_30), .I3(n1308_ch2_29_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u399 (.O6(n1311_ch2_31_p), .O5(n1312_ch2_31_m),
    .I0(n951_sum1_31), .I1(n1068_sum1_31), .I2(n1221_sum1_31), .I3(n1310_ch2_30_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u400 (.O6(n1313_ch2_32_p), .O5(n1314_ch2_32_m),
    .I0(n953_sum1_32), .I1(n1070_sum1_32), .I2(n1223_sum1_32), .I3(n1312_ch2_31_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u401 (.O6(n1315_ch2_33_p), .O5(n1316_ch2_33_m),
    .I0(n955_sum1_33), .I1(n1072_sum1_33), .I2(n1225_sum1_33), .I3(n1314_ch2_32_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u402 (.O6(n1317_ch2_34_p), .O5(n1318_ch2_34_m),
    .I0(n957_sum1_34), .I1(n1074_sum1_34), .I2(n1227_sum1_34), .I3(n1316_ch2_33_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u403 (.O6(n1319_ch2_35_p), .O5(n1320_ch2_35_m),
    .I0(n959_sum1_35), .I1(n1076_sum1_35), .I2(n1229_sum1_35), .I3(n1318_ch2_34_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u404 (.O6(n1321_ch2_36_p), .O5(n1322_ch2_36_m),
    .I0(n961_sum1_36), .I1(n1078_sum1_36), .I2(n1231_sum1_36), .I3(n1320_ch2_35_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u405 (.O6(n1323_ch2_37_p), .O5(n1324_ch2_37_m),
    .I0(n962_co1_36), .I1(n1080_sum1_37), .I2(n1233_sum1_37), .I3(n1322_ch2_36_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u406 (.O6(n1325_ch2_38_p), .O5(n1326_ch2_38_m),
    .I0(a[23]), .I1(b[15]), .I2(n1082_sum1_38), .I3(n1235_sum1_38), .I4(n1324_ch2_37_m), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u407 (.O6(n1327_ch2_39_p), .O5(n1328_ch2_39_m),
    .I0(n828_C2o0g_0), .I1(n1084_sum1_39), .I2(n1237_sum1_39), .I3(n1326_ch2_38_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u408 (.O6(n1329_ch2_40_p), .O5(n1330_ch2_40_m),
    .I0(a[23]), .I1(b[17]), .I2(n1086_sum1_40), .I3(n1239_sum1_40), .I4(n1328_ch2_39_m), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u409 (.O6(n1331_ch2_41_p), .O5(n1332_ch2_41_m),
    .I0(a[23]), .I1(b[18]), .I2(n1088_sum1_41), .I3(n1241_sum1_41), .I4(n1330_ch2_40_m), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u410 (.O6(n1333_ch2_42_p), .O5(n1334_ch2_42_m),
    .I0(a[23]), .I1(b[19]), .I2(n1089_co1_41), .I3(n1243_sum1_42), .I4(n1332_ch2_41_m), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u411 (.O6(n1335_ch2_43_p), .O5(n1336_ch2_43_m),
    .I0(a[23]), .I1(b[20]), .I2(n831_C2o0g_1), .I3(n1245_sum1_43), .I4(n1334_ch2_42_m), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u412 (.O6(n1337_ch2_44_p), .O5(n1338_ch2_44_m),
    .I0(a[23]), .I1(b[21]), .I2(n1247_sum1_44), .I3(n1249_C2o1g_0), .I4(n1336_ch2_43_m), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u413 (.O6(n1339_ch2_45_p), .O5(n1340_ch2_45_m),
    .I0(n1248_co1_44), .I1(n1250_C2o1g_1), .I2(n1251_C2o1g_0), .I3(n1338_ch2_44_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfl_rpm_mult_24x24" *) LUT6_2 #(.INIT(64'h8778877880808080)) u414 (.O6(n1341_ch2_46_p), .O5(n1342_ch2_46_m),
    .I0(a[23]), .I1(b[23]), .I2(n1252_C2o1g_1), .I3(n1340_ch2_45_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfl_rpm_mult_24x24" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u415 (.O(n1343_ch2_47_p),
    .I0(n1342_ch2_46_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_0 (
    .CO({n168_co0_11,n166_co0_10,n164_co0_9,n162_co0_8}), .O({n167_sum0_11,n165_sum0_10,n163_sum0_9,n161_sum0_8}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n119_ch0_10_m,n117_ch0_9_m,n115_ch0_8_m,1'b0}), .S({n120_ch0_11_p,n118_ch0_10_p,n116_ch0_9_p,n114_ch0_8_p}));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_4 (
    .CO({n176_co0_15,n174_co0_14,n172_co0_13,n170_co0_12}), .O({n175_sum0_15,n173_sum0_14,n171_sum0_13,n169_sum0_12}),
    .CI(n168_co0_11), .CYINIT(1'b0), .DI({n127_ch0_14_m,n125_ch0_13_m,n123_ch0_12_m,n121_ch0_11_m}), .S({n128_ch0_15_p,n126_ch0_14_p,n124_ch0_13_p,n122_ch0_12_p}));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_8 (
    .CO({n184_co0_19,n182_co0_18,n180_co0_17,n178_co0_16}), .O({n183_sum0_19,n181_sum0_18,n179_sum0_17,n177_sum0_16}),
    .CI(n176_co0_15), .CYINIT(1'b0), .DI({n135_ch0_18_m,n133_ch0_17_m,n131_ch0_16_m,n129_ch0_15_m}), .S({n136_ch0_19_p,n134_ch0_18_p,n132_ch0_17_p,n130_ch0_16_p}));
  (* RLOC = "X0Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_12 (
    .CO({n192_co0_23,n190_co0_22,n188_co0_21,n186_co0_20}), .O({n191_sum0_23,n189_sum0_22,n187_sum0_21,n185_sum0_20}),
    .CI(n184_co0_19), .CYINIT(1'b0), .DI({n143_ch0_22_m,n141_ch0_21_m,n139_ch0_20_m,n137_ch0_19_m}), .S({n144_ch0_23_p,n142_ch0_22_p,n140_ch0_21_p,n138_ch0_20_p}));
  (* RLOC = "X0Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_16 (
    .CO({n200_co0_27,n198_co0_26,n196_co0_25,n194_co0_24}), .O({n199_sum0_27,n197_sum0_26,n195_sum0_25,n193_sum0_24}),
    .CI(n192_co0_23), .CYINIT(1'b0), .DI({n151_ch0_26_m,n149_ch0_25_m,n147_ch0_24_m,n145_ch0_23_m}), .S({n152_ch0_27_p,n150_ch0_26_p,n148_ch0_25_p,n146_ch0_24_p}));
  (* RLOC = "X0Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_8_23_20 (
    .CO({n208_co0_31,n206_co0_30,n204_co0_29,n202_co0_28}), .O({n207_sum0_31,n205_sum0_30,n203_sum0_29,n201_sum0_28}),
    .CI(n200_co0_27), .CYINIT(1'b0), .DI({n159_ch0_30_m,n157_ch0_29_m,n155_ch0_28_m,n153_ch0_27_m}), .S({n160_ch0_31_p,n158_ch0_30_p,n156_ch0_29_p,n154_ch0_28_p}));
  (* RLOC = "X1Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_0 (
    .CO({n271_co0_14,n269_co0_13,n267_co0_12,n265_co0_11}), .O({n270_sum0_14,n268_sum0_13,n266_sum0_12,n264_sum0_11}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n214_ch0_13_m,n212_ch0_12_m,n210_ch0_11_m,1'b0}), .S({n215_ch0_14_p,n213_ch0_13_p,n211_ch0_12_p,n209_ch0_11_p}));
  (* RLOC = "X1Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_4 (
    .CO({n279_co0_18,n277_co0_17,n275_co0_16,n273_co0_15}), .O({n278_sum0_18,n276_sum0_17,n274_sum0_16,n272_sum0_15}),
    .CI(n271_co0_14), .CYINIT(1'b0), .DI({n222_ch0_17_m,n220_ch0_16_m,n218_ch0_15_m,n216_ch0_14_m}), .S({n223_ch0_18_p,n221_ch0_17_p,n219_ch0_16_p,n217_ch0_15_p}));
  (* RLOC = "X1Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_8 (
    .CO({n287_co0_22,n285_co0_21,n283_co0_20,n281_co0_19}), .O({n286_sum0_22,n284_sum0_21,n282_sum0_20,n280_sum0_19}),
    .CI(n279_co0_18), .CYINIT(1'b0), .DI({n230_ch0_21_m,n228_ch0_20_m,n226_ch0_19_m,n224_ch0_18_m}), .S({n231_ch0_22_p,n229_ch0_21_p,n227_ch0_20_p,n225_ch0_19_p}));
  (* RLOC = "X1Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_12 (
    .CO({n295_co0_26,n293_co0_25,n291_co0_24,n289_co0_23}), .O({n294_sum0_26,n292_sum0_25,n290_sum0_24,n288_sum0_23}),
    .CI(n287_co0_22), .CYINIT(1'b0), .DI({n238_ch0_25_m,n236_ch0_24_m,n234_ch0_23_m,n232_ch0_22_m}), .S({n239_ch0_26_p,n237_ch0_25_p,n235_ch0_24_p,n233_ch0_23_p}));
  (* RLOC = "X1Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_16 (
    .CO({n303_co0_30,n301_co0_29,n299_co0_28,n297_co0_27}), .O({n302_sum0_30,n300_sum0_29,n298_sum0_28,n296_sum0_27}),
    .CI(n295_co0_26), .CYINIT(1'b0), .DI({n246_ch0_29_m,n244_ch0_28_m,n242_ch0_27_m,n240_ch0_26_m}), .S({n247_ch0_30_p,n245_ch0_29_p,n243_ch0_28_p,n241_ch0_27_p}));
  (* RLOC = "X1Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_20 (
    .CO({n311_co0_34,n309_co0_33,n307_co0_32,n305_co0_31}), .O({n310_sum0_34,n308_sum0_33,n306_sum0_32,n304_sum0_31}),
    .CI(n303_co0_30), .CYINIT(1'b0), .DI({n254_ch0_33_m,n252_ch0_32_m,n250_ch0_31_m,n248_ch0_30_m}), .S({n255_ch0_34_p,n253_ch0_33_p,n251_ch0_32_p,n249_ch0_31_p}));
  (* RLOC = "X1Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_11_27_24 (
    .CO({n319_co0_38,n317_co0_37,n315_co0_36,n313_co0_35}), .O({n318_sum0_38,n316_sum0_37,n314_sum0_36,n312_sum0_35}),
    .CI(n311_co0_34), .CYINIT(1'b0), .DI({n262_ch0_37_m,n260_ch0_36_m,n258_ch0_35_m,n256_ch0_34_m}), .S({n263_ch0_38_p,n261_ch0_37_p,n259_ch0_36_p,n257_ch0_35_p}));
  (* RLOC = "X2Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_0 (
    .CO({n382_co0_15,n380_co0_14,n378_co0_13,n376_co0_12}), .O({n381_sum0_15,n379_sum0_14,n377_sum0_13,n375_sum0_12}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n325_ch0_14_m,n323_ch0_13_m,n321_ch0_12_m,1'b0}), .S({n326_ch0_15_p,n324_ch0_14_p,n322_ch0_13_p,n320_ch0_12_p}));
  (* RLOC = "X2Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_4 (
    .CO({n390_co0_19,n388_co0_18,n386_co0_17,n384_co0_16}), .O({n389_sum0_19,n387_sum0_18,n385_sum0_17,n383_sum0_16}),
    .CI(n382_co0_15), .CYINIT(1'b0), .DI({n333_ch0_18_m,n331_ch0_17_m,n329_ch0_16_m,n327_ch0_15_m}), .S({n334_ch0_19_p,n332_ch0_18_p,n330_ch0_17_p,n328_ch0_16_p}));
  (* RLOC = "X2Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_8 (
    .CO({n398_co0_23,n396_co0_22,n394_co0_21,n392_co0_20}), .O({n397_sum0_23,n395_sum0_22,n393_sum0_21,n391_sum0_20}),
    .CI(n390_co0_19), .CYINIT(1'b0), .DI({n341_ch0_22_m,n339_ch0_21_m,n337_ch0_20_m,n335_ch0_19_m}), .S({n342_ch0_23_p,n340_ch0_22_p,n338_ch0_21_p,n336_ch0_20_p}));
  (* RLOC = "X2Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_12 (
    .CO({n406_co0_27,n404_co0_26,n402_co0_25,n400_co0_24}), .O({n405_sum0_27,n403_sum0_26,n401_sum0_25,n399_sum0_24}),
    .CI(n398_co0_23), .CYINIT(1'b0), .DI({n349_ch0_26_m,n347_ch0_25_m,n345_ch0_24_m,n343_ch0_23_m}), .S({n350_ch0_27_p,n348_ch0_26_p,n346_ch0_25_p,n344_ch0_24_p}));
  (* RLOC = "X2Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_16 (
    .CO({n414_co0_31,n412_co0_30,n410_co0_29,n408_co0_28}), .O({n413_sum0_31,n411_sum0_30,n409_sum0_29,n407_sum0_28}),
    .CI(n406_co0_27), .CYINIT(1'b0), .DI({n357_ch0_30_m,n355_ch0_29_m,n353_ch0_28_m,n351_ch0_27_m}), .S({n358_ch0_31_p,n356_ch0_30_p,n354_ch0_29_p,n352_ch0_28_p}));
  (* RLOC = "X2Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_20 (
    .CO({n422_co0_35,n420_co0_34,n418_co0_33,n416_co0_32}), .O({n421_sum0_35,n419_sum0_34,n417_sum0_33,n415_sum0_32}),
    .CI(n414_co0_31), .CYINIT(1'b0), .DI({n365_ch0_34_m,n363_ch0_33_m,n361_ch0_32_m,n359_ch0_31_m}), .S({n366_ch0_35_p,n364_ch0_34_p,n362_ch0_33_p,n360_ch0_32_p}));
  (* RLOC = "X2Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_12_27_24 (
    .CO({n430_co0_39,n428_co0_38,n426_co0_37,n424_co0_36}), .O({n429_sum0_39,n427_sum0_38,n425_sum0_37,n423_sum0_36}),
    .CI(n422_co0_35), .CYINIT(1'b0), .DI({n373_ch0_38_m,n371_ch0_37_m,n369_ch0_36_m,n367_ch0_35_m}), .S({n374_ch0_39_p,n372_ch0_38_p,n370_ch0_37_p,n368_ch0_36_p}));
  (* RLOC = "X3Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_0 (
    .CO({n501_co0_6,n499_co0_5,n497_co0_4,n495_co0_3}), .O({n500_sum0_6,n498_sum0_5,n496_sum0_4,n494_sum0_3}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n436_ch0_5_m,n434_ch0_4_m,n432_ch0_3_m,1'b0}), .S({n437_ch0_6_p,n435_ch0_5_p,n433_ch0_4_p,n431_ch0_3_p}));
  (* RLOC = "X3Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_4 (
    .CO({n509_co0_10,n507_co0_9,n505_co0_8,n503_co0_7}), .O({n508_sum0_10,n506_sum0_9,n504_sum0_8,n502_sum0_7}),
    .CI(n501_co0_6), .CYINIT(1'b0), .DI({n444_ch0_9_m,n442_ch0_8_m,n440_ch0_7_m,n438_ch0_6_m}), .S({n445_ch0_10_p,n443_ch0_9_p,n441_ch0_8_p,n439_ch0_7_p}));
  (* RLOC = "X3Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_8 (
    .CO({n517_co0_14,n515_co0_13,n513_co0_12,n511_co0_11}), .O({n516_sum0_14,n514_sum0_13,n512_sum0_12,n510_sum0_11}),
    .CI(n509_co0_10), .CYINIT(1'b0), .DI({n452_ch0_13_m,n450_ch0_12_m,n448_ch0_11_m,n446_ch0_10_m}), .S({n453_ch0_14_p,n451_ch0_13_p,n449_ch0_12_p,n447_ch0_11_p}));
  (* RLOC = "X3Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_12 (
    .CO({n525_co0_18,n523_co0_17,n521_co0_16,n519_co0_15}), .O({n524_sum0_18,n522_sum0_17,n520_sum0_16,n518_sum0_15}),
    .CI(n517_co0_14), .CYINIT(1'b0), .DI({n460_ch0_17_m,n458_ch0_16_m,n456_ch0_15_m,n454_ch0_14_m}), .S({n461_ch0_18_p,n459_ch0_17_p,n457_ch0_16_p,n455_ch0_15_p}));
  (* RLOC = "X3Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_16 (
    .CO({n533_co0_22,n531_co0_21,n529_co0_20,n527_co0_19}), .O({n532_sum0_22,n530_sum0_21,n528_sum0_20,n526_sum0_19}),
    .CI(n525_co0_18), .CYINIT(1'b0), .DI({n468_ch0_21_m,n466_ch0_20_m,n464_ch0_19_m,n462_ch0_18_m}), .S({n469_ch0_22_p,n467_ch0_21_p,n465_ch0_20_p,n463_ch0_19_p}));
  (* RLOC = "X3Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_20 (
    .CO({n541_co0_26,n539_co0_25,n537_co0_24,n535_co0_23}), .O({n540_sum0_26,n538_sum0_25,n536_sum0_24,n534_sum0_23}),
    .CI(n533_co0_22), .CYINIT(1'b0), .DI({n476_ch0_25_m,n474_ch0_24_m,n472_ch0_23_m,n470_ch0_22_m}), .S({n477_ch0_26_p,n475_ch0_25_p,n473_ch0_24_p,n471_ch0_23_p}));
  (* RLOC = "X3Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_24 (
    .CO({n549_co0_30,n547_co0_29,n545_co0_28,n543_co0_27}), .O({n548_sum0_30,n546_sum0_29,n544_sum0_28,n542_sum0_27}),
    .CI(n541_co0_26), .CYINIT(1'b0), .DI({n484_ch0_29_m,n482_ch0_28_m,n480_ch0_27_m,n478_ch0_26_m}), .S({n485_ch0_30_p,n483_ch0_29_p,n481_ch0_28_p,n479_ch0_27_p}));
  (* RLOC = "X3Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_3_31_28 (
    .CO({n557_co0_34,n555_co0_33,n553_co0_32,n551_co0_31}), .O({n556_sum0_34,n554_sum0_33,n552_sum0_32,n550_sum0_31}),
    .CI(n549_co0_30), .CYINIT(1'b0), .DI({n492_ch0_33_m,n490_ch0_32_m,n488_ch0_31_m,n486_ch0_30_m}), .S({n493_ch0_34_p,n491_ch0_33_p,n489_ch0_32_p,n487_ch0_31_p}));
  (* RLOC = "X4Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_0 (
    .CO({n628_co0_16,n626_co0_15,n624_co0_14,n622_co0_13}), .O({n627_sum0_16,n625_sum0_15,n623_sum0_14,n621_sum0_13}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n563_ch0_15_m,n561_ch0_14_m,n559_ch0_13_m,1'b0}), .S({n564_ch0_16_p,n562_ch0_15_p,n560_ch0_14_p,n558_ch0_13_p}));
  (* RLOC = "X4Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_4 (
    .CO({n636_co0_20,n634_co0_19,n632_co0_18,n630_co0_17}), .O({n635_sum0_20,n633_sum0_19,n631_sum0_18,n629_sum0_17}),
    .CI(n628_co0_16), .CYINIT(1'b0), .DI({n571_ch0_19_m,n569_ch0_18_m,n567_ch0_17_m,n565_ch0_16_m}), .S({n572_ch0_20_p,n570_ch0_19_p,n568_ch0_18_p,n566_ch0_17_p}));
  (* RLOC = "X4Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_8 (
    .CO({n644_co0_24,n642_co0_23,n640_co0_22,n638_co0_21}), .O({n643_sum0_24,n641_sum0_23,n639_sum0_22,n637_sum0_21}),
    .CI(n636_co0_20), .CYINIT(1'b0), .DI({n579_ch0_23_m,n577_ch0_22_m,n575_ch0_21_m,n573_ch0_20_m}), .S({n580_ch0_24_p,n578_ch0_23_p,n576_ch0_22_p,n574_ch0_21_p}));
  (* RLOC = "X4Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_12 (
    .CO({n652_co0_28,n650_co0_27,n648_co0_26,n646_co0_25}), .O({n651_sum0_28,n649_sum0_27,n647_sum0_26,n645_sum0_25}),
    .CI(n644_co0_24), .CYINIT(1'b0), .DI({n587_ch0_27_m,n585_ch0_26_m,n583_ch0_25_m,n581_ch0_24_m}), .S({n588_ch0_28_p,n586_ch0_27_p,n584_ch0_26_p,n582_ch0_25_p}));
  (* RLOC = "X4Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_16 (
    .CO({n660_co0_32,n658_co0_31,n656_co0_30,n654_co0_29}), .O({n659_sum0_32,n657_sum0_31,n655_sum0_30,n653_sum0_29}),
    .CI(n652_co0_28), .CYINIT(1'b0), .DI({n595_ch0_31_m,n593_ch0_30_m,n591_ch0_29_m,n589_ch0_28_m}), .S({n596_ch0_32_p,n594_ch0_31_p,n592_ch0_30_p,n590_ch0_29_p}));
  (* RLOC = "X4Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_20 (
    .CO({n668_co0_36,n666_co0_35,n664_co0_34,n662_co0_33}), .O({n667_sum0_36,n665_sum0_35,n663_sum0_34,n661_sum0_33}),
    .CI(n660_co0_32), .CYINIT(1'b0), .DI({n603_ch0_35_m,n601_ch0_34_m,n599_ch0_33_m,n597_ch0_32_m}), .S({n604_ch0_36_p,n602_ch0_35_p,n600_ch0_34_p,n598_ch0_33_p}));
  (* RLOC = "X4Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_24 (
    .CO({n676_co0_40,n674_co0_39,n672_co0_38,n670_co0_37}), .O({n675_sum0_40,n673_sum0_39,n671_sum0_38,n669_sum0_37}),
    .CI(n668_co0_36), .CYINIT(1'b0), .DI({n611_ch0_39_m,n609_ch0_38_m,n607_ch0_37_m,n605_ch0_36_m}), .S({n612_ch0_40_p,n610_ch0_39_p,n608_ch0_38_p,n606_ch0_37_p}));
  (* RLOC = "X4Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_13_31_28 (
    .CO({n684_co0_44,n682_co0_43,n680_co0_42,n678_co0_41}), .O({n683_sum0_44,n681_sum0_43,n679_sum0_42,n677_sum0_41}),
    .CI(n676_co0_40), .CYINIT(1'b0), .DI({n619_ch0_43_m,n617_ch0_42_m,n615_ch0_41_m,n613_ch0_40_m}), .S({n620_ch0_44_p,n618_ch0_43_p,n616_ch0_42_p,n614_ch0_41_p}));
  (* RLOC = "X5Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_0 (
    .CO({n763_co0_10,n761_co0_9,n759_co0_8,n757_co0_7}), .O({n762_sum0_10,n760_sum0_9,n758_sum0_8,n756_sum0_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n690_ch0_9_m,n688_ch0_8_m,n686_ch0_7_m,1'b0}), .S({n691_ch0_10_p,n689_ch0_9_p,n687_ch0_8_p,n685_ch0_7_p}));
  (* RLOC = "X5Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_4 (
    .CO({n771_co0_14,n769_co0_13,n767_co0_12,n765_co0_11}), .O({n770_sum0_14,n768_sum0_13,n766_sum0_12,n764_sum0_11}),
    .CI(n763_co0_10), .CYINIT(1'b0), .DI({n698_ch0_13_m,n696_ch0_12_m,n694_ch0_11_m,n692_ch0_10_m}), .S({n699_ch0_14_p,n697_ch0_13_p,n695_ch0_12_p,n693_ch0_11_p}));
  (* RLOC = "X5Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_8 (
    .CO({n779_co0_18,n777_co0_17,n775_co0_16,n773_co0_15}), .O({n778_sum0_18,n776_sum0_17,n774_sum0_16,n772_sum0_15}),
    .CI(n771_co0_14), .CYINIT(1'b0), .DI({n706_ch0_17_m,n704_ch0_16_m,n702_ch0_15_m,n700_ch0_14_m}), .S({n707_ch0_18_p,n705_ch0_17_p,n703_ch0_16_p,n701_ch0_15_p}));
  (* RLOC = "X5Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_12 (
    .CO({n787_co0_22,n785_co0_21,n783_co0_20,n781_co0_19}), .O({n786_sum0_22,n784_sum0_21,n782_sum0_20,n780_sum0_19}),
    .CI(n779_co0_18), .CYINIT(1'b0), .DI({n714_ch0_21_m,n712_ch0_20_m,n710_ch0_19_m,n708_ch0_18_m}), .S({n715_ch0_22_p,n713_ch0_21_p,n711_ch0_20_p,n709_ch0_19_p}));
  (* RLOC = "X5Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_16 (
    .CO({n795_co0_26,n793_co0_25,n791_co0_24,n789_co0_23}), .O({n794_sum0_26,n792_sum0_25,n790_sum0_24,n788_sum0_23}),
    .CI(n787_co0_22), .CYINIT(1'b0), .DI({n722_ch0_25_m,n720_ch0_24_m,n718_ch0_23_m,n716_ch0_22_m}), .S({n723_ch0_26_p,n721_ch0_25_p,n719_ch0_24_p,n717_ch0_23_p}));
  (* RLOC = "X5Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_20 (
    .CO({n803_co0_30,n801_co0_29,n799_co0_28,n797_co0_27}), .O({n802_sum0_30,n800_sum0_29,n798_sum0_28,n796_sum0_27}),
    .CI(n795_co0_26), .CYINIT(1'b0), .DI({n730_ch0_29_m,n728_ch0_28_m,n726_ch0_27_m,n724_ch0_26_m}), .S({n731_ch0_30_p,n729_ch0_29_p,n727_ch0_28_p,n725_ch0_27_p}));
  (* RLOC = "X5Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_24 (
    .CO({n811_co0_34,n809_co0_33,n807_co0_32,n805_co0_31}), .O({n810_sum0_34,n808_sum0_33,n806_sum0_32,n804_sum0_31}),
    .CI(n803_co0_30), .CYINIT(1'b0), .DI({n738_ch0_33_m,n736_ch0_32_m,n734_ch0_31_m,n732_ch0_30_m}), .S({n739_ch0_34_p,n737_ch0_33_p,n735_ch0_32_p,n733_ch0_31_p}));
  (* RLOC = "X5Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_28 (
    .CO({n819_co0_38,n817_co0_37,n815_co0_36,n813_co0_35}), .O({n818_sum0_38,n816_sum0_37,n814_sum0_36,n812_sum0_35}),
    .CI(n811_co0_34), .CYINIT(1'b0), .DI({n746_ch0_37_m,n744_ch0_36_m,n742_ch0_35_m,n740_ch0_34_m}), .S({n747_ch0_38_p,n745_ch0_37_p,n743_ch0_36_p,n741_ch0_35_p}));
  (* RLOC = "X5Y8", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_0_7_35_32 (
    .CO({n827_co0_42,n825_co0_41,n823_co0_40,n821_co0_39}), .O({n826_sum0_42,n824_sum0_41,n822_sum0_40,n820_sum0_39}),
    .CI(n819_co0_38), .CYINIT(1'b0), .DI({n754_ch0_41_m,n752_ch0_40_m,n750_ch0_39_m,n748_ch0_38_m}), .S({n755_ch0_42_p,n753_ch0_41_p,n751_ch0_40_p,n749_ch0_39_p}));
  (* RLOC = "X6Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_0 (
    .CO({n906_co1_8,n904_co1_7,n902_co1_6,n900_co1_5}), .O({n905_sum1_8,n903_sum1_7,n901_sum1_6,n899_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n841_ch1_7_m,n839_ch1_6_m,n837_ch1_5_m,1'b0}), .S({n842_ch1_8_p,n840_ch1_7_p,n838_ch1_6_p,n836_ch1_5_p}));
  (* RLOC = "X6Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_4 (
    .CO({n914_co1_12,n912_co1_11,n910_co1_10,n908_co1_9}), .O({n913_sum1_12,n911_sum1_11,n909_sum1_10,n907_sum1_9}),
    .CI(n906_co1_8), .CYINIT(1'b0), .DI({n849_ch1_11_m,n847_ch1_10_m,n845_ch1_9_m,n843_ch1_8_m}), .S({n850_ch1_12_p,n848_ch1_11_p,n846_ch1_10_p,n844_ch1_9_p}));
  (* RLOC = "X6Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_8 (
    .CO({n922_co1_16,n920_co1_15,n918_co1_14,n916_co1_13}), .O({n921_sum1_16,n919_sum1_15,n917_sum1_14,n915_sum1_13}),
    .CI(n914_co1_12), .CYINIT(1'b0), .DI({n857_ch1_15_m,n855_ch1_14_m,n853_ch1_13_m,n851_ch1_12_m}), .S({n858_ch1_16_p,n856_ch1_15_p,n854_ch1_14_p,n852_ch1_13_p}));
  (* RLOC = "X6Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_12 (
    .CO({n930_co1_20,n928_co1_19,n926_co1_18,n924_co1_17}), .O({n929_sum1_20,n927_sum1_19,n925_sum1_18,n923_sum1_17}),
    .CI(n922_co1_16), .CYINIT(1'b0), .DI({n865_ch1_19_m,n863_ch1_18_m,n861_ch1_17_m,n859_ch1_16_m}), .S({n866_ch1_20_p,n864_ch1_19_p,n862_ch1_18_p,n860_ch1_17_p}));
  (* RLOC = "X6Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_16 (
    .CO({n938_co1_24,n936_co1_23,n934_co1_22,n932_co1_21}), .O({n937_sum1_24,n935_sum1_23,n933_sum1_22,n931_sum1_21}),
    .CI(n930_co1_20), .CYINIT(1'b0), .DI({n873_ch1_23_m,n871_ch1_22_m,n869_ch1_21_m,n867_ch1_20_m}), .S({n874_ch1_24_p,n872_ch1_23_p,n870_ch1_22_p,n868_ch1_21_p}));
  (* RLOC = "X6Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_20 (
    .CO({n946_co1_28,n944_co1_27,n942_co1_26,n940_co1_25}), .O({n945_sum1_28,n943_sum1_27,n941_sum1_26,n939_sum1_25}),
    .CI(n938_co1_24), .CYINIT(1'b0), .DI({n881_ch1_27_m,n879_ch1_26_m,n877_ch1_25_m,n875_ch1_24_m}), .S({n882_ch1_28_p,n880_ch1_27_p,n878_ch1_26_p,n876_ch1_25_p}));
  (* RLOC = "X6Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_24 (
    .CO({n954_co1_32,n952_co1_31,n950_co1_30,n948_co1_29}), .O({n953_sum1_32,n951_sum1_31,n949_sum1_30,n947_sum1_29}),
    .CI(n946_co1_28), .CYINIT(1'b0), .DI({n889_ch1_31_m,n887_ch1_30_m,n885_ch1_29_m,n883_ch1_28_m}), .S({n890_ch1_32_p,n888_ch1_31_p,n886_ch1_30_p,n884_ch1_29_p}));
  (* RLOC = "X6Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_31_28 (
    .CO({n962_co1_36,n960_co1_35,n958_co1_34,n956_co1_33}), .O({n961_sum1_36,n959_sum1_35,n957_sum1_34,n955_sum1_33}),
    .CI(n954_co1_32), .CYINIT(1'b0), .DI({n897_ch1_35_m,n895_ch1_34_m,n893_ch1_33_m,n891_ch1_32_m}), .S({n898_ch1_36_p,n896_ch1_35_p,n894_ch1_34_p,n892_ch1_33_p}));
  (* RLOC = "X7Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_0 (
    .CO({n1033_co1_13,n1031_co1_12,n1029_co1_11,n1027_co1_10}), .O({n1032_sum1_13,n1030_sum1_12,n1028_sum1_11,n1026_sum1_10}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n968_ch1_12_m,n966_ch1_11_m,n964_ch1_10_m,1'b0}), .S({n969_ch1_13_p,n967_ch1_12_p,n965_ch1_11_p,n963_ch1_10_p}));
  (* RLOC = "X7Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_4 (
    .CO({n1041_co1_17,n1039_co1_16,n1037_co1_15,n1035_co1_14}), .O({n1040_sum1_17,n1038_sum1_16,n1036_sum1_15,n1034_sum1_14}),
    .CI(n1033_co1_13), .CYINIT(1'b0), .DI({n976_ch1_16_m,n974_ch1_15_m,n972_ch1_14_m,n970_ch1_13_m}), .S({n977_ch1_17_p,n975_ch1_16_p,n973_ch1_15_p,n971_ch1_14_p}));
  (* RLOC = "X7Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_8 (
    .CO({n1049_co1_21,n1047_co1_20,n1045_co1_19,n1043_co1_18}), .O({n1048_sum1_21,n1046_sum1_20,n1044_sum1_19,n1042_sum1_18}),
    .CI(n1041_co1_17), .CYINIT(1'b0), .DI({n984_ch1_20_m,n982_ch1_19_m,n980_ch1_18_m,n978_ch1_17_m}), .S({n985_ch1_21_p,n983_ch1_20_p,n981_ch1_19_p,n979_ch1_18_p}));
  (* RLOC = "X7Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_12 (
    .CO({n1057_co1_25,n1055_co1_24,n1053_co1_23,n1051_co1_22}), .O({n1056_sum1_25,n1054_sum1_24,n1052_sum1_23,n1050_sum1_22}),
    .CI(n1049_co1_21), .CYINIT(1'b0), .DI({n992_ch1_24_m,n990_ch1_23_m,n988_ch1_22_m,n986_ch1_21_m}), .S({n993_ch1_25_p,n991_ch1_24_p,n989_ch1_23_p,n987_ch1_22_p}));
  (* RLOC = "X7Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_16 (
    .CO({n1065_co1_29,n1063_co1_28,n1061_co1_27,n1059_co1_26}), .O({n1064_sum1_29,n1062_sum1_28,n1060_sum1_27,n1058_sum1_26}),
    .CI(n1057_co1_25), .CYINIT(1'b0), .DI({n1000_ch1_28_m,n998_ch1_27_m,n996_ch1_26_m,n994_ch1_25_m}), .S({n1001_ch1_29_p,n999_ch1_28_p,n997_ch1_27_p,n995_ch1_26_p}));
  (* RLOC = "X7Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_20 (
    .CO({n1073_co1_33,n1071_co1_32,n1069_co1_31,n1067_co1_30}), .O({n1072_sum1_33,n1070_sum1_32,n1068_sum1_31,n1066_sum1_30}),
    .CI(n1065_co1_29), .CYINIT(1'b0), .DI({n1008_ch1_32_m,n1006_ch1_31_m,n1004_ch1_30_m,n1002_ch1_29_m}), .S({n1009_ch1_33_p,n1007_ch1_32_p,n1005_ch1_31_p,n1003_ch1_30_p}));
  (* RLOC = "X7Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_24 (
    .CO({n1081_co1_37,n1079_co1_36,n1077_co1_35,n1075_co1_34}), .O({n1080_sum1_37,n1078_sum1_36,n1076_sum1_35,n1074_sum1_34}),
    .CI(n1073_co1_33), .CYINIT(1'b0), .DI({n1016_ch1_36_m,n1014_ch1_35_m,n1012_ch1_34_m,n1010_ch1_33_m}), .S({n1017_ch1_37_p,n1015_ch1_36_p,n1013_ch1_35_p,n1011_ch1_34_p}));
  (* RLOC = "X7Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_10_31_28 (
    .CO({n1089_co1_41,n1087_co1_40,n1085_co1_39,n1083_co1_38}), .O({n1088_sum1_41,n1086_sum1_40,n1084_sum1_39,n1082_sum1_38}),
    .CI(n1081_co1_37), .CYINIT(1'b0), .DI({n1024_ch1_40_m,n1022_ch1_39_m,n1020_ch1_38_m,n1018_ch1_37_m}), .S({n1025_ch1_41_p,n1023_ch1_40_p,n1021_ch1_39_p,n1019_ch1_38_p}));
  (* RLOC = "X8Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_0 (
    .CO({n1176_co1_8,n1174_co1_7,n1172_co1_6,n1170_co1_5}), .O({n1175_sum1_8,n1173_sum1_7,n1171_sum1_6,n1169_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1095_ch1_7_m,n1093_ch1_6_m,n1091_ch1_5_m,1'b0}), .S({n1096_ch1_8_p,n1094_ch1_7_p,n1092_ch1_6_p,n1090_ch1_5_p}));
  (* RLOC = "X8Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_4 (
    .CO({n1184_co1_12,n1182_co1_11,n1180_co1_10,n1178_co1_9}), .O({n1183_sum1_12,n1181_sum1_11,n1179_sum1_10,n1177_sum1_9}),
    .CI(n1176_co1_8), .CYINIT(1'b0), .DI({n1103_ch1_11_m,n1101_ch1_10_m,n1099_ch1_9_m,n1097_ch1_8_m}), .S({n1104_ch1_12_p,n1102_ch1_11_p,n1100_ch1_10_p,n1098_ch1_9_p}));
  (* RLOC = "X8Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_8 (
    .CO({n1192_co1_16,n1190_co1_15,n1188_co1_14,n1186_co1_13}), .O({n1191_sum1_16,n1189_sum1_15,n1187_sum1_14,n1185_sum1_13}),
    .CI(n1184_co1_12), .CYINIT(1'b0), .DI({n1111_ch1_15_m,n1109_ch1_14_m,n1107_ch1_13_m,n1105_ch1_12_m}), .S({n1112_ch1_16_p,n1110_ch1_15_p,n1108_ch1_14_p,n1106_ch1_13_p}));
  (* RLOC = "X8Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_12 (
    .CO({n1200_co1_20,n1198_co1_19,n1196_co1_18,n1194_co1_17}), .O({n1199_sum1_20,n1197_sum1_19,n1195_sum1_18,n1193_sum1_17}),
    .CI(n1192_co1_16), .CYINIT(1'b0), .DI({n1119_ch1_19_m,n1117_ch1_18_m,n1115_ch1_17_m,n1113_ch1_16_m}), .S({n1120_ch1_20_p,n1118_ch1_19_p,n1116_ch1_18_p,n1114_ch1_17_p}));
  (* RLOC = "X8Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_16 (
    .CO({n1208_co1_24,n1206_co1_23,n1204_co1_22,n1202_co1_21}), .O({n1207_sum1_24,n1205_sum1_23,n1203_sum1_22,n1201_sum1_21}),
    .CI(n1200_co1_20), .CYINIT(1'b0), .DI({n1127_ch1_23_m,n1125_ch1_22_m,n1123_ch1_21_m,n1121_ch1_20_m}), .S({n1128_ch1_24_p,n1126_ch1_23_p,n1124_ch1_22_p,n1122_ch1_21_p}));
  (* RLOC = "X8Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_20 (
    .CO({n1216_co1_28,n1214_co1_27,n1212_co1_26,n1210_co1_25}), .O({n1215_sum1_28,n1213_sum1_27,n1211_sum1_26,n1209_sum1_25}),
    .CI(n1208_co1_24), .CYINIT(1'b0), .DI({n1135_ch1_27_m,n1133_ch1_26_m,n1131_ch1_25_m,n1129_ch1_24_m}), .S({n1136_ch1_28_p,n1134_ch1_27_p,n1132_ch1_26_p,n1130_ch1_25_p}));
  (* RLOC = "X8Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_24 (
    .CO({n1224_co1_32,n1222_co1_31,n1220_co1_30,n1218_co1_29}), .O({n1223_sum1_32,n1221_sum1_31,n1219_sum1_30,n1217_sum1_29}),
    .CI(n1216_co1_28), .CYINIT(1'b0), .DI({n1143_ch1_31_m,n1141_ch1_30_m,n1139_ch1_29_m,n1137_ch1_28_m}), .S({n1144_ch1_32_p,n1142_ch1_31_p,n1140_ch1_30_p,n1138_ch1_29_p}));
  (* RLOC = "X8Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_28 (
    .CO({n1232_co1_36,n1230_co1_35,n1228_co1_34,n1226_co1_33}), .O({n1231_sum1_36,n1229_sum1_35,n1227_sum1_34,n1225_sum1_33}),
    .CI(n1224_co1_32), .CYINIT(1'b0), .DI({n1151_ch1_35_m,n1149_ch1_34_m,n1147_ch1_33_m,n1145_ch1_32_m}), .S({n1152_ch1_36_p,n1150_ch1_35_p,n1148_ch1_34_p,n1146_ch1_33_p}));
  (* RLOC = "X8Y8", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_32 (
    .CO({n1240_co1_40,n1238_co1_39,n1236_co1_38,n1234_co1_37}), .O({n1239_sum1_40,n1237_sum1_39,n1235_sum1_38,n1233_sum1_37}),
    .CI(n1232_co1_36), .CYINIT(1'b0), .DI({n1159_ch1_39_m,n1157_ch1_38_m,n1155_ch1_37_m,n1153_ch1_36_m}), .S({n1160_ch1_40_p,n1158_ch1_39_p,n1156_ch1_38_p,n1154_ch1_37_p}));
  (* RLOC = "X8Y9", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_1_5_39_36 (
    .CO({n1248_co1_44,n1246_co1_43,n1244_co1_42,n1242_co1_41}), .O({n1247_sum1_44,n1245_sum1_43,n1243_sum1_42,n1241_sum1_41}),
    .CI(n1240_co1_40), .CYINIT(1'b0), .DI({n1167_ch1_43_m,n1165_ch1_42_m,n1163_ch1_41_m,n1161_ch1_40_m}), .S({n1168_ch1_44_p,n1166_ch1_43_p,n1164_ch1_42_p,n1162_ch1_41_p}));
  (* RLOC = "X9Y0", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_0 (
    .CO({n1351_co2_5,n1349_co2_4,n1347_co2_3,n1345_co2_2}), .O({n1350_sum2_5,n1348_sum2_4,n1346_sum2_3,n1344_sum2_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1258_ch2_4_m,n1256_ch2_3_m,n1254_ch2_2_m,1'b0}), .S({n1259_ch2_5_p,n1257_ch2_4_p,n1255_ch2_3_p,n1253_ch2_2_p}));
  (* RLOC = "X9Y1", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_4 (
    .CO({n1359_co2_9,n1357_co2_8,n1355_co2_7,n1353_co2_6}), .O({n1358_sum2_9,n1356_sum2_8,n1354_sum2_7,n1352_sum2_6}),
    .CI(n1351_co2_5), .CYINIT(1'b0), .DI({n1266_ch2_8_m,n1264_ch2_7_m,n1262_ch2_6_m,n1260_ch2_5_m}), .S({n1267_ch2_9_p,n1265_ch2_8_p,n1263_ch2_7_p,n1261_ch2_6_p}));
  (* RLOC = "X9Y2", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_8 (
    .CO({n1367_co2_13,n1365_co2_12,n1363_co2_11,n1361_co2_10}), .O({n1366_sum2_13,n1364_sum2_12,n1362_sum2_11,n1360_sum2_10}),
    .CI(n1359_co2_9), .CYINIT(1'b0), .DI({n1274_ch2_12_m,n1272_ch2_11_m,n1270_ch2_10_m,n1268_ch2_9_m}), .S({n1275_ch2_13_p,n1273_ch2_12_p,n1271_ch2_11_p,n1269_ch2_10_p}));
  (* RLOC = "X9Y3", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_12 (
    .CO({n1375_co2_17,n1373_co2_16,n1371_co2_15,n1369_co2_14}), .O({n1374_sum2_17,n1372_sum2_16,n1370_sum2_15,n1368_sum2_14}),
    .CI(n1367_co2_13), .CYINIT(1'b0), .DI({n1282_ch2_16_m,n1280_ch2_15_m,n1278_ch2_14_m,n1276_ch2_13_m}), .S({n1283_ch2_17_p,n1281_ch2_16_p,n1279_ch2_15_p,n1277_ch2_14_p}));
  (* RLOC = "X9Y4", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_16 (
    .CO({n1383_co2_21,n1381_co2_20,n1379_co2_19,n1377_co2_18}), .O({n1382_sum2_21,n1380_sum2_20,n1378_sum2_19,n1376_sum2_18}),
    .CI(n1375_co2_17), .CYINIT(1'b0), .DI({n1290_ch2_20_m,n1288_ch2_19_m,n1286_ch2_18_m,n1284_ch2_17_m}), .S({n1291_ch2_21_p,n1289_ch2_20_p,n1287_ch2_19_p,n1285_ch2_18_p}));
  (* RLOC = "X9Y5", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_20 (
    .CO({n1391_co2_25,n1389_co2_24,n1387_co2_23,n1385_co2_22}), .O({n1390_sum2_25,n1388_sum2_24,n1386_sum2_23,n1384_sum2_22}),
    .CI(n1383_co2_21), .CYINIT(1'b0), .DI({n1298_ch2_24_m,n1296_ch2_23_m,n1294_ch2_22_m,n1292_ch2_21_m}), .S({n1299_ch2_25_p,n1297_ch2_24_p,n1295_ch2_23_p,n1293_ch2_22_p}));
  (* RLOC = "X9Y6", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_24 (
    .CO({n1399_co2_29,n1397_co2_28,n1395_co2_27,n1393_co2_26}), .O({n1398_sum2_29,n1396_sum2_28,n1394_sum2_27,n1392_sum2_26}),
    .CI(n1391_co2_25), .CYINIT(1'b0), .DI({n1306_ch2_28_m,n1304_ch2_27_m,n1302_ch2_26_m,n1300_ch2_25_m}), .S({n1307_ch2_29_p,n1305_ch2_28_p,n1303_ch2_27_p,n1301_ch2_26_p}));
  (* RLOC = "X9Y7", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_28 (
    .CO({n1407_co2_33,n1405_co2_32,n1403_co2_31,n1401_co2_30}), .O({n1406_sum2_33,n1404_sum2_32,n1402_sum2_31,n1400_sum2_30}),
    .CI(n1399_co2_29), .CYINIT(1'b0), .DI({n1314_ch2_32_m,n1312_ch2_31_m,n1310_ch2_30_m,n1308_ch2_29_m}), .S({n1315_ch2_33_p,n1313_ch2_32_p,n1311_ch2_31_p,n1309_ch2_30_p}));
  (* RLOC = "X9Y8", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_32 (
    .CO({n1415_co2_37,n1413_co2_36,n1411_co2_35,n1409_co2_34}), .O({n1414_sum2_37,n1412_sum2_36,n1410_sum2_35,n1408_sum2_34}),
    .CI(n1407_co2_33), .CYINIT(1'b0), .DI({n1322_ch2_36_m,n1320_ch2_35_m,n1318_ch2_34_m,n1316_ch2_33_m}), .S({n1323_ch2_37_p,n1321_ch2_36_p,n1319_ch2_35_p,n1317_ch2_34_p}));
  (* RLOC = "X9Y9", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_36 (
    .CO({n1423_co2_41,n1421_co2_40,n1419_co2_39,n1417_co2_38}), .O({n1422_sum2_41,n1420_sum2_40,n1418_sum2_39,n1416_sum2_38}),
    .CI(n1415_co2_37), .CYINIT(1'b0), .DI({n1330_ch2_40_m,n1328_ch2_39_m,n1326_ch2_38_m,n1324_ch2_37_m}), .S({n1331_ch2_41_p,n1329_ch2_40_p,n1327_ch2_39_p,n1325_ch2_38_p}));
  (* RLOC = "X9Y10", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_40 (
    .CO({n1431_co2_45,n1429_co2_44,n1427_co2_43,n1425_co2_42}), .O({n1430_sum2_45,n1428_sum2_44,n1426_sum2_43,n1424_sum2_42}),
    .CI(n1423_co2_41), .CYINIT(1'b0), .DI({n1338_ch2_44_m,n1336_ch2_43_m,n1334_ch2_42_m,n1332_ch2_41_m}), .S({n1339_ch2_45_p,n1337_ch2_44_p,n1335_ch2_43_p,n1333_ch2_42_p}));
  wire cy_2_2_45_44_pad_o2, cy_2_2_45_44_pad_c2;
  wire cy_2_2_45_44_pad_o3, cy_2_2_45_44_pad_c3;
  (* RLOC = "X9Y11", U_SET = "sfl_rpm_mult_24x24" *) CARRY4 cy_2_2_45_44 (
    .CO({cy_2_2_45_44_pad_c3,cy_2_2_45_44_pad_c2,n1435_co2_47,n1433_co2_46}), .O({cy_2_2_45_44_pad_o3,cy_2_2_45_44_pad_o2,n1434_sum2_47,n1432_sum2_46}),
    .CI(n1431_co2_45), .CYINIT(1'b0), .DI({1'b0,1'b0,n1342_ch2_46_m,n1340_ch2_45_m}), .S({n2_R1x2_0,n1_R1x1_0,n1343_ch2_47_p,n1341_ch2_46_p}));
  assign r[0] = n24_R2x3_0;
  assign r[1] = n25_R2x3_1;
  assign r[2] = n1344_sum2_2;
  assign r[3] = n1346_sum2_3;
  assign r[4] = n1348_sum2_4;
  assign r[5] = n1350_sum2_5;
  assign r[6] = n1352_sum2_6;
  assign r[7] = n1354_sum2_7;
  assign r[8] = n1356_sum2_8;
  assign r[9] = n1358_sum2_9;
  assign r[10] = n1360_sum2_10;
  assign r[11] = n1362_sum2_11;
  assign r[12] = n1364_sum2_12;
  assign r[13] = n1366_sum2_13;
  assign r[14] = n1368_sum2_14;
  assign r[15] = n1370_sum2_15;
  assign r[16] = n1372_sum2_16;
  assign r[17] = n1374_sum2_17;
  assign r[18] = n1376_sum2_18;
  assign r[19] = n1378_sum2_19;
  assign r[20] = n1380_sum2_20;
  assign r[21] = n1382_sum2_21;
  assign r[22] = n1384_sum2_22;
  assign r[23] = n1386_sum2_23;
  assign r[24] = n1388_sum2_24;
  assign r[25] = n1390_sum2_25;
  assign r[26] = n1392_sum2_26;
  assign r[27] = n1394_sum2_27;
  assign r[28] = n1396_sum2_28;
  assign r[29] = n1398_sum2_29;
  assign r[30] = n1400_sum2_30;
  assign r[31] = n1402_sum2_31;
  assign r[32] = n1404_sum2_32;
  assign r[33] = n1406_sum2_33;
  assign r[34] = n1408_sum2_34;
  assign r[35] = n1410_sum2_35;
  assign r[36] = n1412_sum2_36;
  assign r[37] = n1414_sum2_37;
  assign r[38] = n1416_sum2_38;
  assign r[39] = n1418_sum2_39;
  assign r[40] = n1420_sum2_40;
  assign r[41] = n1422_sum2_41;
  assign r[42] = n1424_sum2_42;
  assign r[43] = n1426_sum2_43;
  assign r[44] = n1428_sum2_44;
  assign r[45] = n1430_sum2_45;
  assign r[46] = n1432_sum2_46;
  assign r[47] = n1434_sum2_47;
endmodule
