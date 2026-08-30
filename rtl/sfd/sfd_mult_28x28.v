// SliceForge: ILP-based slice-granular multiplier
// 28 x 28, 572 LUT sites, 104 CARRY4
module sfd_mult_28x28 (
  input  wire [27:0] a,
  input  wire [27:0] b,
  output wire [55:0] r);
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
  wire n11_R1x2_0;
  wire n12_R1x2_1;
  wire n13_R1x2_0;
  wire n14_R1x2_1;
  wire n15_R1x2_0;
  wire n16_R1x2_1;
  wire n17_R1x2_0;
  wire n18_R1x2_1;
  wire n19_R1x2_0;
  wire n20_R1x2_1;
  wire n21_R1x2_0;
  wire n22_R1x2_1;
  wire n23_R2x1_0;
  wire n24_R2x1_1;
  wire n25_R2x1_0;
  wire n26_R2x1_1;
  wire n27_R2x1_0;
  wire n28_R2x1_1;
  wire n29_R2x1_0;
  wire n30_R2x1_1;
  wire n31_R2x3_0;
  wire n32_R2x3_1;
  wire n33_R2x3_2;
  wire n34_R2x3_3;
  wire n35_R2x3_4;
  wire n36_R2x3_0;
  wire n37_R2x3_1;
  wire n38_R2x3_2;
  wire n39_R2x3_3;
  wire n40_R2x3_4;
  wire n41_R2x3_0;
  wire n42_R2x3_1;
  wire n43_R2x3_2;
  wire n44_R2x3_3;
  wire n45_R2x3_4;
  wire n46_R2x3_0;
  wire n47_R2x3_1;
  wire n48_R2x3_2;
  wire n49_R2x3_3;
  wire n50_R2x3_4;
  wire n51_R3x2_0;
  wire n52_R3x2_1;
  wire n53_R3x2_2;
  wire n54_R3x2_3;
  wire n55_R3x2_4;
  wire n56_R3x2_0;
  wire n57_R3x2_1;
  wire n58_R3x2_2;
  wire n59_R3x2_3;
  wire n60_R3x2_4;
  wire n61_R3x3_0;
  wire n62_R3x3_1;
  wire n63_R3x3_2;
  wire n64_R3x3_3;
  wire n65_R3x3_4;
  wire n66_R3x3_5;
  wire n67_R3x3_0;
  wire n68_R3x3_1;
  wire n69_R3x3_2;
  wire n70_R3x3_3;
  wire n71_R3x3_4;
  wire n72_R3x3_5;
  wire n73_R3x3_0;
  wire n74_R3x3_1;
  wire n75_R3x3_2;
  wire n76_R3x3_3;
  wire n77_R3x3_4;
  wire n78_R3x3_5;
  wire n79_R3x3_0;
  wire n80_R3x3_1;
  wire n81_R3x3_2;
  wire n82_R3x3_3;
  wire n83_R3x3_4;
  wire n84_R3x3_5;
  wire n85_R3x3_0;
  wire n86_R3x3_1;
  wire n87_R3x3_2;
  wire n88_R3x3_3;
  wire n89_R3x3_4;
  wire n90_R3x3_5;
  wire n91_R3x3_0;
  wire n92_R3x3_1;
  wire n93_R3x3_2;
  wire n94_R3x3_3;
  wire n95_R3x3_4;
  wire n96_R3x3_5;
  wire n97_R3x3_0;
  wire n98_R3x3_1;
  wire n99_R3x3_2;
  wire n100_R3x3_3;
  wire n101_R3x3_4;
  wire n102_R3x3_5;
  wire n103_R3x3_0;
  wire n104_R3x3_1;
  wire n105_R3x3_2;
  wire n106_R3x3_3;
  wire n107_R3x3_4;
  wire n108_R3x3_5;
  wire n109_R3x3_0;
  wire n110_R3x3_1;
  wire n111_R3x3_2;
  wire n112_R3x3_3;
  wire n113_R3x3_4;
  wire n114_R3x3_5;
  wire n115_R3x3_0;
  wire n116_R3x3_1;
  wire n117_R3x3_2;
  wire n118_R3x3_3;
  wire n119_R3x3_4;
  wire n120_R3x3_5;
  wire n121_R3x3_0;
  wire n122_R3x3_1;
  wire n123_R3x3_2;
  wire n124_R3x3_3;
  wire n125_R3x3_4;
  wire n126_R3x3_5;
  wire n127_R3x3_0;
  wire n128_R3x3_1;
  wire n129_R3x3_2;
  wire n130_R3x3_3;
  wire n131_R3x3_4;
  wire n132_R3x3_5;
  wire n133_R3x3_0;
  wire n134_R3x3_1;
  wire n135_R3x3_2;
  wire n136_R3x3_3;
  wire n137_R3x3_4;
  wire n138_R3x3_5;
  wire n139_R3x3_0;
  wire n140_R3x3_1;
  wire n141_R3x3_2;
  wire n142_R3x3_3;
  wire n143_R3x3_4;
  wire n144_R3x3_5;
  wire n145_R3x3_0;
  wire n146_R3x3_1;
  wire n147_R3x3_2;
  wire n148_R3x3_3;
  wire n149_R3x3_4;
  wire n150_R3x3_5;
  wire n151_R3x3_0;
  wire n152_R3x3_1;
  wire n153_R3x3_2;
  wire n154_R3x3_3;
  wire n155_R3x3_4;
  wire n156_R3x3_5;
  wire n157_R3x3_0;
  wire n158_R3x3_1;
  wire n159_R3x3_2;
  wire n160_R3x3_3;
  wire n161_R3x3_4;
  wire n162_R3x3_5;
  wire n163_R3x3_0;
  wire n164_R3x3_1;
  wire n165_R3x3_2;
  wire n166_R3x3_3;
  wire n167_R3x3_4;
  wire n168_R3x3_5;
  wire n169_R3x3_0;
  wire n170_R3x3_1;
  wire n171_R3x3_2;
  wire n172_R3x3_3;
  wire n173_R3x3_4;
  wire n174_R3x3_5;
  wire n175_R3x3_0;
  wire n176_R3x3_1;
  wire n177_R3x3_2;
  wire n178_R3x3_3;
  wire n179_R3x3_4;
  wire n180_R3x3_5;
  wire n181_R3x3_0;
  wire n182_R3x3_1;
  wire n183_R3x3_2;
  wire n184_R3x3_3;
  wire n185_R3x3_4;
  wire n186_R3x3_5;
  wire n187_R3x3_0;
  wire n188_R3x3_1;
  wire n189_R3x3_2;
  wire n190_R3x3_3;
  wire n191_R3x3_4;
  wire n192_R3x3_5;
  wire n193_R3x3_0;
  wire n194_R3x3_1;
  wire n195_R3x3_2;
  wire n196_R3x3_3;
  wire n197_R3x3_4;
  wire n198_R3x3_5;
  wire n199_R3x3_0;
  wire n200_R3x3_1;
  wire n201_R3x3_2;
  wire n202_R3x3_3;
  wire n203_R3x3_4;
  wire n204_R3x3_5;
  wire n205_ch0_12_p;
  wire n206_ch0_12_m;
  wire n207_ch0_13_p;
  wire n208_ch0_13_m;
  wire n209_ch0_14_p;
  wire n210_ch0_14_m;
  wire n211_ch0_15_p;
  wire n212_ch0_15_m;
  wire n213_ch0_16_p;
  wire n214_ch0_16_m;
  wire n215_ch0_17_p;
  wire n216_ch0_17_m;
  wire n217_ch0_18_p;
  wire n218_ch0_18_m;
  wire n219_ch0_19_p;
  wire n220_ch0_19_m;
  wire n221_ch0_20_p;
  wire n222_ch0_20_m;
  wire n223_ch0_21_p;
  wire n224_ch0_21_m;
  wire n225_ch0_22_p;
  wire n226_ch0_22_m;
  wire n227_ch0_23_p;
  wire n228_ch0_23_m;
  wire n229_ch0_24_p;
  wire n230_ch0_24_m;
  wire n231_ch0_25_p;
  wire n232_ch0_25_m;
  wire n233_ch0_26_p;
  wire n234_ch0_26_m;
  wire n235_ch0_27_p;
  wire n236_ch0_27_m;
  wire n237_ch0_28_p;
  wire n238_ch0_28_m;
  wire n239_ch0_29_p;
  wire n240_ch0_29_m;
  wire n241_ch0_30_p;
  wire n242_ch0_30_m;
  wire n243_ch0_31_p;
  wire n244_ch0_31_m;
  wire n245_ch0_32_p;
  wire n246_ch0_32_m;
  wire n247_ch0_33_p;
  wire n248_ch0_33_m;
  wire n249_ch0_34_p;
  wire n250_ch0_34_m;
  wire n251_ch0_35_p;
  wire n252_ch0_35_m;
  wire n253_ch0_36_p;
  wire n254_ch0_36_m;
  wire n255_ch0_37_p;
  wire n256_ch0_37_m;
  wire n257_ch0_38_p;
  wire n258_ch0_38_m;
  wire n259_ch0_39_p;
  wire n260_ch0_39_m;
  wire n261_ch0_40_p;
  wire n262_ch0_40_m;
  wire n263_ch0_41_p;
  wire n264_ch0_41_m;
  wire n265_ch0_42_p;
  wire n266_ch0_42_m;
  wire n267_ch0_43_p;
  wire n332_ch0_13_p;
  wire n333_ch0_13_m;
  wire n334_ch0_14_p;
  wire n335_ch0_14_m;
  wire n336_ch0_15_p;
  wire n337_ch0_15_m;
  wire n338_ch0_16_p;
  wire n339_ch0_16_m;
  wire n340_ch0_17_p;
  wire n341_ch0_17_m;
  wire n342_ch0_18_p;
  wire n343_ch0_18_m;
  wire n344_ch0_19_p;
  wire n345_ch0_19_m;
  wire n346_ch0_20_p;
  wire n347_ch0_20_m;
  wire n348_ch0_21_p;
  wire n349_ch0_21_m;
  wire n350_ch0_22_p;
  wire n351_ch0_22_m;
  wire n352_ch0_23_p;
  wire n353_ch0_23_m;
  wire n354_ch0_24_p;
  wire n355_ch0_24_m;
  wire n356_ch0_25_p;
  wire n357_ch0_25_m;
  wire n358_ch0_26_p;
  wire n359_ch0_26_m;
  wire n360_ch0_27_p;
  wire n361_ch0_27_m;
  wire n362_ch0_28_p;
  wire n363_ch0_28_m;
  wire n364_ch0_29_p;
  wire n365_ch0_29_m;
  wire n366_ch0_30_p;
  wire n367_ch0_30_m;
  wire n368_ch0_31_p;
  wire n369_ch0_31_m;
  wire n370_ch0_32_p;
  wire n371_ch0_32_m;
  wire n372_ch0_33_p;
  wire n373_ch0_33_m;
  wire n374_ch0_34_p;
  wire n375_ch0_34_m;
  wire n376_ch0_35_p;
  wire n377_ch0_35_m;
  wire n378_ch0_36_p;
  wire n379_ch0_36_m;
  wire n380_ch0_37_p;
  wire n381_ch0_37_m;
  wire n382_ch0_38_p;
  wire n383_ch0_38_m;
  wire n384_ch0_39_p;
  wire n385_ch0_39_m;
  wire n386_ch0_40_p;
  wire n387_ch0_40_m;
  wire n388_ch0_41_p;
  wire n389_ch0_41_m;
  wire n390_ch0_42_p;
  wire n391_ch0_42_m;
  wire n392_ch0_43_p;
  wire n393_ch0_43_m;
  wire n394_ch0_44_p;
  wire n459_ch0_7_p;
  wire n460_ch0_7_m;
  wire n461_ch0_8_p;
  wire n462_ch0_8_m;
  wire n463_ch0_9_p;
  wire n464_ch0_9_m;
  wire n465_ch0_10_p;
  wire n466_ch0_10_m;
  wire n467_ch0_11_p;
  wire n468_ch0_11_m;
  wire n469_ch0_12_p;
  wire n470_ch0_12_m;
  wire n471_ch0_13_p;
  wire n472_ch0_13_m;
  wire n473_ch0_14_p;
  wire n474_ch0_14_m;
  wire n475_ch0_15_p;
  wire n476_ch0_15_m;
  wire n477_ch0_16_p;
  wire n478_ch0_16_m;
  wire n479_ch0_17_p;
  wire n480_ch0_17_m;
  wire n481_ch0_18_p;
  wire n482_ch0_18_m;
  wire n483_ch0_19_p;
  wire n484_ch0_19_m;
  wire n485_ch0_20_p;
  wire n486_ch0_20_m;
  wire n487_ch0_21_p;
  wire n488_ch0_21_m;
  wire n489_ch0_22_p;
  wire n490_ch0_22_m;
  wire n491_ch0_23_p;
  wire n492_ch0_23_m;
  wire n493_ch0_24_p;
  wire n494_ch0_24_m;
  wire n495_ch0_25_p;
  wire n496_ch0_25_m;
  wire n497_ch0_26_p;
  wire n498_ch0_26_m;
  wire n499_ch0_27_p;
  wire n500_ch0_27_m;
  wire n501_ch0_28_p;
  wire n502_ch0_28_m;
  wire n503_ch0_29_p;
  wire n504_ch0_29_m;
  wire n505_ch0_30_p;
  wire n506_ch0_30_m;
  wire n507_ch0_31_p;
  wire n508_ch0_31_m;
  wire n509_ch0_32_p;
  wire n510_ch0_32_m;
  wire n511_ch0_33_p;
  wire n512_ch0_33_m;
  wire n513_ch0_34_p;
  wire n514_ch0_34_m;
  wire n515_ch0_35_p;
  wire n516_ch0_35_m;
  wire n517_ch0_36_p;
  wire n518_ch0_36_m;
  wire n519_ch0_37_p;
  wire n520_ch0_37_m;
  wire n521_ch0_38_p;
  wire n522_ch0_38_m;
  wire n523_ch0_39_p;
  wire n524_ch0_39_m;
  wire n525_ch0_40_p;
  wire n526_ch0_40_m;
  wire n527_ch0_41_p;
  wire n528_ch0_41_m;
  wire n529_ch0_42_p;
  wire n602_ch0_8_p;
  wire n603_ch0_8_m;
  wire n604_ch0_9_p;
  wire n605_ch0_9_m;
  wire n606_ch0_10_p;
  wire n607_ch0_10_m;
  wire n608_ch0_11_p;
  wire n609_ch0_11_m;
  wire n610_ch0_12_p;
  wire n611_ch0_12_m;
  wire n612_ch0_13_p;
  wire n613_ch0_13_m;
  wire n614_ch0_14_p;
  wire n615_ch0_14_m;
  wire n616_ch0_15_p;
  wire n617_ch0_15_m;
  wire n618_ch0_16_p;
  wire n619_ch0_16_m;
  wire n620_ch0_17_p;
  wire n621_ch0_17_m;
  wire n622_ch0_18_p;
  wire n623_ch0_18_m;
  wire n624_ch0_19_p;
  wire n625_ch0_19_m;
  wire n626_ch0_20_p;
  wire n627_ch0_20_m;
  wire n628_ch0_21_p;
  wire n629_ch0_21_m;
  wire n630_ch0_22_p;
  wire n631_ch0_22_m;
  wire n632_ch0_23_p;
  wire n633_ch0_23_m;
  wire n634_ch0_24_p;
  wire n635_ch0_24_m;
  wire n636_ch0_25_p;
  wire n637_ch0_25_m;
  wire n638_ch0_26_p;
  wire n639_ch0_26_m;
  wire n640_ch0_27_p;
  wire n641_ch0_27_m;
  wire n642_ch0_28_p;
  wire n643_ch0_28_m;
  wire n644_ch0_29_p;
  wire n645_ch0_29_m;
  wire n646_ch0_30_p;
  wire n647_ch0_30_m;
  wire n648_ch0_31_p;
  wire n649_ch0_31_m;
  wire n650_ch0_32_p;
  wire n651_ch0_32_m;
  wire n652_ch0_33_p;
  wire n653_ch0_33_m;
  wire n654_ch0_34_p;
  wire n655_ch0_34_m;
  wire n656_ch0_35_p;
  wire n657_ch0_35_m;
  wire n658_ch0_36_p;
  wire n659_ch0_36_m;
  wire n660_ch0_37_p;
  wire n661_ch0_37_m;
  wire n662_ch0_38_p;
  wire n663_ch0_38_m;
  wire n664_ch0_39_p;
  wire n665_ch0_39_m;
  wire n666_ch0_40_p;
  wire n667_ch0_40_m;
  wire n668_ch0_41_p;
  wire n669_ch0_41_m;
  wire n670_ch0_42_p;
  wire n671_ch0_42_m;
  wire n672_ch0_43_p;
  wire n673_ch0_43_m;
  wire n674_ch0_44_p;
  wire n675_ch0_44_m;
  wire n676_ch0_45_p;
  wire n677_ch0_45_m;
  wire n678_ch0_46_p;
  wire n679_ch0_46_m;
  wire n680_ch0_47_p;
  wire n761_ch0_6_p;
  wire n762_ch0_6_m;
  wire n763_ch0_7_p;
  wire n764_ch0_7_m;
  wire n765_ch0_8_p;
  wire n766_ch0_8_m;
  wire n767_ch0_9_p;
  wire n768_ch0_9_m;
  wire n769_ch0_10_p;
  wire n770_ch0_10_m;
  wire n771_ch0_11_p;
  wire n772_ch0_11_m;
  wire n773_ch0_12_p;
  wire n774_ch0_12_m;
  wire n775_ch0_13_p;
  wire n776_ch0_13_m;
  wire n777_ch0_14_p;
  wire n778_ch0_14_m;
  wire n779_ch0_15_p;
  wire n780_ch0_15_m;
  wire n781_ch0_16_p;
  wire n782_ch0_16_m;
  wire n783_ch0_17_p;
  wire n784_ch0_17_m;
  wire n785_ch0_18_p;
  wire n786_ch0_18_m;
  wire n787_ch0_19_p;
  wire n788_ch0_19_m;
  wire n789_ch0_20_p;
  wire n790_ch0_20_m;
  wire n791_ch0_21_p;
  wire n792_ch0_21_m;
  wire n793_ch0_22_p;
  wire n794_ch0_22_m;
  wire n795_ch0_23_p;
  wire n796_ch0_23_m;
  wire n797_ch0_24_p;
  wire n798_ch0_24_m;
  wire n799_ch0_25_p;
  wire n800_ch0_25_m;
  wire n801_ch0_26_p;
  wire n802_ch0_26_m;
  wire n803_ch0_27_p;
  wire n804_ch0_27_m;
  wire n805_ch0_28_p;
  wire n806_ch0_28_m;
  wire n807_ch0_29_p;
  wire n808_ch0_29_m;
  wire n809_ch0_30_p;
  wire n810_ch0_30_m;
  wire n811_ch0_31_p;
  wire n812_ch0_31_m;
  wire n813_ch0_32_p;
  wire n814_ch0_32_m;
  wire n815_ch0_33_p;
  wire n816_ch0_33_m;
  wire n817_ch0_34_p;
  wire n818_ch0_34_m;
  wire n819_ch0_35_p;
  wire n820_ch0_35_m;
  wire n821_ch0_36_p;
  wire n822_ch0_36_m;
  wire n823_ch0_37_p;
  wire n824_ch0_37_m;
  wire n825_ch0_38_p;
  wire n826_ch0_38_m;
  wire n827_ch0_39_p;
  wire n828_ch0_39_m;
  wire n829_ch0_40_p;
  wire n830_ch0_40_m;
  wire n831_ch0_41_p;
  wire n832_ch0_41_m;
  wire n833_ch0_42_p;
  wire n834_ch0_42_m;
  wire n835_ch0_43_p;
  wire n836_ch0_43_m;
  wire n837_ch0_44_p;
  wire n838_ch0_44_m;
  wire n839_ch0_45_p;
  wire n840_ch0_45_m;
  wire n841_ch0_46_p;
  wire n842_ch0_46_m;
  wire n843_ch0_47_p;
  wire n844_ch0_47_m;
  wire n845_ch0_48_p;
  wire n846_ch0_48_m;
  wire n847_ch0_49_p;
  wire n936_ch0_6_p;
  wire n937_ch0_6_m;
  wire n938_ch0_7_p;
  wire n939_ch0_7_m;
  wire n940_ch0_8_p;
  wire n941_ch0_8_m;
  wire n942_ch0_9_p;
  wire n943_ch0_9_m;
  wire n944_ch0_10_p;
  wire n945_ch0_10_m;
  wire n946_ch0_11_p;
  wire n947_ch0_11_m;
  wire n948_ch0_12_p;
  wire n949_ch0_12_m;
  wire n950_ch0_13_p;
  wire n951_ch0_13_m;
  wire n952_ch0_14_p;
  wire n953_ch0_14_m;
  wire n954_ch0_15_p;
  wire n955_ch0_15_m;
  wire n956_ch0_16_p;
  wire n957_ch0_16_m;
  wire n958_ch0_17_p;
  wire n959_ch0_17_m;
  wire n960_ch0_18_p;
  wire n961_ch0_18_m;
  wire n962_ch0_19_p;
  wire n963_ch0_19_m;
  wire n964_ch0_20_p;
  wire n965_ch0_20_m;
  wire n966_ch0_21_p;
  wire n967_ch0_21_m;
  wire n968_ch0_22_p;
  wire n969_ch0_22_m;
  wire n970_ch0_23_p;
  wire n971_ch0_23_m;
  wire n972_ch0_24_p;
  wire n973_ch0_24_m;
  wire n974_ch0_25_p;
  wire n975_ch0_25_m;
  wire n976_ch0_26_p;
  wire n977_ch0_26_m;
  wire n978_ch0_27_p;
  wire n979_ch0_27_m;
  wire n980_ch0_28_p;
  wire n981_ch0_28_m;
  wire n982_ch0_29_p;
  wire n983_ch0_29_m;
  wire n984_ch0_30_p;
  wire n985_ch0_30_m;
  wire n986_ch0_31_p;
  wire n987_ch0_31_m;
  wire n988_ch0_32_p;
  wire n989_ch0_32_m;
  wire n990_ch0_33_p;
  wire n991_ch0_33_m;
  wire n992_ch0_34_p;
  wire n993_ch0_34_m;
  wire n994_ch0_35_p;
  wire n995_ch0_35_m;
  wire n996_ch0_36_p;
  wire n997_ch0_36_m;
  wire n998_ch0_37_p;
  wire n999_ch0_37_m;
  wire n1000_ch0_38_p;
  wire n1001_ch0_38_m;
  wire n1002_ch0_39_p;
  wire n1003_ch0_39_m;
  wire n1004_ch0_40_p;
  wire n1005_ch0_40_m;
  wire n1006_ch0_41_p;
  wire n1007_ch0_41_m;
  wire n1008_ch0_42_p;
  wire n1009_ch0_42_m;
  wire n1010_ch0_43_p;
  wire n1011_ch0_43_m;
  wire n1012_ch0_44_p;
  wire n1013_ch0_44_m;
  wire n1014_ch0_45_p;
  wire n1015_ch0_45_m;
  wire n1016_ch0_46_p;
  wire n1017_ch0_46_m;
  wire n1018_ch0_47_p;
  wire n1019_ch0_47_m;
  wire n1020_ch0_48_p;
  wire n1021_ch0_48_m;
  wire n1022_ch0_49_p;
  wire n1023_ch0_49_m;
  wire n1024_ch0_50_p;
  wire n1025_ch0_50_m;
  wire n1026_ch0_51_p;
  wire n1027_ch0_51_m;
  wire n1028_ch0_52_p;
  wire n1029_ch0_52_m;
  wire n1030_ch0_53_p;
  wire n1127_C2o0g_0;
  wire n1128_C2o0g_1;
  wire n1129_C2o0g_0;
  wire n1130_C2o0g_1;
  wire n1131_C2o0g_0;
  wire n1132_C2o0g_1;
  wire n1133_C2o1g_0;
  wire n1134_C2o1g_1;
  wire n1135_ch1_11_p;
  wire n1136_ch1_11_m;
  wire n1137_ch1_12_p;
  wire n1138_ch1_12_m;
  wire n1139_ch1_13_p;
  wire n1140_ch1_13_m;
  wire n1141_ch1_14_p;
  wire n1142_ch1_14_m;
  wire n1143_ch1_15_p;
  wire n1144_ch1_15_m;
  wire n1145_ch1_16_p;
  wire n1146_ch1_16_m;
  wire n1147_ch1_17_p;
  wire n1148_ch1_17_m;
  wire n1149_ch1_18_p;
  wire n1150_ch1_18_m;
  wire n1151_ch1_19_p;
  wire n1152_ch1_19_m;
  wire n1153_ch1_20_p;
  wire n1154_ch1_20_m;
  wire n1155_ch1_21_p;
  wire n1156_ch1_21_m;
  wire n1157_ch1_22_p;
  wire n1158_ch1_22_m;
  wire n1159_ch1_23_p;
  wire n1160_ch1_23_m;
  wire n1161_ch1_24_p;
  wire n1162_ch1_24_m;
  wire n1163_ch1_25_p;
  wire n1164_ch1_25_m;
  wire n1165_ch1_26_p;
  wire n1166_ch1_26_m;
  wire n1167_ch1_27_p;
  wire n1168_ch1_27_m;
  wire n1169_ch1_28_p;
  wire n1170_ch1_28_m;
  wire n1171_ch1_29_p;
  wire n1172_ch1_29_m;
  wire n1173_ch1_30_p;
  wire n1174_ch1_30_m;
  wire n1175_ch1_31_p;
  wire n1176_ch1_31_m;
  wire n1177_ch1_32_p;
  wire n1178_ch1_32_m;
  wire n1179_ch1_33_p;
  wire n1180_ch1_33_m;
  wire n1181_ch1_34_p;
  wire n1182_ch1_34_m;
  wire n1183_ch1_35_p;
  wire n1184_ch1_35_m;
  wire n1185_ch1_36_p;
  wire n1186_ch1_36_m;
  wire n1187_ch1_37_p;
  wire n1188_ch1_37_m;
  wire n1189_ch1_38_p;
  wire n1190_ch1_38_m;
  wire n1191_ch1_39_p;
  wire n1192_ch1_39_m;
  wire n1193_ch1_40_p;
  wire n1194_ch1_40_m;
  wire n1195_ch1_41_p;
  wire n1196_ch1_41_m;
  wire n1197_ch1_42_p;
  wire n1198_ch1_42_m;
  wire n1199_ch1_43_p;
  wire n1200_ch1_43_m;
  wire n1201_ch1_44_p;
  wire n1202_ch1_44_m;
  wire n1203_ch1_45_p;
  wire n1204_ch1_45_m;
  wire n1205_ch1_46_p;
  wire n1206_ch1_46_m;
  wire n1207_ch1_47_p;
  wire n1208_ch1_47_m;
  wire n1209_ch1_48_p;
  wire n1210_ch1_48_m;
  wire n1211_ch1_49_p;
  wire n1212_ch1_49_m;
  wire n1213_ch1_50_p;
  wire n1294_ch1_3_p;
  wire n1295_ch1_3_m;
  wire n1296_ch1_4_p;
  wire n1297_ch1_4_m;
  wire n1298_ch1_5_p;
  wire n1299_ch1_5_m;
  wire n1300_ch1_6_p;
  wire n1301_ch1_6_m;
  wire n1302_ch1_7_p;
  wire n1303_ch1_7_m;
  wire n1304_ch1_8_p;
  wire n1305_ch1_8_m;
  wire n1306_ch1_9_p;
  wire n1307_ch1_9_m;
  wire n1308_ch1_10_p;
  wire n1309_ch1_10_m;
  wire n1310_ch1_11_p;
  wire n1311_ch1_11_m;
  wire n1312_ch1_12_p;
  wire n1313_ch1_12_m;
  wire n1314_ch1_13_p;
  wire n1315_ch1_13_m;
  wire n1316_ch1_14_p;
  wire n1317_ch1_14_m;
  wire n1318_ch1_15_p;
  wire n1319_ch1_15_m;
  wire n1320_ch1_16_p;
  wire n1321_ch1_16_m;
  wire n1322_ch1_17_p;
  wire n1323_ch1_17_m;
  wire n1324_ch1_18_p;
  wire n1325_ch1_18_m;
  wire n1326_ch1_19_p;
  wire n1327_ch1_19_m;
  wire n1328_ch1_20_p;
  wire n1329_ch1_20_m;
  wire n1330_ch1_21_p;
  wire n1331_ch1_21_m;
  wire n1332_ch1_22_p;
  wire n1333_ch1_22_m;
  wire n1334_ch1_23_p;
  wire n1335_ch1_23_m;
  wire n1336_ch1_24_p;
  wire n1337_ch1_24_m;
  wire n1338_ch1_25_p;
  wire n1339_ch1_25_m;
  wire n1340_ch1_26_p;
  wire n1341_ch1_26_m;
  wire n1342_ch1_27_p;
  wire n1343_ch1_27_m;
  wire n1344_ch1_28_p;
  wire n1345_ch1_28_m;
  wire n1346_ch1_29_p;
  wire n1347_ch1_29_m;
  wire n1348_ch1_30_p;
  wire n1349_ch1_30_m;
  wire n1350_ch1_31_p;
  wire n1351_ch1_31_m;
  wire n1352_ch1_32_p;
  wire n1353_ch1_32_m;
  wire n1354_ch1_33_p;
  wire n1355_ch1_33_m;
  wire n1356_ch1_34_p;
  wire n1357_ch1_34_m;
  wire n1358_ch1_35_p;
  wire n1359_ch1_35_m;
  wire n1360_ch1_36_p;
  wire n1361_ch1_36_m;
  wire n1362_ch1_37_p;
  wire n1363_ch1_37_m;
  wire n1364_ch1_38_p;
  wire n1365_ch1_38_m;
  wire n1366_ch1_39_p;
  wire n1367_ch1_39_m;
  wire n1368_ch1_40_p;
  wire n1369_ch1_40_m;
  wire n1370_ch1_41_p;
  wire n1371_ch1_41_m;
  wire n1372_ch1_42_p;
  wire n1373_ch1_42_m;
  wire n1374_ch1_43_p;
  wire n1375_ch1_43_m;
  wire n1376_ch1_44_p;
  wire n1377_ch1_44_m;
  wire n1378_ch1_45_p;
  wire n1379_ch1_45_m;
  wire n1380_ch1_46_p;
  wire n1469_ch1_9_p;
  wire n1470_ch1_9_m;
  wire n1471_ch1_10_p;
  wire n1472_ch1_10_m;
  wire n1473_ch1_11_p;
  wire n1474_ch1_11_m;
  wire n1475_ch1_12_p;
  wire n1476_ch1_12_m;
  wire n1477_ch1_13_p;
  wire n1478_ch1_13_m;
  wire n1479_ch1_14_p;
  wire n1480_ch1_14_m;
  wire n1481_ch1_15_p;
  wire n1482_ch1_15_m;
  wire n1483_ch1_16_p;
  wire n1484_ch1_16_m;
  wire n1485_ch1_17_p;
  wire n1486_ch1_17_m;
  wire n1487_ch1_18_p;
  wire n1488_ch1_18_m;
  wire n1489_ch1_19_p;
  wire n1490_ch1_19_m;
  wire n1491_ch1_20_p;
  wire n1492_ch1_20_m;
  wire n1493_ch1_21_p;
  wire n1494_ch1_21_m;
  wire n1495_ch1_22_p;
  wire n1496_ch1_22_m;
  wire n1497_ch1_23_p;
  wire n1498_ch1_23_m;
  wire n1499_ch1_24_p;
  wire n1500_ch1_24_m;
  wire n1501_ch1_25_p;
  wire n1502_ch1_25_m;
  wire n1503_ch1_26_p;
  wire n1504_ch1_26_m;
  wire n1505_ch1_27_p;
  wire n1506_ch1_27_m;
  wire n1507_ch1_28_p;
  wire n1508_ch1_28_m;
  wire n1509_ch1_29_p;
  wire n1510_ch1_29_m;
  wire n1511_ch1_30_p;
  wire n1512_ch1_30_m;
  wire n1513_ch1_31_p;
  wire n1514_ch1_31_m;
  wire n1515_ch1_32_p;
  wire n1516_ch1_32_m;
  wire n1517_ch1_33_p;
  wire n1518_ch1_33_m;
  wire n1519_ch1_34_p;
  wire n1520_ch1_34_m;
  wire n1521_ch1_35_p;
  wire n1522_ch1_35_m;
  wire n1523_ch1_36_p;
  wire n1524_ch1_36_m;
  wire n1525_ch1_37_p;
  wire n1526_ch1_37_m;
  wire n1527_ch1_38_p;
  wire n1528_ch1_38_m;
  wire n1529_ch1_39_p;
  wire n1530_ch1_39_m;
  wire n1531_ch1_40_p;
  wire n1532_ch1_40_m;
  wire n1533_ch1_41_p;
  wire n1534_ch1_41_m;
  wire n1535_ch1_42_p;
  wire n1536_ch1_42_m;
  wire n1537_ch1_43_p;
  wire n1538_ch1_43_m;
  wire n1539_ch1_44_p;
  wire n1540_ch1_44_m;
  wire n1541_ch1_45_p;
  wire n1542_ch1_45_m;
  wire n1543_ch1_46_p;
  wire n1544_ch1_46_m;
  wire n1545_ch1_47_p;
  wire n1546_ch1_47_m;
  wire n1547_ch1_48_p;
  wire n1548_ch1_48_m;
  wire n1549_ch1_49_p;
  wire n1550_ch1_49_m;
  wire n1551_ch1_50_p;
  wire n1552_ch1_50_m;
  wire n1553_ch1_51_p;
  wire n1554_ch1_51_m;
  wire n1555_ch1_52_p;
  wire n1644_C2o1g_0;
  wire n1645_C2o1g_1;
  wire n1646_ch2_2_p;
  wire n1647_ch2_2_m;
  wire n1648_ch2_3_p;
  wire n1649_ch2_3_m;
  wire n1650_ch2_4_p;
  wire n1651_ch2_4_m;
  wire n1652_ch2_5_p;
  wire n1653_ch2_5_m;
  wire n1654_ch2_6_p;
  wire n1655_ch2_6_m;
  wire n1656_ch2_7_p;
  wire n1657_ch2_7_m;
  wire n1658_ch2_8_p;
  wire n1659_ch2_8_m;
  wire n1660_ch2_9_p;
  wire n1661_ch2_9_m;
  wire n1662_ch2_10_p;
  wire n1663_ch2_10_m;
  wire n1664_ch2_11_p;
  wire n1665_ch2_11_m;
  wire n1666_ch2_12_p;
  wire n1667_ch2_12_m;
  wire n1668_ch2_13_p;
  wire n1669_ch2_13_m;
  wire n1670_ch2_14_p;
  wire n1671_ch2_14_m;
  wire n1672_ch2_15_p;
  wire n1673_ch2_15_m;
  wire n1674_ch2_16_p;
  wire n1675_ch2_16_m;
  wire n1676_ch2_17_p;
  wire n1677_ch2_17_m;
  wire n1678_ch2_18_p;
  wire n1679_ch2_18_m;
  wire n1680_ch2_19_p;
  wire n1681_ch2_19_m;
  wire n1682_ch2_20_p;
  wire n1683_ch2_20_m;
  wire n1684_ch2_21_p;
  wire n1685_ch2_21_m;
  wire n1686_ch2_22_p;
  wire n1687_ch2_22_m;
  wire n1688_ch2_23_p;
  wire n1689_ch2_23_m;
  wire n1690_ch2_24_p;
  wire n1691_ch2_24_m;
  wire n1692_ch2_25_p;
  wire n1693_ch2_25_m;
  wire n1694_ch2_26_p;
  wire n1695_ch2_26_m;
  wire n1696_ch2_27_p;
  wire n1697_ch2_27_m;
  wire n1698_ch2_28_p;
  wire n1699_ch2_28_m;
  wire n1700_ch2_29_p;
  wire n1701_ch2_29_m;
  wire n1702_ch2_30_p;
  wire n1703_ch2_30_m;
  wire n1704_ch2_31_p;
  wire n1705_ch2_31_m;
  wire n1706_ch2_32_p;
  wire n1707_ch2_32_m;
  wire n1708_ch2_33_p;
  wire n1709_ch2_33_m;
  wire n1710_ch2_34_p;
  wire n1711_ch2_34_m;
  wire n1712_ch2_35_p;
  wire n1713_ch2_35_m;
  wire n1714_ch2_36_p;
  wire n1715_ch2_36_m;
  wire n1716_ch2_37_p;
  wire n1717_ch2_37_m;
  wire n1718_ch2_38_p;
  wire n1719_ch2_38_m;
  wire n1720_ch2_39_p;
  wire n1721_ch2_39_m;
  wire n1722_ch2_40_p;
  wire n1723_ch2_40_m;
  wire n1724_ch2_41_p;
  wire n1725_ch2_41_m;
  wire n1726_ch2_42_p;
  wire n1727_ch2_42_m;
  wire n1728_ch2_43_p;
  wire n1729_ch2_43_m;
  wire n1730_ch2_44_p;
  wire n1731_ch2_44_m;
  wire n1732_ch2_45_p;
  wire n1733_ch2_45_m;
  wire n1734_ch2_46_p;
  wire n1735_ch2_46_m;
  wire n1736_ch2_47_p;
  wire n1737_ch2_47_m;
  wire n1738_ch2_48_p;
  wire n1739_ch2_48_m;
  wire n1740_ch2_49_p;
  wire n1741_ch2_49_m;
  wire n1742_ch2_50_p;
  wire n1743_ch2_50_m;
  wire n1744_ch2_51_p;
  wire n1745_ch2_51_m;
  wire n1746_ch2_52_p;
  wire n1747_ch2_52_m;
  wire n1748_ch2_53_p;
  wire n1749_ch2_53_m;
  wire n1750_ch2_54_p;
  wire n1751_ch2_54_m;
  wire n1752_ch2_55_p;
  wire n268_sum0_12;
  wire n269_co0_12;
  wire n270_sum0_13;
  wire n271_co0_13;
  wire n272_sum0_14;
  wire n273_co0_14;
  wire n274_sum0_15;
  wire n275_co0_15;
  wire n276_sum0_16;
  wire n277_co0_16;
  wire n278_sum0_17;
  wire n279_co0_17;
  wire n280_sum0_18;
  wire n281_co0_18;
  wire n282_sum0_19;
  wire n283_co0_19;
  wire n284_sum0_20;
  wire n285_co0_20;
  wire n286_sum0_21;
  wire n287_co0_21;
  wire n288_sum0_22;
  wire n289_co0_22;
  wire n290_sum0_23;
  wire n291_co0_23;
  wire n292_sum0_24;
  wire n293_co0_24;
  wire n294_sum0_25;
  wire n295_co0_25;
  wire n296_sum0_26;
  wire n297_co0_26;
  wire n298_sum0_27;
  wire n299_co0_27;
  wire n300_sum0_28;
  wire n301_co0_28;
  wire n302_sum0_29;
  wire n303_co0_29;
  wire n304_sum0_30;
  wire n305_co0_30;
  wire n306_sum0_31;
  wire n307_co0_31;
  wire n308_sum0_32;
  wire n309_co0_32;
  wire n310_sum0_33;
  wire n311_co0_33;
  wire n312_sum0_34;
  wire n313_co0_34;
  wire n314_sum0_35;
  wire n315_co0_35;
  wire n316_sum0_36;
  wire n317_co0_36;
  wire n318_sum0_37;
  wire n319_co0_37;
  wire n320_sum0_38;
  wire n321_co0_38;
  wire n322_sum0_39;
  wire n323_co0_39;
  wire n324_sum0_40;
  wire n325_co0_40;
  wire n326_sum0_41;
  wire n327_co0_41;
  wire n328_sum0_42;
  wire n329_co0_42;
  wire n330_sum0_43;
  wire n331_co0_43;
  wire n395_sum0_13;
  wire n396_co0_13;
  wire n397_sum0_14;
  wire n398_co0_14;
  wire n399_sum0_15;
  wire n400_co0_15;
  wire n401_sum0_16;
  wire n402_co0_16;
  wire n403_sum0_17;
  wire n404_co0_17;
  wire n405_sum0_18;
  wire n406_co0_18;
  wire n407_sum0_19;
  wire n408_co0_19;
  wire n409_sum0_20;
  wire n410_co0_20;
  wire n411_sum0_21;
  wire n412_co0_21;
  wire n413_sum0_22;
  wire n414_co0_22;
  wire n415_sum0_23;
  wire n416_co0_23;
  wire n417_sum0_24;
  wire n418_co0_24;
  wire n419_sum0_25;
  wire n420_co0_25;
  wire n421_sum0_26;
  wire n422_co0_26;
  wire n423_sum0_27;
  wire n424_co0_27;
  wire n425_sum0_28;
  wire n426_co0_28;
  wire n427_sum0_29;
  wire n428_co0_29;
  wire n429_sum0_30;
  wire n430_co0_30;
  wire n431_sum0_31;
  wire n432_co0_31;
  wire n433_sum0_32;
  wire n434_co0_32;
  wire n435_sum0_33;
  wire n436_co0_33;
  wire n437_sum0_34;
  wire n438_co0_34;
  wire n439_sum0_35;
  wire n440_co0_35;
  wire n441_sum0_36;
  wire n442_co0_36;
  wire n443_sum0_37;
  wire n444_co0_37;
  wire n445_sum0_38;
  wire n446_co0_38;
  wire n447_sum0_39;
  wire n448_co0_39;
  wire n449_sum0_40;
  wire n450_co0_40;
  wire n451_sum0_41;
  wire n452_co0_41;
  wire n453_sum0_42;
  wire n454_co0_42;
  wire n455_sum0_43;
  wire n456_co0_43;
  wire n457_sum0_44;
  wire n458_co0_44;
  wire n530_sum0_7;
  wire n531_co0_7;
  wire n532_sum0_8;
  wire n533_co0_8;
  wire n534_sum0_9;
  wire n535_co0_9;
  wire n536_sum0_10;
  wire n537_co0_10;
  wire n538_sum0_11;
  wire n539_co0_11;
  wire n540_sum0_12;
  wire n541_co0_12;
  wire n542_sum0_13;
  wire n543_co0_13;
  wire n544_sum0_14;
  wire n545_co0_14;
  wire n546_sum0_15;
  wire n547_co0_15;
  wire n548_sum0_16;
  wire n549_co0_16;
  wire n550_sum0_17;
  wire n551_co0_17;
  wire n552_sum0_18;
  wire n553_co0_18;
  wire n554_sum0_19;
  wire n555_co0_19;
  wire n556_sum0_20;
  wire n557_co0_20;
  wire n558_sum0_21;
  wire n559_co0_21;
  wire n560_sum0_22;
  wire n561_co0_22;
  wire n562_sum0_23;
  wire n563_co0_23;
  wire n564_sum0_24;
  wire n565_co0_24;
  wire n566_sum0_25;
  wire n567_co0_25;
  wire n568_sum0_26;
  wire n569_co0_26;
  wire n570_sum0_27;
  wire n571_co0_27;
  wire n572_sum0_28;
  wire n573_co0_28;
  wire n574_sum0_29;
  wire n575_co0_29;
  wire n576_sum0_30;
  wire n577_co0_30;
  wire n578_sum0_31;
  wire n579_co0_31;
  wire n580_sum0_32;
  wire n581_co0_32;
  wire n582_sum0_33;
  wire n583_co0_33;
  wire n584_sum0_34;
  wire n585_co0_34;
  wire n586_sum0_35;
  wire n587_co0_35;
  wire n588_sum0_36;
  wire n589_co0_36;
  wire n590_sum0_37;
  wire n591_co0_37;
  wire n592_sum0_38;
  wire n593_co0_38;
  wire n594_sum0_39;
  wire n595_co0_39;
  wire n596_sum0_40;
  wire n597_co0_40;
  wire n598_sum0_41;
  wire n599_co0_41;
  wire n600_sum0_42;
  wire n601_co0_42;
  wire n681_sum0_8;
  wire n682_co0_8;
  wire n683_sum0_9;
  wire n684_co0_9;
  wire n685_sum0_10;
  wire n686_co0_10;
  wire n687_sum0_11;
  wire n688_co0_11;
  wire n689_sum0_12;
  wire n690_co0_12;
  wire n691_sum0_13;
  wire n692_co0_13;
  wire n693_sum0_14;
  wire n694_co0_14;
  wire n695_sum0_15;
  wire n696_co0_15;
  wire n697_sum0_16;
  wire n698_co0_16;
  wire n699_sum0_17;
  wire n700_co0_17;
  wire n701_sum0_18;
  wire n702_co0_18;
  wire n703_sum0_19;
  wire n704_co0_19;
  wire n705_sum0_20;
  wire n706_co0_20;
  wire n707_sum0_21;
  wire n708_co0_21;
  wire n709_sum0_22;
  wire n710_co0_22;
  wire n711_sum0_23;
  wire n712_co0_23;
  wire n713_sum0_24;
  wire n714_co0_24;
  wire n715_sum0_25;
  wire n716_co0_25;
  wire n717_sum0_26;
  wire n718_co0_26;
  wire n719_sum0_27;
  wire n720_co0_27;
  wire n721_sum0_28;
  wire n722_co0_28;
  wire n723_sum0_29;
  wire n724_co0_29;
  wire n725_sum0_30;
  wire n726_co0_30;
  wire n727_sum0_31;
  wire n728_co0_31;
  wire n729_sum0_32;
  wire n730_co0_32;
  wire n731_sum0_33;
  wire n732_co0_33;
  wire n733_sum0_34;
  wire n734_co0_34;
  wire n735_sum0_35;
  wire n736_co0_35;
  wire n737_sum0_36;
  wire n738_co0_36;
  wire n739_sum0_37;
  wire n740_co0_37;
  wire n741_sum0_38;
  wire n742_co0_38;
  wire n743_sum0_39;
  wire n744_co0_39;
  wire n745_sum0_40;
  wire n746_co0_40;
  wire n747_sum0_41;
  wire n748_co0_41;
  wire n749_sum0_42;
  wire n750_co0_42;
  wire n751_sum0_43;
  wire n752_co0_43;
  wire n753_sum0_44;
  wire n754_co0_44;
  wire n755_sum0_45;
  wire n756_co0_45;
  wire n757_sum0_46;
  wire n758_co0_46;
  wire n759_sum0_47;
  wire n760_co0_47;
  wire n848_sum0_6;
  wire n849_co0_6;
  wire n850_sum0_7;
  wire n851_co0_7;
  wire n852_sum0_8;
  wire n853_co0_8;
  wire n854_sum0_9;
  wire n855_co0_9;
  wire n856_sum0_10;
  wire n857_co0_10;
  wire n858_sum0_11;
  wire n859_co0_11;
  wire n860_sum0_12;
  wire n861_co0_12;
  wire n862_sum0_13;
  wire n863_co0_13;
  wire n864_sum0_14;
  wire n865_co0_14;
  wire n866_sum0_15;
  wire n867_co0_15;
  wire n868_sum0_16;
  wire n869_co0_16;
  wire n870_sum0_17;
  wire n871_co0_17;
  wire n872_sum0_18;
  wire n873_co0_18;
  wire n874_sum0_19;
  wire n875_co0_19;
  wire n876_sum0_20;
  wire n877_co0_20;
  wire n878_sum0_21;
  wire n879_co0_21;
  wire n880_sum0_22;
  wire n881_co0_22;
  wire n882_sum0_23;
  wire n883_co0_23;
  wire n884_sum0_24;
  wire n885_co0_24;
  wire n886_sum0_25;
  wire n887_co0_25;
  wire n888_sum0_26;
  wire n889_co0_26;
  wire n890_sum0_27;
  wire n891_co0_27;
  wire n892_sum0_28;
  wire n893_co0_28;
  wire n894_sum0_29;
  wire n895_co0_29;
  wire n896_sum0_30;
  wire n897_co0_30;
  wire n898_sum0_31;
  wire n899_co0_31;
  wire n900_sum0_32;
  wire n901_co0_32;
  wire n902_sum0_33;
  wire n903_co0_33;
  wire n904_sum0_34;
  wire n905_co0_34;
  wire n906_sum0_35;
  wire n907_co0_35;
  wire n908_sum0_36;
  wire n909_co0_36;
  wire n910_sum0_37;
  wire n911_co0_37;
  wire n912_sum0_38;
  wire n913_co0_38;
  wire n914_sum0_39;
  wire n915_co0_39;
  wire n916_sum0_40;
  wire n917_co0_40;
  wire n918_sum0_41;
  wire n919_co0_41;
  wire n920_sum0_42;
  wire n921_co0_42;
  wire n922_sum0_43;
  wire n923_co0_43;
  wire n924_sum0_44;
  wire n925_co0_44;
  wire n926_sum0_45;
  wire n927_co0_45;
  wire n928_sum0_46;
  wire n929_co0_46;
  wire n930_sum0_47;
  wire n931_co0_47;
  wire n932_sum0_48;
  wire n933_co0_48;
  wire n934_sum0_49;
  wire n935_co0_49;
  wire n1031_sum0_6;
  wire n1032_co0_6;
  wire n1033_sum0_7;
  wire n1034_co0_7;
  wire n1035_sum0_8;
  wire n1036_co0_8;
  wire n1037_sum0_9;
  wire n1038_co0_9;
  wire n1039_sum0_10;
  wire n1040_co0_10;
  wire n1041_sum0_11;
  wire n1042_co0_11;
  wire n1043_sum0_12;
  wire n1044_co0_12;
  wire n1045_sum0_13;
  wire n1046_co0_13;
  wire n1047_sum0_14;
  wire n1048_co0_14;
  wire n1049_sum0_15;
  wire n1050_co0_15;
  wire n1051_sum0_16;
  wire n1052_co0_16;
  wire n1053_sum0_17;
  wire n1054_co0_17;
  wire n1055_sum0_18;
  wire n1056_co0_18;
  wire n1057_sum0_19;
  wire n1058_co0_19;
  wire n1059_sum0_20;
  wire n1060_co0_20;
  wire n1061_sum0_21;
  wire n1062_co0_21;
  wire n1063_sum0_22;
  wire n1064_co0_22;
  wire n1065_sum0_23;
  wire n1066_co0_23;
  wire n1067_sum0_24;
  wire n1068_co0_24;
  wire n1069_sum0_25;
  wire n1070_co0_25;
  wire n1071_sum0_26;
  wire n1072_co0_26;
  wire n1073_sum0_27;
  wire n1074_co0_27;
  wire n1075_sum0_28;
  wire n1076_co0_28;
  wire n1077_sum0_29;
  wire n1078_co0_29;
  wire n1079_sum0_30;
  wire n1080_co0_30;
  wire n1081_sum0_31;
  wire n1082_co0_31;
  wire n1083_sum0_32;
  wire n1084_co0_32;
  wire n1085_sum0_33;
  wire n1086_co0_33;
  wire n1087_sum0_34;
  wire n1088_co0_34;
  wire n1089_sum0_35;
  wire n1090_co0_35;
  wire n1091_sum0_36;
  wire n1092_co0_36;
  wire n1093_sum0_37;
  wire n1094_co0_37;
  wire n1095_sum0_38;
  wire n1096_co0_38;
  wire n1097_sum0_39;
  wire n1098_co0_39;
  wire n1099_sum0_40;
  wire n1100_co0_40;
  wire n1101_sum0_41;
  wire n1102_co0_41;
  wire n1103_sum0_42;
  wire n1104_co0_42;
  wire n1105_sum0_43;
  wire n1106_co0_43;
  wire n1107_sum0_44;
  wire n1108_co0_44;
  wire n1109_sum0_45;
  wire n1110_co0_45;
  wire n1111_sum0_46;
  wire n1112_co0_46;
  wire n1113_sum0_47;
  wire n1114_co0_47;
  wire n1115_sum0_48;
  wire n1116_co0_48;
  wire n1117_sum0_49;
  wire n1118_co0_49;
  wire n1119_sum0_50;
  wire n1120_co0_50;
  wire n1121_sum0_51;
  wire n1122_co0_51;
  wire n1123_sum0_52;
  wire n1124_co0_52;
  wire n1125_sum0_53;
  wire n1126_co0_53;
  wire n1214_sum1_11;
  wire n1215_co1_11;
  wire n1216_sum1_12;
  wire n1217_co1_12;
  wire n1218_sum1_13;
  wire n1219_co1_13;
  wire n1220_sum1_14;
  wire n1221_co1_14;
  wire n1222_sum1_15;
  wire n1223_co1_15;
  wire n1224_sum1_16;
  wire n1225_co1_16;
  wire n1226_sum1_17;
  wire n1227_co1_17;
  wire n1228_sum1_18;
  wire n1229_co1_18;
  wire n1230_sum1_19;
  wire n1231_co1_19;
  wire n1232_sum1_20;
  wire n1233_co1_20;
  wire n1234_sum1_21;
  wire n1235_co1_21;
  wire n1236_sum1_22;
  wire n1237_co1_22;
  wire n1238_sum1_23;
  wire n1239_co1_23;
  wire n1240_sum1_24;
  wire n1241_co1_24;
  wire n1242_sum1_25;
  wire n1243_co1_25;
  wire n1244_sum1_26;
  wire n1245_co1_26;
  wire n1246_sum1_27;
  wire n1247_co1_27;
  wire n1248_sum1_28;
  wire n1249_co1_28;
  wire n1250_sum1_29;
  wire n1251_co1_29;
  wire n1252_sum1_30;
  wire n1253_co1_30;
  wire n1254_sum1_31;
  wire n1255_co1_31;
  wire n1256_sum1_32;
  wire n1257_co1_32;
  wire n1258_sum1_33;
  wire n1259_co1_33;
  wire n1260_sum1_34;
  wire n1261_co1_34;
  wire n1262_sum1_35;
  wire n1263_co1_35;
  wire n1264_sum1_36;
  wire n1265_co1_36;
  wire n1266_sum1_37;
  wire n1267_co1_37;
  wire n1268_sum1_38;
  wire n1269_co1_38;
  wire n1270_sum1_39;
  wire n1271_co1_39;
  wire n1272_sum1_40;
  wire n1273_co1_40;
  wire n1274_sum1_41;
  wire n1275_co1_41;
  wire n1276_sum1_42;
  wire n1277_co1_42;
  wire n1278_sum1_43;
  wire n1279_co1_43;
  wire n1280_sum1_44;
  wire n1281_co1_44;
  wire n1282_sum1_45;
  wire n1283_co1_45;
  wire n1284_sum1_46;
  wire n1285_co1_46;
  wire n1286_sum1_47;
  wire n1287_co1_47;
  wire n1288_sum1_48;
  wire n1289_co1_48;
  wire n1290_sum1_49;
  wire n1291_co1_49;
  wire n1292_sum1_50;
  wire n1293_co1_50;
  wire n1381_sum1_3;
  wire n1382_co1_3;
  wire n1383_sum1_4;
  wire n1384_co1_4;
  wire n1385_sum1_5;
  wire n1386_co1_5;
  wire n1387_sum1_6;
  wire n1388_co1_6;
  wire n1389_sum1_7;
  wire n1390_co1_7;
  wire n1391_sum1_8;
  wire n1392_co1_8;
  wire n1393_sum1_9;
  wire n1394_co1_9;
  wire n1395_sum1_10;
  wire n1396_co1_10;
  wire n1397_sum1_11;
  wire n1398_co1_11;
  wire n1399_sum1_12;
  wire n1400_co1_12;
  wire n1401_sum1_13;
  wire n1402_co1_13;
  wire n1403_sum1_14;
  wire n1404_co1_14;
  wire n1405_sum1_15;
  wire n1406_co1_15;
  wire n1407_sum1_16;
  wire n1408_co1_16;
  wire n1409_sum1_17;
  wire n1410_co1_17;
  wire n1411_sum1_18;
  wire n1412_co1_18;
  wire n1413_sum1_19;
  wire n1414_co1_19;
  wire n1415_sum1_20;
  wire n1416_co1_20;
  wire n1417_sum1_21;
  wire n1418_co1_21;
  wire n1419_sum1_22;
  wire n1420_co1_22;
  wire n1421_sum1_23;
  wire n1422_co1_23;
  wire n1423_sum1_24;
  wire n1424_co1_24;
  wire n1425_sum1_25;
  wire n1426_co1_25;
  wire n1427_sum1_26;
  wire n1428_co1_26;
  wire n1429_sum1_27;
  wire n1430_co1_27;
  wire n1431_sum1_28;
  wire n1432_co1_28;
  wire n1433_sum1_29;
  wire n1434_co1_29;
  wire n1435_sum1_30;
  wire n1436_co1_30;
  wire n1437_sum1_31;
  wire n1438_co1_31;
  wire n1439_sum1_32;
  wire n1440_co1_32;
  wire n1441_sum1_33;
  wire n1442_co1_33;
  wire n1443_sum1_34;
  wire n1444_co1_34;
  wire n1445_sum1_35;
  wire n1446_co1_35;
  wire n1447_sum1_36;
  wire n1448_co1_36;
  wire n1449_sum1_37;
  wire n1450_co1_37;
  wire n1451_sum1_38;
  wire n1452_co1_38;
  wire n1453_sum1_39;
  wire n1454_co1_39;
  wire n1455_sum1_40;
  wire n1456_co1_40;
  wire n1457_sum1_41;
  wire n1458_co1_41;
  wire n1459_sum1_42;
  wire n1460_co1_42;
  wire n1461_sum1_43;
  wire n1462_co1_43;
  wire n1463_sum1_44;
  wire n1464_co1_44;
  wire n1465_sum1_45;
  wire n1466_co1_45;
  wire n1467_sum1_46;
  wire n1468_co1_46;
  wire n1556_sum1_9;
  wire n1557_co1_9;
  wire n1558_sum1_10;
  wire n1559_co1_10;
  wire n1560_sum1_11;
  wire n1561_co1_11;
  wire n1562_sum1_12;
  wire n1563_co1_12;
  wire n1564_sum1_13;
  wire n1565_co1_13;
  wire n1566_sum1_14;
  wire n1567_co1_14;
  wire n1568_sum1_15;
  wire n1569_co1_15;
  wire n1570_sum1_16;
  wire n1571_co1_16;
  wire n1572_sum1_17;
  wire n1573_co1_17;
  wire n1574_sum1_18;
  wire n1575_co1_18;
  wire n1576_sum1_19;
  wire n1577_co1_19;
  wire n1578_sum1_20;
  wire n1579_co1_20;
  wire n1580_sum1_21;
  wire n1581_co1_21;
  wire n1582_sum1_22;
  wire n1583_co1_22;
  wire n1584_sum1_23;
  wire n1585_co1_23;
  wire n1586_sum1_24;
  wire n1587_co1_24;
  wire n1588_sum1_25;
  wire n1589_co1_25;
  wire n1590_sum1_26;
  wire n1591_co1_26;
  wire n1592_sum1_27;
  wire n1593_co1_27;
  wire n1594_sum1_28;
  wire n1595_co1_28;
  wire n1596_sum1_29;
  wire n1597_co1_29;
  wire n1598_sum1_30;
  wire n1599_co1_30;
  wire n1600_sum1_31;
  wire n1601_co1_31;
  wire n1602_sum1_32;
  wire n1603_co1_32;
  wire n1604_sum1_33;
  wire n1605_co1_33;
  wire n1606_sum1_34;
  wire n1607_co1_34;
  wire n1608_sum1_35;
  wire n1609_co1_35;
  wire n1610_sum1_36;
  wire n1611_co1_36;
  wire n1612_sum1_37;
  wire n1613_co1_37;
  wire n1614_sum1_38;
  wire n1615_co1_38;
  wire n1616_sum1_39;
  wire n1617_co1_39;
  wire n1618_sum1_40;
  wire n1619_co1_40;
  wire n1620_sum1_41;
  wire n1621_co1_41;
  wire n1622_sum1_42;
  wire n1623_co1_42;
  wire n1624_sum1_43;
  wire n1625_co1_43;
  wire n1626_sum1_44;
  wire n1627_co1_44;
  wire n1628_sum1_45;
  wire n1629_co1_45;
  wire n1630_sum1_46;
  wire n1631_co1_46;
  wire n1632_sum1_47;
  wire n1633_co1_47;
  wire n1634_sum1_48;
  wire n1635_co1_48;
  wire n1636_sum1_49;
  wire n1637_co1_49;
  wire n1638_sum1_50;
  wire n1639_co1_50;
  wire n1640_sum1_51;
  wire n1641_co1_51;
  wire n1642_sum1_52;
  wire n1643_co1_52;
  wire n1753_sum2_2;
  wire n1754_co2_2;
  wire n1755_sum2_3;
  wire n1756_co2_3;
  wire n1757_sum2_4;
  wire n1758_co2_4;
  wire n1759_sum2_5;
  wire n1760_co2_5;
  wire n1761_sum2_6;
  wire n1762_co2_6;
  wire n1763_sum2_7;
  wire n1764_co2_7;
  wire n1765_sum2_8;
  wire n1766_co2_8;
  wire n1767_sum2_9;
  wire n1768_co2_9;
  wire n1769_sum2_10;
  wire n1770_co2_10;
  wire n1771_sum2_11;
  wire n1772_co2_11;
  wire n1773_sum2_12;
  wire n1774_co2_12;
  wire n1775_sum2_13;
  wire n1776_co2_13;
  wire n1777_sum2_14;
  wire n1778_co2_14;
  wire n1779_sum2_15;
  wire n1780_co2_15;
  wire n1781_sum2_16;
  wire n1782_co2_16;
  wire n1783_sum2_17;
  wire n1784_co2_17;
  wire n1785_sum2_18;
  wire n1786_co2_18;
  wire n1787_sum2_19;
  wire n1788_co2_19;
  wire n1789_sum2_20;
  wire n1790_co2_20;
  wire n1791_sum2_21;
  wire n1792_co2_21;
  wire n1793_sum2_22;
  wire n1794_co2_22;
  wire n1795_sum2_23;
  wire n1796_co2_23;
  wire n1797_sum2_24;
  wire n1798_co2_24;
  wire n1799_sum2_25;
  wire n1800_co2_25;
  wire n1801_sum2_26;
  wire n1802_co2_26;
  wire n1803_sum2_27;
  wire n1804_co2_27;
  wire n1805_sum2_28;
  wire n1806_co2_28;
  wire n1807_sum2_29;
  wire n1808_co2_29;
  wire n1809_sum2_30;
  wire n1810_co2_30;
  wire n1811_sum2_31;
  wire n1812_co2_31;
  wire n1813_sum2_32;
  wire n1814_co2_32;
  wire n1815_sum2_33;
  wire n1816_co2_33;
  wire n1817_sum2_34;
  wire n1818_co2_34;
  wire n1819_sum2_35;
  wire n1820_co2_35;
  wire n1821_sum2_36;
  wire n1822_co2_36;
  wire n1823_sum2_37;
  wire n1824_co2_37;
  wire n1825_sum2_38;
  wire n1826_co2_38;
  wire n1827_sum2_39;
  wire n1828_co2_39;
  wire n1829_sum2_40;
  wire n1830_co2_40;
  wire n1831_sum2_41;
  wire n1832_co2_41;
  wire n1833_sum2_42;
  wire n1834_co2_42;
  wire n1835_sum2_43;
  wire n1836_co2_43;
  wire n1837_sum2_44;
  wire n1838_co2_44;
  wire n1839_sum2_45;
  wire n1840_co2_45;
  wire n1841_sum2_46;
  wire n1842_co2_46;
  wire n1843_sum2_47;
  wire n1844_co2_47;
  wire n1845_sum2_48;
  wire n1846_co2_48;
  wire n1847_sum2_49;
  wire n1848_co2_49;
  wire n1849_sum2_50;
  wire n1850_co2_50;
  wire n1851_sum2_51;
  wire n1852_co2_51;
  wire n1853_sum2_52;
  wire n1854_co2_52;
  wire n1855_sum2_53;
  wire n1856_co2_53;
  wire n1857_sum2_54;
  wire n1858_co2_54;
  wire n1859_sum2_55;
  wire n1860_co2_55;
  (* RLOC = "X9Y13", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[0]), .I1(b[5]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y13", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u1 (.O6(n3_R1x2_0), .O5(n4_R1x2_1),
    .I0(a[0]), .I1(b[26]), .I2(b[27]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u2 (.O6(n5_R1x2_0), .O5(n6_R1x2_1),
    .I0(a[6]), .I1(b[9]), .I2(b[10]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u3 (.O6(n7_R1x2_0), .O5(n8_R1x2_1),
    .I0(a[9]), .I1(b[14]), .I2(b[15]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u4 (.O6(n9_R1x2_0), .O5(n10_R1x2_1),
    .I0(a[12]), .I1(b[5]), .I2(b[6]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u5 (.O6(n11_R1x2_0), .O5(n12_R1x2_1),
    .I0(a[19]), .I1(b[16]), .I2(b[17]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u6 (.O6(n13_R1x2_0), .O5(n14_R1x2_1),
    .I0(a[23]), .I1(b[4]), .I2(b[5]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u7 (.O6(n15_R1x2_0), .O5(n16_R1x2_1),
    .I0(a[25]), .I1(b[21]), .I2(b[22]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u8 (.O6(n17_R1x2_0), .O5(n18_R1x2_1),
    .I0(a[26]), .I1(b[17]), .I2(b[18]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u9 (.O6(n19_R1x2_0), .O5(n20_R1x2_1),
    .I0(a[27]), .I1(b[6]), .I2(b[7]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u10 (.O6(n21_R1x2_0), .O5(n22_R1x2_1),
    .I0(a[27]), .I1(b[16]), .I2(b[17]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u11 (.O6(n23_R2x1_0), .O5(n24_R2x1_1),
    .I0(a[2]), .I1(a[3]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u12 (.O6(n25_R2x1_0), .O5(n26_R2x1_1),
    .I0(a[10]), .I1(a[11]), .I2(b[19]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u13 (.O6(n27_R2x1_0), .O5(n28_R2x1_1),
    .I0(a[16]), .I1(a[17]), .I2(b[17]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u14 (.O6(n29_R2x1_0), .O5(n30_R2x1_1),
    .I0(a[17]), .I1(a[18]), .I2(b[26]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u15 (.O6(n31_R2x3_0), .O5(n32_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u16 (.O6(n33_R2x3_2), .O5(n34_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(b[2]), .I5(1'b1));
  (* RLOC = "X10Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u17 (.O(n35_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u18 (.O6(n36_R2x3_0), .O5(n37_R2x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u19 (.O6(n38_R2x3_2), .O5(n39_R2x3_3),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(b[9]), .I5(1'b1));
  (* RLOC = "X10Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u20 (.O(n40_R2x3_4),
    .I0(a[8]), .I1(a[9]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u21 (.O6(n41_R2x3_0), .O5(n42_R2x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u22 (.O6(n43_R2x3_2), .O5(n44_R2x3_3),
    .I0(a[12]), .I1(a[13]), .I2(b[7]), .I3(b[8]), .I4(b[9]), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u23 (.O(n45_R2x3_4),
    .I0(a[12]), .I1(a[13]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u24 (.O6(n46_R2x3_0), .O5(n47_R2x3_1),
    .I0(a[18]), .I1(a[19]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u25 (.O6(n48_R2x3_2), .O5(n49_R2x3_3),
    .I0(a[18]), .I1(a[19]), .I2(b[2]), .I3(b[3]), .I4(b[4]), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u26 (.O(n50_R2x3_4),
    .I0(a[18]), .I1(a[19]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u27 (.O6(n51_R3x2_0), .O5(n52_R3x2_1),
    .I0(a[23]), .I1(a[24]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u28 (.O6(n53_R3x2_2), .O5(n54_R3x2_3),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[6]), .I4(b[7]), .I5(1'b1));
  (* RLOC = "X10Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u29 (.O(n55_R3x2_4),
    .I0(a[24]), .I1(a[25]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u30 (.O6(n56_R3x2_0), .O5(n57_R3x2_1),
    .I0(a[24]), .I1(a[25]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u31 (.O6(n58_R3x2_2), .O5(n59_R3x2_3),
    .I0(a[24]), .I1(a[25]), .I2(a[26]), .I3(b[11]), .I4(b[12]), .I5(1'b1));
  (* RLOC = "X10Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h8000800080008000)) u32 (.O(n60_R3x2_4),
    .I0(a[25]), .I1(a[26]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X10Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u33 (.O6(n61_R3x3_0), .O5(n62_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[17]), .I3(b[18]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u34 (.O(n63_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X11Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u35 (.O(n64_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X11Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u36 (.O(n65_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X11Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u37 (.O(n66_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X11Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u38 (.O6(n67_R3x3_0), .O5(n68_R3x3_1),
    .I0(a[1]), .I1(a[2]), .I2(b[25]), .I3(b[26]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u39 (.O(n69_R3x3_2),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[25]), .I4(b[26]), .I5(b[27]));
  (* RLOC = "X11Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u40 (.O(n70_R3x3_3),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[25]), .I4(b[26]), .I5(b[27]));
  (* RLOC = "X11Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u41 (.O(n71_R3x3_4),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[25]), .I4(b[26]), .I5(b[27]));
  (* RLOC = "X11Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u42 (.O(n72_R3x3_5),
    .I0(a[1]), .I1(a[2]), .I2(a[3]), .I3(b[25]), .I4(b[26]), .I5(b[27]));
  (* RLOC = "X11Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u43 (.O6(n73_R3x3_0), .O5(n74_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u44 (.O(n75_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u45 (.O(n76_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u46 (.O(n77_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u47 (.O(n78_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u48 (.O6(n79_R3x3_0), .O5(n80_R3x3_1),
    .I0(a[4]), .I1(a[5]), .I2(b[23]), .I3(b[24]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u49 (.O(n81_R3x3_2),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[23]), .I4(b[24]), .I5(b[25]));
  (* RLOC = "X11Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u50 (.O(n82_R3x3_3),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[23]), .I4(b[24]), .I5(b[25]));
  (* RLOC = "X11Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u51 (.O(n83_R3x3_4),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[23]), .I4(b[24]), .I5(b[25]));
  (* RLOC = "X11Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u52 (.O(n84_R3x3_5),
    .I0(a[4]), .I1(a[5]), .I2(a[6]), .I3(b[23]), .I4(b[24]), .I5(b[25]));
  (* RLOC = "X11Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u53 (.O6(n85_R3x3_0), .O5(n86_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u54 (.O(n87_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u55 (.O(n88_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u56 (.O(n89_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u57 (.O(n90_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X11Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u58 (.O6(n91_R3x3_0), .O5(n92_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u59 (.O(n93_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X11Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u60 (.O(n94_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X11Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u61 (.O(n95_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X11Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u62 (.O(n96_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X11Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u63 (.O6(n97_R3x3_0), .O5(n98_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X11Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u64 (.O(n99_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X11Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u65 (.O(n100_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X12Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u66 (.O(n101_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X12Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u67 (.O(n102_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X12Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u68 (.O6(n103_R3x3_0), .O5(n104_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[17]), .I3(b[18]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u69 (.O(n105_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X12Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u70 (.O(n106_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X12Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u71 (.O(n107_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X12Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u72 (.O(n108_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[17]), .I4(b[18]), .I5(b[19]));
  (* RLOC = "X12Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u73 (.O6(n109_R3x3_0), .O5(n110_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[20]), .I3(b[21]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u74 (.O(n111_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X12Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u75 (.O(n112_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X12Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u76 (.O(n113_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X12Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u77 (.O(n114_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[20]), .I4(b[21]), .I5(b[22]));
  (* RLOC = "X12Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u78 (.O6(n115_R3x3_0), .O5(n116_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[11]), .I3(b[12]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u79 (.O(n117_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X12Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u80 (.O(n118_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X12Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u81 (.O(n119_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X12Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u82 (.O(n120_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[11]), .I4(b[12]), .I5(b[13]));
  (* RLOC = "X12Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u83 (.O6(n121_R3x3_0), .O5(n122_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[16]), .I3(b[17]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u84 (.O(n123_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X12Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u85 (.O(n124_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X12Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u86 (.O(n125_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X12Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u87 (.O(n126_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X12Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u88 (.O6(n127_R3x3_0), .O5(n128_R3x3_1),
    .I0(a[11]), .I1(a[12]), .I2(b[22]), .I3(b[23]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u89 (.O(n129_R3x3_2),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[22]), .I4(b[23]), .I5(b[24]));
  (* RLOC = "X12Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u90 (.O(n130_R3x3_3),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[22]), .I4(b[23]), .I5(b[24]));
  (* RLOC = "X12Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u91 (.O(n131_R3x3_4),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[22]), .I4(b[23]), .I5(b[24]));
  (* RLOC = "X12Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u92 (.O(n132_R3x3_5),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[22]), .I4(b[23]), .I5(b[24]));
  (* RLOC = "X12Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u93 (.O6(n133_R3x3_0), .O5(n134_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X12Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u94 (.O(n135_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X12Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u95 (.O(n136_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X12Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u96 (.O(n137_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X12Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u97 (.O(n138_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X13Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u98 (.O6(n139_R3x3_0), .O5(n140_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[16]), .I3(b[17]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u99 (.O(n141_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X13Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u100 (.O(n142_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X13Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u101 (.O(n143_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X13Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u102 (.O(n144_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[16]), .I4(b[17]), .I5(b[18]));
  (* RLOC = "X13Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u103 (.O6(n145_R3x3_0), .O5(n146_R3x3_1),
    .I0(a[13]), .I1(a[14]), .I2(b[19]), .I3(b[20]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u104 (.O(n147_R3x3_2),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X13Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u105 (.O(n148_R3x3_3),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X13Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u106 (.O(n149_R3x3_4),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X13Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u107 (.O(n150_R3x3_5),
    .I0(a[13]), .I1(a[14]), .I2(a[15]), .I3(b[19]), .I4(b[20]), .I5(b[21]));
  (* RLOC = "X13Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u108 (.O6(n151_R3x3_0), .O5(n152_R3x3_1),
    .I0(a[14]), .I1(a[15]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u109 (.O(n153_R3x3_2),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u110 (.O(n154_R3x3_3),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u111 (.O(n155_R3x3_4),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u112 (.O(n156_R3x3_5),
    .I0(a[14]), .I1(a[15]), .I2(a[16]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u113 (.O6(n157_R3x3_0), .O5(n158_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u114 (.O(n159_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u115 (.O(n160_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u116 (.O(n161_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u117 (.O(n162_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X13Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u118 (.O6(n163_R3x3_0), .O5(n164_R3x3_1),
    .I0(a[17]), .I1(a[18]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u119 (.O(n165_R3x3_2),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X13Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u120 (.O(n166_R3x3_3),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X13Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u121 (.O(n167_R3x3_4),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X13Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u122 (.O(n168_R3x3_5),
    .I0(a[17]), .I1(a[18]), .I2(a[19]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X13Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u123 (.O6(n169_R3x3_0), .O5(n170_R3x3_1),
    .I0(a[20]), .I1(a[21]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u124 (.O(n171_R3x3_2),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X13Y6", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u125 (.O(n172_R3x3_3),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X13Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u126 (.O(n173_R3x3_4),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X13Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u127 (.O(n174_R3x3_5),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X13Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u128 (.O6(n175_R3x3_0), .O5(n176_R3x3_1),
    .I0(a[20]), .I1(a[21]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X13Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u129 (.O(n177_R3x3_2),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X14Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u130 (.O(n178_R3x3_3),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X14Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u131 (.O(n179_R3x3_4),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X14Y0", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u132 (.O(n180_R3x3_5),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X14Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u133 (.O6(n181_R3x3_0), .O5(n182_R3x3_1),
    .I0(a[20]), .I1(a[21]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u134 (.O(n183_R3x3_2),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X14Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u135 (.O(n184_R3x3_3),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X14Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u136 (.O(n185_R3x3_4),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X14Y1", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u137 (.O(n186_R3x3_5),
    .I0(a[20]), .I1(a[21]), .I2(a[22]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X14Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u138 (.O6(n187_R3x3_0), .O5(n188_R3x3_1),
    .I0(a[22]), .I1(a[23]), .I2(b[14]), .I3(b[15]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u139 (.O(n189_R3x3_2),
    .I0(a[22]), .I1(a[23]), .I2(a[24]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X14Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u140 (.O(n190_R3x3_3),
    .I0(a[22]), .I1(a[23]), .I2(a[24]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X14Y2", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u141 (.O(n191_R3x3_4),
    .I0(a[22]), .I1(a[23]), .I2(a[24]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X14Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u142 (.O(n192_R3x3_5),
    .I0(a[22]), .I1(a[23]), .I2(a[24]), .I3(b[14]), .I4(b[15]), .I5(b[16]));
  (* RLOC = "X14Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u143 (.O6(n193_R3x3_0), .O5(n194_R3x3_1),
    .I0(a[23]), .I1(a[24]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u144 (.O(n195_R3x3_2),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X14Y3", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u145 (.O(n196_R3x3_3),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X14Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u146 (.O(n197_R3x3_4),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X14Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u147 (.O(n198_R3x3_5),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X14Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u148 (.O6(n199_R3x3_0), .O5(n200_R3x3_1),
    .I0(a[23]), .I1(a[24]), .I2(b[8]), .I3(b[9]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y4", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u149 (.O(n201_R3x3_2),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X14Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u150 (.O(n202_R3x3_3),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X14Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'h983870F0C0000000)) u151 (.O(n203_R3x3_4),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X14Y5", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hE0C0800000000000)) u152 (.O(n204_R3x3_5),
    .I0(a[23]), .I1(a[24]), .I2(a[25]), .I3(b[8]), .I4(b[9]), .I5(b[10]));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u153 (.O6(n205_ch0_12_p), .O5(n206_ch0_12_m),
    .I0(a[0]), .I1(b[12]), .I2(a[1]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u154 (.O6(n207_ch0_13_p), .O5(n208_ch0_13_m),
    .I0(a[0]), .I1(b[13]), .I2(a[1]), .I3(b[12]), .I4(n206_ch0_12_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u155 (.O6(n209_ch0_14_p), .O5(n210_ch0_14_m),
    .I0(a[0]), .I1(b[14]), .I2(a[1]), .I3(b[13]), .I4(n208_ch0_13_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u156 (.O6(n211_ch0_15_p), .O5(n212_ch0_15_m),
    .I0(a[0]), .I1(b[15]), .I2(a[1]), .I3(b[14]), .I4(n210_ch0_14_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u157 (.O6(n213_ch0_16_p), .O5(n214_ch0_16_m),
    .I0(a[0]), .I1(b[16]), .I2(a[1]), .I3(b[15]), .I4(n212_ch0_15_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u158 (.O6(n215_ch0_17_p), .O5(n216_ch0_17_m),
    .I0(a[1]), .I1(b[16]), .I2(a[2]), .I3(b[15]), .I4(n214_ch0_16_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u159 (.O6(n217_ch0_18_p), .O5(n218_ch0_18_m),
    .I0(a[2]), .I1(b[16]), .I2(a[3]), .I3(b[15]), .I4(n216_ch0_17_m), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u160 (.O6(n219_ch0_19_p), .O5(n220_ch0_19_m),
    .I0(a[3]), .I1(b[16]), .I2(a[4]), .I3(b[15]), .I4(n218_ch0_18_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u161 (.O6(n221_ch0_20_p), .O5(n222_ch0_20_m),
    .I0(a[0]), .I1(b[20]), .I2(a[3]), .I3(b[17]), .I4(n220_ch0_19_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u162 (.O6(n223_ch0_21_p), .O5(n224_ch0_21_m),
    .I0(a[0]), .I1(b[21]), .I2(a[1]), .I3(b[20]), .I4(n222_ch0_20_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u163 (.O6(n225_ch0_22_p), .O5(n226_ch0_22_m),
    .I0(a[0]), .I1(b[22]), .I2(a[1]), .I3(b[21]), .I4(n224_ch0_21_m), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u164 (.O6(n227_ch0_23_p), .O5(n228_ch0_23_m),
    .I0(a[0]), .I1(b[23]), .I2(a[1]), .I3(b[22]), .I4(n226_ch0_22_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u165 (.O6(n229_ch0_24_p), .O5(n230_ch0_24_m),
    .I0(a[0]), .I1(b[24]), .I2(a[1]), .I3(b[23]), .I4(n228_ch0_23_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u166 (.O6(n231_ch0_25_p), .O5(n232_ch0_25_m),
    .I0(a[0]), .I1(b[25]), .I2(a[1]), .I3(b[24]), .I4(n230_ch0_24_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u167 (.O6(n233_ch0_26_p), .O5(n234_ch0_26_m),
    .I0(a[2]), .I1(b[24]), .I2(n3_R1x2_0), .I3(n67_R3x3_0), .I4(n232_ch0_25_m), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u168 (.O6(n235_ch0_27_p), .O5(n236_ch0_27_m),
    .I0(a[3]), .I1(b[24]), .I2(n4_R1x2_1), .I3(n13_R1x2_0), .I4(n234_ch0_26_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u169 (.O6(n237_ch0_28_p), .O5(n238_ch0_28_m),
    .I0(a[9]), .I1(b[19]), .I2(n14_R1x2_1), .I3(n69_R3x3_2), .I4(n236_ch0_27_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u170 (.O6(n239_ch0_29_p), .O5(n240_ch0_29_m),
    .I0(a[12]), .I1(b[17]), .I2(n25_R2x1_0), .I3(n51_R3x2_0), .I4(n238_ch0_28_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u171 (.O6(n241_ch0_30_p), .O5(n242_ch0_30_m),
    .I0(a[4]), .I1(b[26]), .I2(n26_R2x1_1), .I3(n52_R3x2_1), .I4(n240_ch0_29_m), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u172 (.O6(n243_ch0_31_p), .O5(n244_ch0_31_m),
    .I0(a[4]), .I1(b[27]), .I2(a[5]), .I3(b[26]), .I4(n242_ch0_30_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u173 (.O6(n245_ch0_32_p), .O5(n246_ch0_32_m),
    .I0(a[5]), .I1(b[27]), .I2(a[6]), .I3(b[26]), .I4(n244_ch0_31_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u174 (.O6(n247_ch0_33_p), .O5(n248_ch0_33_m),
    .I0(a[6]), .I1(b[27]), .I2(a[7]), .I3(b[26]), .I4(n246_ch0_32_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u175 (.O6(n249_ch0_34_p), .O5(n250_ch0_34_m),
    .I0(a[7]), .I1(b[27]), .I2(a[8]), .I3(b[26]), .I4(n248_ch0_33_m), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u176 (.O6(n251_ch0_35_p), .O5(n252_ch0_35_m),
    .I0(a[8]), .I1(b[27]), .I2(a[9]), .I3(b[26]), .I4(n250_ch0_34_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u177 (.O6(n253_ch0_36_p), .O5(n254_ch0_36_m),
    .I0(a[9]), .I1(b[27]), .I2(a[10]), .I3(b[26]), .I4(n252_ch0_35_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u178 (.O6(n255_ch0_37_p), .O5(n256_ch0_37_m),
    .I0(a[10]), .I1(b[27]), .I2(a[11]), .I3(b[26]), .I4(n254_ch0_36_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u179 (.O6(n257_ch0_38_p), .O5(n258_ch0_38_m),
    .I0(a[11]), .I1(b[27]), .I2(a[12]), .I3(b[26]), .I4(n256_ch0_37_m), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u180 (.O6(n259_ch0_39_p), .O5(n260_ch0_39_m),
    .I0(a[12]), .I1(b[27]), .I2(a[13]), .I3(b[26]), .I4(n258_ch0_38_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u181 (.O6(n261_ch0_40_p), .O5(n262_ch0_40_m),
    .I0(a[13]), .I1(b[27]), .I2(a[14]), .I3(b[26]), .I4(n260_ch0_39_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u182 (.O6(n263_ch0_41_p), .O5(n264_ch0_41_m),
    .I0(a[14]), .I1(b[27]), .I2(a[15]), .I3(b[26]), .I4(n262_ch0_40_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u183 (.O6(n265_ch0_42_p), .O5(n266_ch0_42_m),
    .I0(a[15]), .I1(b[27]), .I2(a[16]), .I3(b[26]), .I4(n264_ch0_41_m), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u184 (.O(n267_ch0_43_p),
    .I0(n266_ch0_42_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u185 (.O6(n332_ch0_13_p), .O5(n333_ch0_13_m),
    .I0(a[2]), .I1(b[11]), .I2(a[3]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u186 (.O6(n334_ch0_14_p), .O5(n335_ch0_14_m),
    .I0(a[2]), .I1(b[12]), .I2(a[3]), .I3(b[11]), .I4(n333_ch0_13_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u187 (.O6(n336_ch0_15_p), .O5(n337_ch0_15_m),
    .I0(a[2]), .I1(b[13]), .I2(a[3]), .I3(b[12]), .I4(n335_ch0_14_m), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u188 (.O6(n338_ch0_16_p), .O5(n339_ch0_16_m),
    .I0(a[2]), .I1(b[14]), .I2(a[3]), .I3(b[13]), .I4(n337_ch0_15_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u189 (.O6(n340_ch0_17_p), .O5(n341_ch0_17_m),
    .I0(a[3]), .I1(b[14]), .I2(a[4]), .I3(b[13]), .I4(n339_ch0_16_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u190 (.O6(n342_ch0_18_p), .O5(n343_ch0_18_m),
    .I0(a[4]), .I1(b[14]), .I2(a[5]), .I3(b[13]), .I4(n341_ch0_17_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u191 (.O6(n344_ch0_19_p), .O5(n345_ch0_19_m),
    .I0(a[5]), .I1(b[14]), .I2(a[9]), .I3(b[10]), .I4(n343_ch0_18_m), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u192 (.O6(n346_ch0_20_p), .O5(n347_ch0_20_m),
    .I0(a[4]), .I1(b[16]), .I2(a[5]), .I3(b[15]), .I4(n345_ch0_19_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u193 (.O6(n348_ch0_21_p), .O5(n349_ch0_21_m),
    .I0(a[3]), .I1(b[18]), .I2(a[4]), .I3(b[17]), .I4(n347_ch0_20_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u194 (.O6(n350_ch0_22_p), .O5(n351_ch0_22_m),
    .I0(a[3]), .I1(b[19]), .I2(a[4]), .I3(b[18]), .I4(n349_ch0_21_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u195 (.O6(n352_ch0_23_p), .O5(n353_ch0_23_m),
    .I0(a[4]), .I1(b[19]), .I2(n7_R1x2_0), .I3(n45_R2x3_4), .I4(n351_ch0_22_m), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u196 (.O6(n354_ch0_24_p), .O5(n355_ch0_24_m),
    .I0(a[5]), .I1(b[19]), .I2(n8_R1x2_1), .I3(n50_R2x3_4), .I4(n353_ch0_23_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u197 (.O6(n356_ch0_25_p), .O5(n357_ch0_25_m),
    .I0(a[2]), .I1(b[23]), .I2(n76_R3x3_3), .I3(n85_R3x3_0), .I4(n355_ch0_24_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u198 (.O6(n358_ch0_26_p), .O5(n359_ch0_26_m),
    .I0(a[3]), .I1(b[23]), .I2(n77_R3x3_4), .I3(n86_R3x3_1), .I4(n357_ch0_25_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u199 (.O6(n360_ch0_27_p), .O5(n361_ch0_27_m),
    .I0(a[12]), .I1(b[15]), .I2(n68_R3x3_1), .I3(n78_R3x3_5), .I4(n359_ch0_26_m), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u200 (.O6(n362_ch0_28_p), .O5(n363_ch0_28_m),
    .I0(a[12]), .I1(b[16]), .I2(n80_R3x3_1), .I3(n88_R3x3_3), .I4(n361_ch0_27_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u201 (.O6(n364_ch0_29_p), .O5(n365_ch0_29_m),
    .I0(a[14]), .I1(b[15]), .I2(n70_R3x3_3), .I3(n81_R3x3_2), .I4(n363_ch0_28_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u202 (.O6(n366_ch0_30_p), .O5(n367_ch0_30_m),
    .I0(a[7]), .I1(b[23]), .I2(n71_R3x3_4), .I3(n82_R3x3_3), .I4(n365_ch0_29_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u203 (.O6(n368_ch0_31_p), .O5(n369_ch0_31_m),
    .I0(a[7]), .I1(b[24]), .I2(n53_R3x2_2), .I3(n72_R3x3_5), .I4(n367_ch0_30_m), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u204 (.O6(n370_ch0_32_p), .O5(n371_ch0_32_m),
    .I0(a[7]), .I1(b[25]), .I2(a[8]), .I3(b[24]), .I4(n369_ch0_31_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u205 (.O6(n372_ch0_33_p), .O5(n373_ch0_33_m),
    .I0(a[8]), .I1(b[25]), .I2(n19_R1x2_0), .I3(n27_R2x1_0), .I4(n371_ch0_32_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u206 (.O6(n374_ch0_34_p), .O5(n375_ch0_34_m),
    .I0(a[9]), .I1(b[25]), .I2(a[10]), .I3(b[24]), .I4(n373_ch0_33_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u207 (.O6(n376_ch0_35_p), .O5(n377_ch0_35_m),
    .I0(a[10]), .I1(b[25]), .I2(a[16]), .I3(b[19]), .I4(n375_ch0_34_m), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u208 (.O6(n378_ch0_36_p), .O5(n379_ch0_36_m),
    .I0(a[11]), .I1(b[25]), .I2(a[14]), .I3(b[22]), .I4(n377_ch0_35_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u209 (.O6(n380_ch0_37_p), .O5(n381_ch0_37_m),
    .I0(a[12]), .I1(b[25]), .I2(a[14]), .I3(b[23]), .I4(n379_ch0_36_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u210 (.O6(n382_ch0_38_p), .O5(n383_ch0_38_m),
    .I0(a[13]), .I1(b[25]), .I2(a[14]), .I3(b[24]), .I4(n381_ch0_37_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u211 (.O6(n384_ch0_39_p), .O5(n385_ch0_39_m),
    .I0(a[14]), .I1(b[25]), .I2(a[15]), .I3(b[24]), .I4(n383_ch0_38_m), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u212 (.O6(n386_ch0_40_p), .O5(n387_ch0_40_m),
    .I0(a[15]), .I1(b[25]), .I2(a[16]), .I3(b[24]), .I4(n385_ch0_39_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u213 (.O6(n388_ch0_41_p), .O5(n389_ch0_41_m),
    .I0(a[16]), .I1(b[25]), .I2(a[17]), .I3(b[24]), .I4(n387_ch0_40_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u214 (.O6(n390_ch0_42_p), .O5(n391_ch0_42_m),
    .I0(a[17]), .I1(b[25]), .I2(a[18]), .I3(b[24]), .I4(n389_ch0_41_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u215 (.O6(n392_ch0_43_p), .O5(n393_ch0_43_m),
    .I0(a[16]), .I1(b[27]), .I2(a[18]), .I3(b[25]), .I4(n391_ch0_42_m), .I5(1'b1));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u216 (.O(n394_ch0_44_p),
    .I0(n393_ch0_43_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u217 (.O6(n459_ch0_7_p), .O5(n460_ch0_7_m),
    .I0(a[0]), .I1(b[7]), .I2(a[1]), .I3(b[6]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u218 (.O6(n461_ch0_8_p), .O5(n462_ch0_8_m),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(n460_ch0_7_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u219 (.O6(n463_ch0_9_p), .O5(n464_ch0_9_m),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n462_ch0_8_m), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u220 (.O6(n465_ch0_10_p), .O5(n466_ch0_10_m),
    .I0(a[0]), .I1(b[10]), .I2(a[1]), .I3(b[9]), .I4(n464_ch0_9_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u221 (.O6(n467_ch0_11_p), .O5(n468_ch0_11_m),
    .I0(a[0]), .I1(b[11]), .I2(a[1]), .I3(b[10]), .I4(n466_ch0_10_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u222 (.O6(n469_ch0_12_p), .O5(n470_ch0_12_m),
    .I0(a[2]), .I1(b[10]), .I2(a[3]), .I3(b[9]), .I4(n468_ch0_11_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u223 (.O6(n471_ch0_13_p), .O5(n472_ch0_13_m),
    .I0(a[4]), .I1(b[9]), .I2(a[5]), .I3(b[8]), .I4(n470_ch0_12_m), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u224 (.O6(n473_ch0_14_p), .O5(n474_ch0_14_m),
    .I0(a[4]), .I1(b[10]), .I2(a[5]), .I3(b[9]), .I4(n472_ch0_13_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u225 (.O6(n475_ch0_15_p), .O5(n476_ch0_15_m),
    .I0(a[4]), .I1(b[11]), .I2(a[5]), .I3(b[10]), .I4(n474_ch0_14_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u226 (.O6(n477_ch0_16_p), .O5(n478_ch0_16_m),
    .I0(a[4]), .I1(b[12]), .I2(a[5]), .I3(b[11]), .I4(n476_ch0_15_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u227 (.O6(n479_ch0_17_p), .O5(n480_ch0_17_m),
    .I0(a[5]), .I1(b[12]), .I2(a[7]), .I3(b[10]), .I4(n478_ch0_16_m), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u228 (.O6(n481_ch0_18_p), .O5(n482_ch0_18_m),
    .I0(a[8]), .I1(b[10]), .I2(a[10]), .I3(b[8]), .I4(n480_ch0_17_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u229 (.O6(n483_ch0_19_p), .O5(n484_ch0_19_m),
    .I0(a[10]), .I1(b[9]), .I2(a[11]), .I3(b[8]), .I4(n482_ch0_18_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u230 (.O6(n485_ch0_20_p), .O5(n486_ch0_20_m),
    .I0(a[10]), .I1(b[10]), .I2(a[11]), .I3(b[9]), .I4(n484_ch0_19_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u231 (.O6(n487_ch0_21_p), .O5(n488_ch0_21_m),
    .I0(a[5]), .I1(b[16]), .I2(n43_R2x3_2), .I3(n47_R2x3_1), .I4(n486_ch0_20_m), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u232 (.O6(n489_ch0_22_p), .O5(n490_ch0_22_m),
    .I0(a[5]), .I1(b[17]), .I2(n44_R2x3_3), .I3(n48_R2x3_2), .I4(n488_ch0_21_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u233 (.O6(n491_ch0_23_p), .O5(n492_ch0_23_m),
    .I0(a[5]), .I1(b[18]), .I2(n49_R2x3_3), .I3(n74_R3x3_1), .I4(n490_ch0_22_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u234 (.O6(n493_ch0_24_p), .O5(n494_ch0_24_m),
    .I0(a[10]), .I1(b[14]), .I2(n75_R3x3_2), .I3(n101_R3x3_4), .I4(n492_ch0_23_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u235 (.O6(n495_ch0_25_p), .O5(n496_ch0_25_m),
    .I0(a[10]), .I1(b[15]), .I2(n102_R3x3_5), .I3(n105_R3x3_2), .I4(n494_ch0_24_m), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u236 (.O6(n497_ch0_26_p), .O5(n498_ch0_26_m),
    .I0(a[11]), .I1(b[15]), .I2(n106_R3x3_3), .I3(n122_R3x3_1), .I4(n496_ch0_25_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u237 (.O6(n499_ch0_27_p), .O5(n500_ch0_27_m),
    .I0(a[15]), .I1(b[12]), .I2(n79_R3x3_0), .I3(n87_R3x3_2), .I4(n498_ch0_26_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u238 (.O6(n501_ch0_28_p), .O5(n502_ch0_28_m),
    .I0(a[13]), .I1(b[15]), .I2(n108_R3x3_5), .I3(n109_R3x3_0), .I4(n500_ch0_27_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u239 (.O6(n503_ch0_29_p), .O5(n504_ch0_29_m),
    .I0(a[15]), .I1(b[14]), .I2(n89_R3x3_4), .I3(n110_R3x3_1), .I4(n502_ch0_28_m), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u240 (.O6(n505_ch0_30_p), .O5(n506_ch0_30_m),
    .I0(a[12]), .I1(b[18]), .I2(n90_R3x3_5), .I3(n111_R3x3_2), .I4(n504_ch0_29_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u241 (.O6(n507_ch0_31_p), .O5(n508_ch0_31_m),
    .I0(a[8]), .I1(b[23]), .I2(n83_R3x3_4), .I3(n112_R3x3_3), .I4(n506_ch0_30_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u242 (.O6(n509_ch0_32_p), .O5(n510_ch0_32_m),
    .I0(a[9]), .I1(b[23]), .I2(n54_R3x2_3), .I3(n84_R3x3_5), .I4(n508_ch0_31_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u243 (.O6(n511_ch0_33_p), .O5(n512_ch0_33_m),
    .I0(a[9]), .I1(b[24]), .I2(n55_R3x2_4), .I3(n114_R3x3_5), .I4(n510_ch0_32_m), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u244 (.O6(n513_ch0_34_p), .O5(n514_ch0_34_m),
    .I0(a[16]), .I1(b[18]), .I2(n20_R1x2_1), .I3(n28_R2x1_1), .I4(n512_ch0_33_m), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u245 (.O6(n515_ch0_35_p), .O5(n516_ch0_35_m),
    .I0(a[17]), .I1(b[18]), .I2(a[18]), .I3(b[17]), .I4(n514_ch0_34_m), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u246 (.O6(n517_ch0_36_p), .O5(n518_ch0_36_m),
    .I0(a[16]), .I1(b[20]), .I2(a[17]), .I3(b[19]), .I4(n516_ch0_35_m), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u247 (.O6(n519_ch0_37_p), .O5(n520_ch0_37_m),
    .I0(a[15]), .I1(b[22]), .I2(a[16]), .I3(b[21]), .I4(n518_ch0_36_m), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u248 (.O6(n521_ch0_38_p), .O5(n522_ch0_38_m),
    .I0(a[15]), .I1(b[23]), .I2(a[16]), .I3(b[22]), .I4(n520_ch0_37_m), .I5(1'b1));
  (* RLOC = "X2Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u249 (.O6(n523_ch0_39_p), .O5(n524_ch0_39_m),
    .I0(a[16]), .I1(b[23]), .I2(a[17]), .I3(b[22]), .I4(n522_ch0_38_m), .I5(1'b1));
  (* RLOC = "X2Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u250 (.O6(n525_ch0_40_p), .O5(n526_ch0_40_m),
    .I0(a[17]), .I1(b[23]), .I2(a[18]), .I3(b[22]), .I4(n524_ch0_39_m), .I5(1'b1));
  (* RLOC = "X2Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u251 (.O6(n527_ch0_41_p), .O5(n528_ch0_41_m),
    .I0(a[18]), .I1(b[23]), .I2(a[19]), .I3(b[22]), .I4(n526_ch0_40_m), .I5(1'b1));
  (* RLOC = "X2Y8", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u252 (.O(n529_ch0_42_p),
    .I0(n528_ch0_41_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u253 (.O6(n602_ch0_8_p), .O5(n603_ch0_8_m),
    .I0(a[2]), .I1(b[6]), .I2(a[3]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u254 (.O6(n604_ch0_9_p), .O5(n605_ch0_9_m),
    .I0(a[2]), .I1(b[7]), .I2(a[3]), .I3(b[6]), .I4(n603_ch0_8_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u255 (.O6(n606_ch0_10_p), .O5(n607_ch0_10_m),
    .I0(a[2]), .I1(b[8]), .I2(a[3]), .I3(b[7]), .I4(n605_ch0_9_m), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u256 (.O6(n608_ch0_11_p), .O5(n609_ch0_11_m),
    .I0(a[2]), .I1(b[9]), .I2(a[3]), .I3(b[8]), .I4(n607_ch0_10_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u257 (.O6(n610_ch0_12_p), .O5(n611_ch0_12_m),
    .I0(a[4]), .I1(b[8]), .I2(a[5]), .I3(b[7]), .I4(n609_ch0_11_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u258 (.O6(n612_ch0_13_p), .O5(n613_ch0_13_m),
    .I0(a[6]), .I1(b[7]), .I2(a[7]), .I3(b[6]), .I4(n611_ch0_12_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u259 (.O6(n614_ch0_14_p), .O5(n615_ch0_14_m),
    .I0(a[6]), .I1(b[8]), .I2(a[7]), .I3(b[7]), .I4(n613_ch0_13_m), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u260 (.O6(n616_ch0_15_p), .O5(n617_ch0_15_m),
    .I0(a[7]), .I1(b[8]), .I2(a[9]), .I3(b[6]), .I4(n615_ch0_14_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u261 (.O6(n618_ch0_16_p), .O5(n619_ch0_16_m),
    .I0(a[7]), .I1(b[9]), .I2(a[10]), .I3(b[6]), .I4(n617_ch0_15_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u262 (.O6(n620_ch0_17_p), .O5(n621_ch0_17_m),
    .I0(a[10]), .I1(b[7]), .I2(a[11]), .I3(b[6]), .I4(n619_ch0_16_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u263 (.O6(n622_ch0_18_p), .O5(n623_ch0_18_m),
    .I0(a[11]), .I1(b[7]), .I2(a[13]), .I3(b[5]), .I4(n621_ch0_17_m), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u264 (.O6(n624_ch0_19_p), .O5(n625_ch0_19_m),
    .I0(a[13]), .I1(b[6]), .I2(a[14]), .I3(b[5]), .I4(n623_ch0_18_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u265 (.O6(n626_ch0_20_p), .O5(n627_ch0_20_m),
    .I0(a[14]), .I1(b[6]), .I2(n42_R2x3_1), .I3(n46_R2x3_0), .I4(n625_ch0_19_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u266 (.O6(n628_ch0_21_p), .O5(n629_ch0_21_m),
    .I0(a[11]), .I1(b[10]), .I2(n65_R3x3_4), .I3(n95_R3x3_4), .I4(n627_ch0_20_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u267 (.O6(n630_ch0_22_p), .O5(n631_ch0_22_m),
    .I0(a[12]), .I1(b[10]), .I2(n66_R3x3_5), .I3(n73_R3x3_0), .I4(n629_ch0_21_m), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u268 (.O6(n632_ch0_23_p), .O5(n633_ch0_23_m),
    .I0(a[12]), .I1(b[11]), .I2(n100_R3x3_3), .I3(n103_R3x3_0), .I4(n631_ch0_22_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u269 (.O6(n634_ch0_24_p), .O5(n635_ch0_24_m),
    .I0(a[13]), .I1(b[11]), .I2(n104_R3x3_1), .I3(n119_R3x3_4), .I4(n633_ch0_23_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u270 (.O6(n636_ch0_25_p), .O5(n637_ch0_25_m),
    .I0(a[11]), .I1(b[14]), .I2(n120_R3x3_5), .I3(n121_R3x3_0), .I4(n635_ch0_24_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u271 (.O6(n638_ch0_26_p), .O5(n639_ch0_26_m),
    .I0(a[18]), .I1(b[8]), .I2(n135_R3x3_2), .I3(n154_R3x3_3), .I4(n637_ch0_25_m), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u272 (.O6(n640_ch0_27_p), .O5(n641_ch0_27_m),
    .I0(a[19]), .I1(b[8]), .I2(n107_R3x3_4), .I3(n123_R3x3_2), .I4(n639_ch0_26_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u273 (.O6(n642_ch0_28_p), .O5(n643_ch0_28_m),
    .I0(a[15]), .I1(b[13]), .I2(n124_R3x3_3), .I3(n137_R3x3_4), .I4(n641_ch0_27_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u274 (.O6(n644_ch0_29_p), .O5(n645_ch0_29_m),
    .I0(a[16]), .I1(b[13]), .I2(n125_R3x3_4), .I3(n138_R3x3_5), .I4(n643_ch0_28_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u275 (.O6(n646_ch0_30_p), .O5(n647_ch0_30_m),
    .I0(a[15]), .I1(b[15]), .I2(n126_R3x3_5), .I3(n140_R3x3_1), .I4(n645_ch0_29_m), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u276 (.O6(n648_ch0_31_p), .O5(n649_ch0_31_m),
    .I0(a[11]), .I1(b[20]), .I2(n141_R3x3_2), .I3(n162_R3x3_5), .I4(n647_ch0_30_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u277 (.O6(n650_ch0_32_p), .O5(n651_ch0_32_m),
    .I0(a[11]), .I1(b[21]), .I2(n113_R3x3_4), .I3(n142_R3x3_3), .I4(n649_ch0_31_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u278 (.O6(n652_ch0_33_p), .O5(n653_ch0_33_m),
    .I0(a[10]), .I1(b[23]), .I2(n127_R3x3_0), .I3(n143_R3x3_4), .I4(n651_ch0_32_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u279 (.O6(n654_ch0_34_p), .O5(n655_ch0_34_m),
    .I0(a[18]), .I1(b[16]), .I2(n128_R3x3_1), .I3(n144_R3x3_5), .I4(n653_ch0_33_m), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u280 (.O6(n656_ch0_35_p), .O5(n657_ch0_35_m),
    .I0(a[20]), .I1(b[15]), .I2(n11_R1x2_0), .I3(n56_R3x2_0), .I4(n655_ch0_34_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u281 (.O6(n658_ch0_36_p), .O5(n659_ch0_36_m),
    .I0(a[18]), .I1(b[18]), .I2(n12_R1x2_1), .I3(n57_R3x2_1), .I4(n657_ch0_35_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u282 (.O6(n660_ch0_37_p), .O5(n661_ch0_37_m),
    .I0(a[17]), .I1(b[20]), .I2(a[18]), .I3(b[19]), .I4(n659_ch0_36_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u283 (.O6(n662_ch0_38_p), .O5(n663_ch0_38_m),
    .I0(a[17]), .I1(b[21]), .I2(a[18]), .I3(b[20]), .I4(n661_ch0_37_m), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u284 (.O6(n664_ch0_39_p), .O5(n665_ch0_39_m),
    .I0(a[18]), .I1(b[21]), .I2(a[19]), .I3(b[20]), .I4(n663_ch0_38_m), .I5(1'b1));
  (* RLOC = "X3Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u285 (.O6(n666_ch0_40_p), .O5(n667_ch0_40_m),
    .I0(a[19]), .I1(b[21]), .I2(a[20]), .I3(b[20]), .I4(n665_ch0_39_m), .I5(1'b1));
  (* RLOC = "X3Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u286 (.O6(n668_ch0_41_p), .O5(n669_ch0_41_m),
    .I0(a[20]), .I1(b[21]), .I2(a[21]), .I3(b[20]), .I4(n667_ch0_40_m), .I5(1'b1));
  (* RLOC = "X3Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u287 (.O6(n670_ch0_42_p), .O5(n671_ch0_42_m),
    .I0(a[19]), .I1(b[23]), .I2(a[20]), .I3(b[22]), .I4(n669_ch0_41_m), .I5(1'b1));
  (* RLOC = "X3Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u288 (.O6(n672_ch0_43_p), .O5(n673_ch0_43_m),
    .I0(a[19]), .I1(b[24]), .I2(a[20]), .I3(b[23]), .I4(n671_ch0_42_m), .I5(1'b1));
  (* RLOC = "X3Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u289 (.O6(n674_ch0_44_p), .O5(n675_ch0_44_m),
    .I0(a[17]), .I1(b[27]), .I2(a[19]), .I3(b[25]), .I4(n673_ch0_43_m), .I5(1'b1));
  (* RLOC = "X3Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u290 (.O6(n676_ch0_45_p), .O5(n677_ch0_45_m),
    .I0(a[18]), .I1(b[27]), .I2(a[19]), .I3(b[26]), .I4(n675_ch0_44_m), .I5(1'b1));
  (* RLOC = "X3Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u291 (.O6(n678_ch0_46_p), .O5(n679_ch0_46_m),
    .I0(a[19]), .I1(b[27]), .I2(a[20]), .I3(b[26]), .I4(n677_ch0_45_m), .I5(1'b1));
  (* RLOC = "X3Y9", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u292 (.O(n680_ch0_47_p),
    .I0(n679_ch0_46_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u293 (.O6(n761_ch0_6_p), .O5(n762_ch0_6_m),
    .I0(a[1]), .I1(b[5]), .I2(a[2]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u294 (.O6(n763_ch0_7_p), .O5(n764_ch0_7_m),
    .I0(a[2]), .I1(b[5]), .I2(a[3]), .I3(b[4]), .I4(n762_ch0_6_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u295 (.O6(n765_ch0_8_p), .O5(n766_ch0_8_m),
    .I0(a[4]), .I1(b[4]), .I2(a[5]), .I3(b[3]), .I4(n764_ch0_7_m), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u296 (.O6(n767_ch0_9_p), .O5(n768_ch0_9_m),
    .I0(a[4]), .I1(b[5]), .I2(a[5]), .I3(b[4]), .I4(n766_ch0_8_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u297 (.O6(n769_ch0_10_p), .O5(n770_ch0_10_m),
    .I0(a[4]), .I1(b[6]), .I2(a[5]), .I3(b[5]), .I4(n768_ch0_9_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u298 (.O6(n771_ch0_11_p), .O5(n772_ch0_11_m),
    .I0(a[4]), .I1(b[7]), .I2(a[5]), .I3(b[6]), .I4(n770_ch0_10_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u299 (.O6(n773_ch0_12_p), .O5(n774_ch0_12_m),
    .I0(a[6]), .I1(b[6]), .I2(a[7]), .I3(b[5]), .I4(n772_ch0_11_m), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u300 (.O6(n775_ch0_13_p), .O5(n776_ch0_13_m),
    .I0(a[8]), .I1(b[5]), .I2(a[9]), .I3(b[4]), .I4(n774_ch0_12_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u301 (.O6(n777_ch0_14_p), .O5(n778_ch0_14_m),
    .I0(a[8]), .I1(b[6]), .I2(a[9]), .I3(b[5]), .I4(n776_ch0_13_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u302 (.O6(n779_ch0_15_p), .O5(n780_ch0_15_m),
    .I0(a[10]), .I1(b[5]), .I2(a[11]), .I3(b[4]), .I4(n778_ch0_14_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u303 (.O6(n781_ch0_16_p), .O5(n782_ch0_16_m),
    .I0(a[11]), .I1(b[5]), .I2(a[12]), .I3(b[4]), .I4(n780_ch0_15_m), .I5(1'b1));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u304 (.O6(n783_ch0_17_p), .O5(n784_ch0_17_m),
    .I0(a[13]), .I1(b[4]), .I2(n9_R1x2_0), .I3(n38_R2x3_2), .I4(n782_ch0_16_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u305 (.O6(n785_ch0_18_p), .O5(n786_ch0_18_m),
    .I0(a[14]), .I1(b[4]), .I2(n10_R1x2_1), .I3(n39_R2x3_3), .I4(n784_ch0_17_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u306 (.O6(n787_ch0_19_p), .O5(n788_ch0_19_m),
    .I0(a[15]), .I1(b[4]), .I2(n40_R2x3_4), .I3(n41_R2x3_0), .I4(n786_ch0_18_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u307 (.O6(n789_ch0_20_p), .O5(n790_ch0_20_m),
    .I0(a[15]), .I1(b[5]), .I2(n64_R3x3_3), .I3(n94_R3x3_3), .I4(n788_ch0_19_m), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u308 (.O6(n791_ch0_21_p), .O5(n792_ch0_21_m),
    .I0(a[14]), .I1(b[7]), .I2(n98_R3x3_1), .I3(n116_R3x3_1), .I4(n790_ch0_20_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u309 (.O6(n793_ch0_22_p), .O5(n794_ch0_22_m),
    .I0(a[14]), .I1(b[8]), .I2(n96_R3x3_5), .I3(n99_R3x3_2), .I4(n792_ch0_21_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u310 (.O6(n795_ch0_23_p), .O5(n796_ch0_23_m),
    .I0(a[13]), .I1(b[10]), .I2(n118_R3x3_3), .I3(n151_R3x3_0), .I4(n794_ch0_22_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u311 (.O6(n797_ch0_24_p), .O5(n798_ch0_24_m),
    .I0(a[16]), .I1(b[8]), .I2(n133_R3x3_0), .I3(n152_R3x3_1), .I4(n796_ch0_23_m), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u312 (.O6(n799_ch0_25_p), .O5(n800_ch0_25_m),
    .I0(a[17]), .I1(b[8]), .I2(n134_R3x3_1), .I3(n153_R3x3_2), .I4(n798_ch0_24_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u313 (.O6(n801_ch0_26_p), .O5(n802_ch0_26_m),
    .I0(a[19]), .I1(b[7]), .I2(n157_R3x3_0), .I3(n174_R3x3_5), .I4(n800_ch0_25_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u314 (.O6(n803_ch0_27_p), .O5(n804_ch0_27_m),
    .I0(a[22]), .I1(b[5]), .I2(n136_R3x3_3), .I3(n155_R3x3_4), .I4(n802_ch0_26_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u315 (.O6(n805_ch0_28_p), .O5(n806_ch0_28_m),
    .I0(a[16]), .I1(b[12]), .I2(n156_R3x3_5), .I3(n159_R3x3_2), .I4(n804_ch0_27_m), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u316 (.O6(n807_ch0_29_p), .O5(n808_ch0_29_m),
    .I0(a[20]), .I1(b[9]), .I2(n139_R3x3_0), .I3(n160_R3x3_3), .I4(n806_ch0_28_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u317 (.O6(n809_ch0_30_p), .O5(n810_ch0_30_m),
    .I0(a[16]), .I1(b[14]), .I2(n161_R3x3_4), .I3(n164_R3x3_1), .I4(n808_ch0_29_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u318 (.O6(n811_ch0_31_p), .O5(n812_ch0_31_m),
    .I0(a[12]), .I1(b[19]), .I2(n165_R3x3_2), .I3(n180_R3x3_5), .I4(n810_ch0_30_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u319 (.O6(n813_ch0_32_p), .O5(n814_ch0_32_m),
    .I0(a[12]), .I1(b[20]), .I2(n145_R3x3_0), .I3(n166_R3x3_3), .I4(n812_ch0_31_m), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u320 (.O6(n815_ch0_33_p), .O5(n816_ch0_33_m),
    .I0(a[12]), .I1(b[21]), .I2(n146_R3x3_1), .I3(n167_R3x3_4), .I4(n814_ch0_32_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u321 (.O6(n817_ch0_34_p), .O5(n818_ch0_34_m),
    .I0(a[19]), .I1(b[15]), .I2(n147_R3x3_2), .I3(n168_R3x3_5), .I4(n816_ch0_33_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u322 (.O6(n819_ch0_35_p), .O5(n820_ch0_35_m),
    .I0(a[21]), .I1(b[14]), .I2(n129_R3x3_2), .I3(n148_R3x3_3), .I4(n818_ch0_34_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u323 (.O6(n821_ch0_36_p), .O5(n822_ch0_36_m),
    .I0(a[20]), .I1(b[16]), .I2(n130_R3x3_3), .I3(n149_R3x3_4), .I4(n820_ch0_35_m), .I5(1'b1));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u324 (.O6(n823_ch0_37_p), .O5(n824_ch0_37_m),
    .I0(a[19]), .I1(b[18]), .I2(n58_R3x2_2), .I3(n131_R3x3_4), .I4(n822_ch0_36_m), .I5(1'b1));
  (* RLOC = "X4Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u325 (.O6(n825_ch0_38_p), .O5(n826_ch0_38_m),
    .I0(a[19]), .I1(b[19]), .I2(a[20]), .I3(b[18]), .I4(n824_ch0_37_m), .I5(1'b1));
  (* RLOC = "X4Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u326 (.O6(n827_ch0_39_p), .O5(n828_ch0_39_m),
    .I0(a[20]), .I1(b[19]), .I2(a[21]), .I3(b[18]), .I4(n826_ch0_38_m), .I5(1'b1));
  (* RLOC = "X4Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u327 (.O6(n829_ch0_40_p), .O5(n830_ch0_40_m),
    .I0(a[21]), .I1(b[19]), .I2(a[22]), .I3(b[18]), .I4(n828_ch0_39_m), .I5(1'b1));
  (* RLOC = "X4Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u328 (.O6(n831_ch0_41_p), .O5(n832_ch0_41_m),
    .I0(a[22]), .I1(b[19]), .I2(a[23]), .I3(b[18]), .I4(n830_ch0_40_m), .I5(1'b1));
  (* RLOC = "X4Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u329 (.O6(n833_ch0_42_p), .O5(n834_ch0_42_m),
    .I0(a[21]), .I1(b[21]), .I2(a[22]), .I3(b[20]), .I4(n832_ch0_41_m), .I5(1'b1));
  (* RLOC = "X4Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u330 (.O6(n835_ch0_43_p), .O5(n836_ch0_43_m),
    .I0(a[21]), .I1(b[22]), .I2(n17_R1x2_0), .I3(n21_R1x2_0), .I4(n834_ch0_42_m), .I5(1'b1));
  (* RLOC = "X4Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u331 (.O6(n837_ch0_44_p), .O5(n838_ch0_44_m),
    .I0(a[20]), .I1(b[24]), .I2(a[21]), .I3(b[23]), .I4(n836_ch0_43_m), .I5(1'b1));
  (* RLOC = "X4Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u332 (.O6(n839_ch0_45_p), .O5(n840_ch0_45_m),
    .I0(a[20]), .I1(b[25]), .I2(a[21]), .I3(b[24]), .I4(n838_ch0_44_m), .I5(1'b1));
  (* RLOC = "X4Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u333 (.O6(n841_ch0_46_p), .O5(n842_ch0_46_m),
    .I0(a[21]), .I1(b[25]), .I2(a[22]), .I3(b[24]), .I4(n840_ch0_45_m), .I5(1'b1));
  (* RLOC = "X4Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u334 (.O6(n843_ch0_47_p), .O5(n844_ch0_47_m),
    .I0(a[20]), .I1(b[27]), .I2(a[21]), .I3(b[26]), .I4(n842_ch0_46_m), .I5(1'b1));
  (* RLOC = "X4Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u335 (.O6(n845_ch0_48_p), .O5(n846_ch0_48_m),
    .I0(a[21]), .I1(b[27]), .I2(a[22]), .I3(b[26]), .I4(n844_ch0_47_m), .I5(1'b1));
  (* RLOC = "X4Y10", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u336 (.O(n847_ch0_49_p),
    .I0(n846_ch0_48_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u337 (.O6(n936_ch0_6_p), .O5(n937_ch0_6_m),
    .I0(a[4]), .I1(b[2]), .I2(n2_R1x2_1), .I3(n24_R2x1_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u338 (.O6(n938_ch0_7_p), .O5(n939_ch0_7_m),
    .I0(a[4]), .I1(b[3]), .I2(a[5]), .I3(b[2]), .I4(n937_ch0_6_m), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u339 (.O6(n940_ch0_8_p), .O5(n941_ch0_8_m),
    .I0(a[6]), .I1(b[2]), .I2(a[7]), .I3(b[1]), .I4(n939_ch0_7_m), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7878787800000000)) u340 (.O6(n942_ch0_9_p), .O5(n943_ch0_9_m),
    .I0(a[6]), .I1(b[3]), .I2(n941_ch0_8_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u341 (.O6(n944_ch0_10_p), .O5(n945_ch0_10_m),
    .I0(a[6]), .I1(b[4]), .I2(a[7]), .I3(b[3]), .I4(n943_ch0_9_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u342 (.O6(n946_ch0_11_p), .O5(n947_ch0_11_m),
    .I0(a[6]), .I1(b[5]), .I2(a[7]), .I3(b[4]), .I4(n945_ch0_10_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u343 (.O6(n948_ch0_12_p), .O5(n949_ch0_12_m),
    .I0(a[8]), .I1(b[4]), .I2(a[9]), .I3(b[3]), .I4(n947_ch0_11_m), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u344 (.O6(n950_ch0_13_p), .O5(n951_ch0_13_m),
    .I0(a[10]), .I1(b[3]), .I2(a[11]), .I3(b[2]), .I4(n949_ch0_12_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u345 (.O6(n952_ch0_14_p), .O5(n953_ch0_14_m),
    .I0(a[10]), .I1(b[4]), .I2(a[11]), .I3(b[3]), .I4(n951_ch0_13_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u346 (.O6(n954_ch0_15_p), .O5(n955_ch0_15_m),
    .I0(a[12]), .I1(b[3]), .I2(n5_R1x2_0), .I3(n36_R2x3_0), .I4(n953_ch0_14_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u347 (.O6(n956_ch0_16_p), .O5(n957_ch0_16_m),
    .I0(a[13]), .I1(b[3]), .I2(n6_R1x2_1), .I3(n37_R2x3_1), .I4(n955_ch0_15_m), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u348 (.O6(n958_ch0_17_p), .O5(n959_ch0_17_m),
    .I0(a[14]), .I1(b[3]), .I2(n61_R3x3_0), .I3(n91_R3x3_0), .I4(n957_ch0_16_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u349 (.O6(n960_ch0_18_p), .O5(n961_ch0_18_m),
    .I0(a[15]), .I1(b[3]), .I2(n62_R3x3_1), .I3(n92_R3x3_1), .I4(n959_ch0_17_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u350 (.O6(n962_ch0_19_p), .O5(n963_ch0_19_m),
    .I0(a[16]), .I1(b[3]), .I2(n63_R3x3_2), .I3(n93_R3x3_2), .I4(n961_ch0_18_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u351 (.O6(n964_ch0_20_p), .O5(n965_ch0_20_m),
    .I0(a[16]), .I1(b[4]), .I2(n97_R3x3_0), .I3(n115_R3x3_0), .I4(n963_ch0_19_m), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u352 (.O6(n966_ch0_21_p), .O5(n967_ch0_21_m),
    .I0(a[15]), .I1(b[6]), .I2(n169_R3x3_0), .I3(n965_ch0_20_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u353 (.O6(n968_ch0_22_p), .O5(n969_ch0_22_m),
    .I0(a[15]), .I1(b[7]), .I2(n117_R3x3_2), .I3(n170_R3x3_1), .I4(n967_ch0_21_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u354 (.O6(n970_ch0_23_p), .O5(n971_ch0_23_m),
    .I0(a[15]), .I1(b[8]), .I2(n171_R3x3_2), .I3(n193_R3x3_0), .I4(n969_ch0_22_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u355 (.O6(n972_ch0_24_p), .O5(n973_ch0_24_m),
    .I0(a[17]), .I1(b[7]), .I2(n172_R3x3_3), .I3(n194_R3x3_1), .I4(n971_ch0_23_m), .I5(1'b1));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u356 (.O6(n974_ch0_25_p), .O5(n975_ch0_25_m),
    .I0(a[18]), .I1(b[7]), .I2(n173_R3x3_4), .I3(n195_R3x3_2), .I4(n973_ch0_24_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u357 (.O6(n976_ch0_26_p), .O5(n977_ch0_26_m),
    .I0(a[21]), .I1(b[5]), .I2(n175_R3x3_0), .I3(n196_R3x3_3), .I4(n975_ch0_25_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u358 (.O6(n978_ch0_27_p), .O5(n979_ch0_27_m),
    .I0(n158_R3x3_1), .I1(n176_R3x3_1), .I2(n197_R3x3_4), .I3(n977_ch0_26_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u359 (.O6(n980_ch0_28_p), .O5(n981_ch0_28_m),
    .I0(a[24]), .I1(b[4]), .I2(n177_R3x3_2), .I3(n198_R3x3_5), .I4(n979_ch0_27_m), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u360 (.O6(n982_ch0_29_p), .O5(n983_ch0_29_m),
    .I0(a[24]), .I1(b[5]), .I2(n163_R3x3_0), .I3(n178_R3x3_3), .I4(n981_ch0_28_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u361 (.O6(n984_ch0_30_p), .O5(n985_ch0_30_m),
    .I0(a[21]), .I1(b[9]), .I2(n179_R3x3_4), .I3(n181_R3x3_0), .I4(n983_ch0_29_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u362 (.O6(n986_ch0_31_p), .O5(n987_ch0_31_m),
    .I0(a[16]), .I1(b[15]), .I2(n182_R3x3_1), .I3(n199_R3x3_0), .I4(n985_ch0_30_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u363 (.O6(n988_ch0_32_p), .O5(n989_ch0_32_m),
    .I0(a[16]), .I1(b[16]), .I2(n183_R3x3_2), .I3(n200_R3x3_1), .I4(n987_ch0_31_m), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u364 (.O6(n990_ch0_33_p), .O5(n991_ch0_33_m),
    .I0(a[17]), .I1(b[16]), .I2(n184_R3x3_3), .I3(n201_R3x3_2), .I4(n989_ch0_32_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u365 (.O6(n992_ch0_34_p), .O5(n993_ch0_34_m),
    .I0(a[20]), .I1(b[14]), .I2(n185_R3x3_4), .I3(n202_R3x3_3), .I4(n991_ch0_33_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u366 (.O6(n994_ch0_35_p), .O5(n995_ch0_35_m),
    .I0(a[22]), .I1(b[13]), .I2(n186_R3x3_5), .I3(n203_R3x3_4), .I4(n993_ch0_34_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u367 (.O6(n996_ch0_36_p), .O5(n997_ch0_36_m),
    .I0(a[21]), .I1(b[15]), .I2(n187_R3x3_0), .I3(n204_R3x3_5), .I4(n995_ch0_35_m), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u368 (.O6(n998_ch0_37_p), .O5(n999_ch0_37_m),
    .I0(a[20]), .I1(b[17]), .I2(n150_R3x3_5), .I3(n188_R3x3_1), .I4(n997_ch0_36_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u369 (.O6(n1000_ch0_38_p), .O5(n1001_ch0_38_m),
    .I0(a[21]), .I1(b[17]), .I2(n59_R3x2_3), .I3(n132_R3x3_5), .I4(n999_ch0_37_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u370 (.O6(n1002_ch0_39_p), .O5(n1003_ch0_39_m),
    .I0(a[22]), .I1(b[17]), .I2(n60_R3x2_4), .I3(n190_R3x3_3), .I4(n1001_ch0_38_m), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u371 (.O6(n1004_ch0_40_p), .O5(n1005_ch0_40_m),
    .I0(a[23]), .I1(b[17]), .I2(n191_R3x3_4), .I3(n1003_ch0_39_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u372 (.O6(n1006_ch0_41_p), .O5(n1007_ch0_41_m),
    .I0(a[24]), .I1(b[17]), .I2(a[25]), .I3(b[16]), .I4(n1005_ch0_40_m), .I5(1'b1));
  (* RLOC = "X5Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u373 (.O6(n1008_ch0_42_p), .O5(n1009_ch0_42_m),
    .I0(a[23]), .I1(b[19]), .I2(a[24]), .I3(b[18]), .I4(n1007_ch0_41_m), .I5(1'b1));
  (* RLOC = "X5Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u374 (.O6(n1010_ch0_43_p), .O5(n1011_ch0_43_m),
    .I0(a[22]), .I1(b[21]), .I2(n29_R2x1_0), .I3(n1009_ch0_42_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u375 (.O6(n1012_ch0_44_p), .O5(n1013_ch0_44_m),
    .I0(a[22]), .I1(b[22]), .I2(n18_R1x2_1), .I3(n22_R1x2_1), .I4(n1011_ch0_43_m), .I5(1'b1));
  (* RLOC = "X5Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u376 (.O6(n1014_ch0_45_p), .O5(n1015_ch0_45_m),
    .I0(a[22]), .I1(b[23]), .I2(a[23]), .I3(b[22]), .I4(n1013_ch0_44_m), .I5(1'b1));
  (* RLOC = "X5Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u377 (.O6(n1016_ch0_46_p), .O5(n1017_ch0_46_m),
    .I0(a[23]), .I1(b[23]), .I2(a[24]), .I3(b[22]), .I4(n1015_ch0_45_m), .I5(1'b1));
  (* RLOC = "X5Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u378 (.O6(n1018_ch0_47_p), .O5(n1019_ch0_47_m),
    .I0(a[22]), .I1(b[25]), .I2(n16_R1x2_1), .I3(n1017_ch0_46_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u379 (.O6(n1020_ch0_48_p), .O5(n1021_ch0_48_m),
    .I0(a[23]), .I1(b[25]), .I2(a[24]), .I3(b[24]), .I4(n1019_ch0_47_m), .I5(1'b1));
  (* RLOC = "X5Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u380 (.O6(n1022_ch0_49_p), .O5(n1023_ch0_49_m),
    .I0(a[22]), .I1(b[27]), .I2(a[23]), .I3(b[26]), .I4(n1021_ch0_48_m), .I5(1'b1));
  (* RLOC = "X5Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u381 (.O6(n1024_ch0_50_p), .O5(n1025_ch0_50_m),
    .I0(a[23]), .I1(b[27]), .I2(a[24]), .I3(b[26]), .I4(n1023_ch0_49_m), .I5(1'b1));
  (* RLOC = "X5Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u382 (.O6(n1026_ch0_51_p), .O5(n1027_ch0_51_m),
    .I0(a[24]), .I1(b[27]), .I2(a[25]), .I3(b[26]), .I4(n1025_ch0_50_m), .I5(1'b1));
  (* RLOC = "X5Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u383 (.O6(n1028_ch0_52_p), .O5(n1029_ch0_52_m),
    .I0(a[25]), .I1(b[27]), .I2(a[26]), .I3(b[26]), .I4(n1027_ch0_51_m), .I5(1'b1));
  (* RLOC = "X5Y11", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u384 (.O(n1030_ch0_53_p),
    .I0(n1029_ch0_52_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X14Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u385 (.O6(n1127_C2o0g_0), .O5(n1128_C2o0g_1),
    .I0(a[23]), .I1(b[24]), .I2(a[24]), .I3(b[23]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u386 (.O6(n1129_C2o0g_0), .O5(n1130_C2o0g_1),
    .I0(a[25]), .I1(b[25]), .I2(a[26]), .I3(b[24]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u387 (.O6(n1131_C2o0g_0), .O5(n1132_C2o0g_1),
    .I0(a[26]), .I1(b[27]), .I2(a[27]), .I3(b[26]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X14Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u388 (.O6(n1133_C2o1g_0), .O5(n1134_C2o1g_1),
    .I0(a[0]), .I1(b[4]), .I2(a[1]), .I3(b[3]), .I4(n35_R2x3_4), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u389 (.O6(n1135_ch1_11_p), .O5(n1136_ch1_11_m),
    .I0(a[8]), .I1(b[3]), .I2(a[9]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u390 (.O6(n1137_ch1_12_p), .O5(n1138_ch1_12_m),
    .I0(a[10]), .I1(b[2]), .I2(n268_sum0_12), .I3(n540_sum0_12), .I4(n1136_ch1_11_m), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u391 (.O6(n1139_ch1_13_p), .O5(n1140_ch1_13_m),
    .I0(a[12]), .I1(b[1]), .I2(n270_sum0_13), .I3(n395_sum0_13), .I4(n1138_ch1_12_m), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u392 (.O6(n1141_ch1_14_p), .O5(n1142_ch1_14_m),
    .I0(a[12]), .I1(b[2]), .I2(n272_sum0_14), .I3(n397_sum0_14), .I4(n1140_ch1_13_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u393 (.O6(n1143_ch1_15_p), .O5(n1144_ch1_15_m),
    .I0(a[13]), .I1(b[2]), .I2(n274_sum0_15), .I3(n399_sum0_15), .I4(n1142_ch1_14_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u394 (.O6(n1145_ch1_16_p), .O5(n1146_ch1_16_m),
    .I0(a[14]), .I1(b[2]), .I2(n276_sum0_16), .I3(n401_sum0_16), .I4(n1144_ch1_15_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u395 (.O6(n1147_ch1_17_p), .O5(n1148_ch1_17_m),
    .I0(a[15]), .I1(b[2]), .I2(n278_sum0_17), .I3(n403_sum0_17), .I4(n1146_ch1_16_m), .I5(1'b1));
  (* RLOC = "X6Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u396 (.O6(n1149_ch1_18_p), .O5(n1150_ch1_18_m),
    .I0(a[16]), .I1(b[2]), .I2(n280_sum0_18), .I3(n405_sum0_18), .I4(n1148_ch1_17_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u397 (.O6(n1151_ch1_19_p), .O5(n1152_ch1_19_m),
    .I0(a[17]), .I1(b[2]), .I2(n282_sum0_19), .I3(n407_sum0_19), .I4(n1150_ch1_18_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u398 (.O6(n1153_ch1_20_p), .O5(n1154_ch1_20_m),
    .I0(a[17]), .I1(b[3]), .I2(n284_sum0_20), .I3(n409_sum0_20), .I4(n1152_ch1_19_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u399 (.O6(n1155_ch1_21_p), .O5(n1156_ch1_21_m),
    .I0(a[16]), .I1(b[5]), .I2(n286_sum0_21), .I3(n411_sum0_21), .I4(n1154_ch1_20_m), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u400 (.O6(n1157_ch1_22_p), .O5(n1158_ch1_22_m),
    .I0(a[16]), .I1(b[6]), .I2(n288_sum0_22), .I3(n413_sum0_22), .I4(n1156_ch1_21_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u401 (.O6(n1159_ch1_23_p), .O5(n1160_ch1_23_m),
    .I0(a[16]), .I1(b[7]), .I2(n290_sum0_23), .I3(n415_sum0_23), .I4(n1158_ch1_22_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u402 (.O6(n1161_ch1_24_p), .O5(n1162_ch1_24_m),
    .I0(a[18]), .I1(b[6]), .I2(n292_sum0_24), .I3(n417_sum0_24), .I4(n1160_ch1_23_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u403 (.O6(n1163_ch1_25_p), .O5(n1164_ch1_25_m),
    .I0(a[19]), .I1(b[6]), .I2(n294_sum0_25), .I3(n419_sum0_25), .I4(n1162_ch1_24_m), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u404 (.O6(n1165_ch1_26_p), .O5(n1166_ch1_26_m),
    .I0(a[22]), .I1(b[4]), .I2(n296_sum0_26), .I3(n421_sum0_26), .I4(n1164_ch1_25_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u405 (.O6(n1167_ch1_27_p), .O5(n1168_ch1_27_m),
    .I0(a[24]), .I1(b[3]), .I2(n298_sum0_27), .I3(n423_sum0_27), .I4(n1166_ch1_26_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u406 (.O6(n1169_ch1_28_p), .O5(n1170_ch1_28_m),
    .I0(a[25]), .I1(b[3]), .I2(n300_sum0_28), .I3(n425_sum0_28), .I4(n1168_ch1_27_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u407 (.O6(n1171_ch1_29_p), .O5(n1172_ch1_29_m),
    .I0(a[25]), .I1(b[4]), .I2(n302_sum0_29), .I3(n427_sum0_29), .I4(n1170_ch1_28_m), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u408 (.O6(n1173_ch1_30_p), .O5(n1174_ch1_30_m),
    .I0(a[25]), .I1(b[5]), .I2(n304_sum0_30), .I3(n429_sum0_30), .I4(n1172_ch1_29_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u409 (.O6(n1175_ch1_31_p), .O5(n1176_ch1_31_m),
    .I0(a[22]), .I1(b[9]), .I2(n306_sum0_31), .I3(n431_sum0_31), .I4(n1174_ch1_30_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u410 (.O6(n1177_ch1_32_p), .O5(n1178_ch1_32_m),
    .I0(a[17]), .I1(b[15]), .I2(n308_sum0_32), .I3(n433_sum0_32), .I4(n1176_ch1_31_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u411 (.O6(n1179_ch1_33_p), .O5(n1180_ch1_33_m),
    .I0(a[18]), .I1(b[15]), .I2(n310_sum0_33), .I3(n435_sum0_33), .I4(n1178_ch1_32_m), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u412 (.O6(n1181_ch1_34_p), .O5(n1182_ch1_34_m),
    .I0(a[21]), .I1(b[13]), .I2(n312_sum0_34), .I3(n437_sum0_34), .I4(n1180_ch1_33_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u413 (.O6(n1183_ch1_35_p), .O5(n1184_ch1_35_m),
    .I0(a[23]), .I1(b[12]), .I2(n314_sum0_35), .I3(n439_sum0_35), .I4(n1182_ch1_34_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u414 (.O6(n1185_ch1_36_p), .O5(n1186_ch1_36_m),
    .I0(a[23]), .I1(b[13]), .I2(n316_sum0_36), .I3(n441_sum0_36), .I4(n1184_ch1_35_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u415 (.O6(n1187_ch1_37_p), .O5(n1188_ch1_37_m),
    .I0(a[21]), .I1(b[16]), .I2(n318_sum0_37), .I3(n443_sum0_37), .I4(n1186_ch1_36_m), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u416 (.O6(n1189_ch1_38_p), .O5(n1190_ch1_38_m),
    .I0(a[25]), .I1(b[13]), .I2(n189_R3x3_2), .I3(n320_sum0_38), .I4(n1188_ch1_37_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u417 (.O6(n1191_ch1_39_p), .O5(n1192_ch1_39_m),
    .I0(a[25]), .I1(b[14]), .I2(n322_sum0_39), .I3(n447_sum0_39), .I4(n1190_ch1_38_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u418 (.O6(n1193_ch1_40_p), .O5(n1194_ch1_40_m),
    .I0(a[25]), .I1(b[15]), .I2(n324_sum0_40), .I3(n449_sum0_40), .I4(n1192_ch1_39_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u419 (.O6(n1195_ch1_41_p), .O5(n1196_ch1_41_m),
    .I0(a[26]), .I1(b[15]), .I2(n192_R3x3_5), .I3(n326_sum0_41), .I4(n1194_ch1_40_m), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u420 (.O6(n1197_ch1_42_p), .O5(n1198_ch1_42_m),
    .I0(a[25]), .I1(b[17]), .I2(n328_sum0_42), .I3(n453_sum0_42), .I4(n1196_ch1_41_m), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u421 (.O6(n1199_ch1_43_p), .O5(n1200_ch1_43_m),
    .I0(a[23]), .I1(b[20]), .I2(n330_sum0_43), .I3(n455_sum0_43), .I4(n1198_ch1_42_m), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u422 (.O6(n1201_ch1_44_p), .O5(n1202_ch1_44_m),
    .I0(a[23]), .I1(b[21]), .I2(n30_R2x1_1), .I3(n331_co0_43), .I4(n1200_ch1_43_m), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u423 (.O6(n1203_ch1_45_p), .O5(n1204_ch1_45_m),
    .I0(a[24]), .I1(b[21]), .I2(a[25]), .I3(b[20]), .I4(n1202_ch1_44_m), .I5(1'b1));
  (* RLOC = "X6Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u424 (.O6(n1205_ch1_46_p), .O5(n1206_ch1_46_m),
    .I0(a[26]), .I1(b[20]), .I2(n15_R1x2_0), .I3(n757_sum0_46), .I4(n1204_ch1_45_m), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u425 (.O6(n1207_ch1_47_p), .O5(n1208_ch1_47_m),
    .I0(a[26]), .I1(b[21]), .I2(n759_sum0_47), .I3(n930_sum0_47), .I4(n1206_ch1_46_m), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u426 (.O6(n1209_ch1_48_p), .O5(n1210_ch1_48_m),
    .I0(a[25]), .I1(b[23]), .I2(n760_co0_47), .I3(n932_sum0_48), .I4(n1208_ch1_47_m), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u427 (.O6(n1211_ch1_49_p), .O5(n1212_ch1_49_m),
    .I0(a[24]), .I1(b[25]), .I2(a[25]), .I3(b[24]), .I4(n1210_ch1_48_m), .I5(1'b1));
  (* RLOC = "X6Y9", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u428 (.O(n1213_ch1_50_p),
    .I0(n1212_ch1_49_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X7Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7888788880008000)) u429 (.O6(n1294_ch1_3_p), .O5(n1295_ch1_3_m),
    .I0(a[0]), .I1(b[3]), .I2(a[2]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8777788880008000)) u430 (.O6(n1296_ch1_4_p), .O5(n1297_ch1_4_m),
    .I0(a[2]), .I1(b[2]), .I2(a[3]), .I3(b[1]), .I4(n1295_ch1_3_m), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u431 (.O6(n1298_ch1_5_p), .O5(n1299_ch1_5_m),
    .I0(a[1]), .I1(b[4]), .I2(n1_R1x2_0), .I3(n23_R2x1_0), .I4(n1297_ch1_4_m), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u432 (.O6(n1300_ch1_6_p), .O5(n1301_ch1_6_m),
    .I0(a[5]), .I1(b[1]), .I2(n848_sum0_6), .I3(n1031_sum0_6), .I4(n1299_ch1_5_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u433 (.O6(n1302_ch1_7_p), .O5(n1303_ch1_7_m),
    .I0(a[6]), .I1(b[1]), .I2(n530_sum0_7), .I3(n850_sum0_7), .I4(n1301_ch1_6_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u434 (.O6(n1304_ch1_8_p), .O5(n1305_ch1_8_m),
    .I0(n532_sum0_8), .I1(n681_sum0_8), .I2(n852_sum0_8), .I3(n1303_ch1_7_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u435 (.O6(n1306_ch1_9_p), .O5(n1307_ch1_9_m),
    .I0(a[7]), .I1(b[2]), .I2(n534_sum0_9), .I3(n683_sum0_9), .I4(n1305_ch1_8_m), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u436 (.O6(n1308_ch1_10_p), .O5(n1309_ch1_10_m),
    .I0(a[8]), .I1(b[2]), .I2(n536_sum0_10), .I3(n685_sum0_10), .I4(n1307_ch1_9_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u437 (.O6(n1310_ch1_11_p), .O5(n1311_ch1_11_m),
    .I0(a[10]), .I1(b[1]), .I2(n538_sum0_11), .I3(n687_sum0_11), .I4(n1309_ch1_10_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u438 (.O6(n1312_ch1_12_p), .O5(n1313_ch1_12_m),
    .I0(a[11]), .I1(b[1]), .I2(n689_sum0_12), .I3(n860_sum0_12), .I4(n1311_ch1_11_m), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u439 (.O6(n1314_ch1_13_p), .O5(n1315_ch1_13_m),
    .I0(a[13]), .I1(b[0]), .I2(n542_sum0_13), .I3(n1313_ch1_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u440 (.O6(n1316_ch1_14_p), .O5(n1317_ch1_14_m),
    .I0(a[13]), .I1(b[1]), .I2(n544_sum0_14), .I3(n693_sum0_14), .I4(n1315_ch1_13_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u441 (.O6(n1318_ch1_15_p), .O5(n1319_ch1_15_m),
    .I0(a[14]), .I1(b[1]), .I2(n546_sum0_15), .I3(n695_sum0_15), .I4(n1317_ch1_14_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u442 (.O6(n1320_ch1_16_p), .O5(n1321_ch1_16_m),
    .I0(a[15]), .I1(b[1]), .I2(n548_sum0_16), .I3(n697_sum0_16), .I4(n1319_ch1_15_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u443 (.O6(n1322_ch1_17_p), .O5(n1323_ch1_17_m),
    .I0(a[16]), .I1(b[1]), .I2(n550_sum0_17), .I3(n699_sum0_17), .I4(n1321_ch1_16_m), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u444 (.O6(n1324_ch1_18_p), .O5(n1325_ch1_18_m),
    .I0(a[17]), .I1(b[1]), .I2(n552_sum0_18), .I3(n701_sum0_18), .I4(n1323_ch1_17_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u445 (.O6(n1326_ch1_19_p), .O5(n1327_ch1_19_m),
    .I0(a[18]), .I1(b[1]), .I2(n554_sum0_19), .I3(n703_sum0_19), .I4(n1325_ch1_18_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u446 (.O6(n1328_ch1_20_p), .O5(n1329_ch1_20_m),
    .I0(a[19]), .I1(b[1]), .I2(n556_sum0_20), .I3(n705_sum0_20), .I4(n1327_ch1_19_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u447 (.O6(n1330_ch1_21_p), .O5(n1331_ch1_21_m),
    .I0(a[17]), .I1(b[4]), .I2(n558_sum0_21), .I3(n707_sum0_21), .I4(n1329_ch1_20_m), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u448 (.O6(n1332_ch1_22_p), .O5(n1333_ch1_22_m),
    .I0(a[17]), .I1(b[5]), .I2(n560_sum0_22), .I3(n709_sum0_22), .I4(n1331_ch1_21_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u449 (.O6(n1334_ch1_23_p), .O5(n1335_ch1_23_m),
    .I0(a[17]), .I1(b[6]), .I2(n562_sum0_23), .I3(n711_sum0_23), .I4(n1333_ch1_22_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u450 (.O6(n1336_ch1_24_p), .O5(n1337_ch1_24_m),
    .I0(a[19]), .I1(b[5]), .I2(n564_sum0_24), .I3(n713_sum0_24), .I4(n1335_ch1_23_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u451 (.O6(n1338_ch1_25_p), .O5(n1339_ch1_25_m),
    .I0(a[20]), .I1(b[5]), .I2(n566_sum0_25), .I3(n715_sum0_25), .I4(n1337_ch1_24_m), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u452 (.O6(n1340_ch1_26_p), .O5(n1341_ch1_26_m),
    .I0(a[23]), .I1(b[3]), .I2(n568_sum0_26), .I3(n717_sum0_26), .I4(n1339_ch1_25_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u453 (.O6(n1342_ch1_27_p), .O5(n1343_ch1_27_m),
    .I0(a[26]), .I1(b[1]), .I2(n570_sum0_27), .I3(n719_sum0_27), .I4(n1341_ch1_26_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u454 (.O6(n1344_ch1_28_p), .O5(n1345_ch1_28_m),
    .I0(a[26]), .I1(b[2]), .I2(n572_sum0_28), .I3(n721_sum0_28), .I4(n1343_ch1_27_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u455 (.O6(n1346_ch1_29_p), .O5(n1347_ch1_29_m),
    .I0(a[26]), .I1(b[3]), .I2(n574_sum0_29), .I3(n723_sum0_29), .I4(n1345_ch1_28_m), .I5(1'b1));
  (* RLOC = "X7Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u456 (.O6(n1348_ch1_30_p), .O5(n1349_ch1_30_m),
    .I0(a[26]), .I1(b[4]), .I2(n576_sum0_30), .I3(n725_sum0_30), .I4(n1347_ch1_29_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u457 (.O6(n1350_ch1_31_p), .O5(n1351_ch1_31_m),
    .I0(a[26]), .I1(b[5]), .I2(n578_sum0_31), .I3(n727_sum0_31), .I4(n1349_ch1_30_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u458 (.O6(n1352_ch1_32_p), .O5(n1353_ch1_32_m),
    .I0(a[26]), .I1(b[6]), .I2(n580_sum0_32), .I3(n729_sum0_32), .I4(n1351_ch1_31_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u459 (.O6(n1354_ch1_33_p), .O5(n1355_ch1_33_m),
    .I0(a[20]), .I1(b[13]), .I2(n582_sum0_33), .I3(n731_sum0_33), .I4(n1353_ch1_32_m), .I5(1'b1));
  (* RLOC = "X7Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u460 (.O6(n1356_ch1_34_p), .O5(n1357_ch1_34_m),
    .I0(a[23]), .I1(b[11]), .I2(n584_sum0_34), .I3(n733_sum0_34), .I4(n1355_ch1_33_m), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u461 (.O6(n1358_ch1_35_p), .O5(n1359_ch1_35_m),
    .I0(a[26]), .I1(b[9]), .I2(n586_sum0_35), .I3(n735_sum0_35), .I4(n1357_ch1_34_m), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u462 (.O6(n1360_ch1_36_p), .O5(n1361_ch1_36_m),
    .I0(a[26]), .I1(b[10]), .I2(n588_sum0_36), .I3(n737_sum0_36), .I4(n1359_ch1_35_m), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u463 (.O6(n1362_ch1_37_p), .O5(n1363_ch1_37_m),
    .I0(a[24]), .I1(b[13]), .I2(n590_sum0_37), .I3(n739_sum0_37), .I4(n1361_ch1_36_m), .I5(1'b1));
  (* RLOC = "X7Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u464 (.O6(n1364_ch1_38_p), .O5(n1365_ch1_38_m),
    .I0(a[27]), .I1(b[11]), .I2(n445_sum0_38), .I3(n592_sum0_38), .I4(n1363_ch1_37_m), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u465 (.O6(n1366_ch1_39_p), .O5(n1367_ch1_39_m),
    .I0(a[26]), .I1(b[13]), .I2(n594_sum0_39), .I3(n743_sum0_39), .I4(n1365_ch1_38_m), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u466 (.O6(n1368_ch1_40_p), .O5(n1369_ch1_40_m),
    .I0(a[26]), .I1(b[14]), .I2(n596_sum0_40), .I3(n745_sum0_40), .I4(n1367_ch1_39_m), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u467 (.O6(n1370_ch1_41_p), .O5(n1371_ch1_41_m),
    .I0(a[27]), .I1(b[14]), .I2(n451_sum0_41), .I3(n598_sum0_41), .I4(n1369_ch1_40_m), .I5(1'b1));
  (* RLOC = "X7Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u468 (.O6(n1372_ch1_42_p), .O5(n1373_ch1_42_m),
    .I0(a[26]), .I1(b[16]), .I2(n600_sum0_42), .I3(n749_sum0_42), .I4(n1371_ch1_41_m), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u469 (.O6(n1374_ch1_43_p), .O5(n1375_ch1_43_m),
    .I0(a[24]), .I1(b[19]), .I2(n601_co0_42), .I3(n751_sum0_43), .I4(n1373_ch1_42_m), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u470 (.O6(n1376_ch1_44_p), .O5(n1377_ch1_44_m),
    .I0(a[24]), .I1(b[20]), .I2(n457_sum0_44), .I3(n753_sum0_44), .I4(n1375_ch1_43_m), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u471 (.O6(n1378_ch1_45_p), .O5(n1379_ch1_45_m),
    .I0(a[26]), .I1(b[19]), .I2(n458_co0_44), .I3(n755_sum0_45), .I4(n1377_ch1_44_m), .I5(1'b1));
  (* RLOC = "X7Y10", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u472 (.O(n1380_ch1_46_p),
    .I0(n1379_ch1_45_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X8Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u473 (.O6(n1469_ch1_9_p), .O5(n1470_ch1_9_m),
    .I0(a[8]), .I1(b[1]), .I2(n854_sum0_9), .I3(n1037_sum0_9), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u474 (.O6(n1471_ch1_10_p), .O5(n1472_ch1_10_m),
    .I0(a[9]), .I1(b[1]), .I2(n856_sum0_10), .I3(n1039_sum0_10), .I4(n1470_ch1_9_m), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u475 (.O6(n1473_ch1_11_p), .O5(n1474_ch1_11_m),
    .I0(a[11]), .I1(b[0]), .I2(n858_sum0_11), .I3(n1041_sum0_11), .I4(n1472_ch1_10_m), .I5(1'b1));
  (* RLOC = "X8Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h8778877880808080)) u476 (.O6(n1475_ch1_12_p), .O5(n1476_ch1_12_m),
    .I0(a[12]), .I1(b[0]), .I2(n1043_sum0_12), .I3(n1474_ch1_11_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u477 (.O6(n1477_ch1_13_p), .O5(n1478_ch1_13_m),
    .I0(n691_sum0_13), .I1(n862_sum0_13), .I2(n1045_sum0_13), .I3(n1476_ch1_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u478 (.O6(n1479_ch1_14_p), .O5(n1480_ch1_14_m),
    .I0(a[14]), .I1(b[0]), .I2(n864_sum0_14), .I3(n1047_sum0_14), .I4(n1478_ch1_13_m), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u479 (.O6(n1481_ch1_15_p), .O5(n1482_ch1_15_m),
    .I0(a[15]), .I1(b[0]), .I2(n866_sum0_15), .I3(n1049_sum0_15), .I4(n1480_ch1_14_m), .I5(1'b1));
  (* RLOC = "X8Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u480 (.O6(n1483_ch1_16_p), .O5(n1484_ch1_16_m),
    .I0(a[16]), .I1(b[0]), .I2(n868_sum0_16), .I3(n1051_sum0_16), .I4(n1482_ch1_15_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u481 (.O6(n1485_ch1_17_p), .O5(n1486_ch1_17_m),
    .I0(a[17]), .I1(b[0]), .I2(n870_sum0_17), .I3(n1053_sum0_17), .I4(n1484_ch1_16_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u482 (.O6(n1487_ch1_18_p), .O5(n1488_ch1_18_m),
    .I0(a[18]), .I1(b[0]), .I2(n872_sum0_18), .I3(n1055_sum0_18), .I4(n1486_ch1_17_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u483 (.O6(n1489_ch1_19_p), .O5(n1490_ch1_19_m),
    .I0(a[19]), .I1(b[0]), .I2(n874_sum0_19), .I3(n1057_sum0_19), .I4(n1488_ch1_18_m), .I5(1'b1));
  (* RLOC = "X8Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u484 (.O6(n1491_ch1_20_p), .O5(n1492_ch1_20_m),
    .I0(a[20]), .I1(b[0]), .I2(n876_sum0_20), .I3(n1059_sum0_20), .I4(n1490_ch1_19_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u485 (.O6(n1493_ch1_21_p), .O5(n1494_ch1_21_m),
    .I0(a[21]), .I1(b[0]), .I2(n878_sum0_21), .I3(n1061_sum0_21), .I4(n1492_ch1_20_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u486 (.O6(n1495_ch1_22_p), .O5(n1496_ch1_22_m),
    .I0(a[22]), .I1(b[0]), .I2(n880_sum0_22), .I3(n1063_sum0_22), .I4(n1494_ch1_21_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u487 (.O6(n1497_ch1_23_p), .O5(n1498_ch1_23_m),
    .I0(a[18]), .I1(b[5]), .I2(n882_sum0_23), .I3(n1065_sum0_23), .I4(n1496_ch1_22_m), .I5(1'b1));
  (* RLOC = "X8Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u488 (.O6(n1499_ch1_24_p), .O5(n1500_ch1_24_m),
    .I0(a[20]), .I1(b[4]), .I2(n884_sum0_24), .I3(n1067_sum0_24), .I4(n1498_ch1_23_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u489 (.O6(n1501_ch1_25_p), .O5(n1502_ch1_25_m),
    .I0(a[21]), .I1(b[4]), .I2(n886_sum0_25), .I3(n1069_sum0_25), .I4(n1500_ch1_24_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u490 (.O6(n1503_ch1_26_p), .O5(n1504_ch1_26_m),
    .I0(a[26]), .I1(b[0]), .I2(n888_sum0_26), .I3(n1071_sum0_26), .I4(n1502_ch1_25_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u491 (.O6(n1505_ch1_27_p), .O5(n1506_ch1_27_m),
    .I0(a[27]), .I1(b[0]), .I2(n890_sum0_27), .I3(n1073_sum0_27), .I4(n1504_ch1_26_m), .I5(1'b1));
  (* RLOC = "X8Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u492 (.O6(n1507_ch1_28_p), .O5(n1508_ch1_28_m),
    .I0(a[27]), .I1(b[1]), .I2(n892_sum0_28), .I3(n1075_sum0_28), .I4(n1506_ch1_27_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u493 (.O6(n1509_ch1_29_p), .O5(n1510_ch1_29_m),
    .I0(a[27]), .I1(b[2]), .I2(n894_sum0_29), .I3(n1077_sum0_29), .I4(n1508_ch1_28_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u494 (.O6(n1511_ch1_30_p), .O5(n1512_ch1_30_m),
    .I0(a[27]), .I1(b[3]), .I2(n896_sum0_30), .I3(n1079_sum0_30), .I4(n1510_ch1_29_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u495 (.O6(n1513_ch1_31_p), .O5(n1514_ch1_31_m),
    .I0(a[27]), .I1(b[4]), .I2(n898_sum0_31), .I3(n1081_sum0_31), .I4(n1512_ch1_30_m), .I5(1'b1));
  (* RLOC = "X8Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u496 (.O6(n1515_ch1_32_p), .O5(n1516_ch1_32_m),
    .I0(a[27]), .I1(b[5]), .I2(n900_sum0_32), .I3(n1083_sum0_32), .I4(n1514_ch1_31_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u497 (.O6(n1517_ch1_33_p), .O5(n1518_ch1_33_m),
    .I0(a[26]), .I1(b[7]), .I2(n902_sum0_33), .I3(n1085_sum0_33), .I4(n1516_ch1_32_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u498 (.O6(n1519_ch1_34_p), .O5(n1520_ch1_34_m),
    .I0(a[26]), .I1(b[8]), .I2(n904_sum0_34), .I3(n1087_sum0_34), .I4(n1518_ch1_33_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u499 (.O6(n1521_ch1_35_p), .O5(n1522_ch1_35_m),
    .I0(a[27]), .I1(b[8]), .I2(n906_sum0_35), .I3(n1089_sum0_35), .I4(n1520_ch1_34_m), .I5(1'b1));
  (* RLOC = "X8Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u500 (.O6(n1523_ch1_36_p), .O5(n1524_ch1_36_m),
    .I0(a[27]), .I1(b[9]), .I2(n908_sum0_36), .I3(n1091_sum0_36), .I4(n1522_ch1_35_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u501 (.O6(n1525_ch1_37_p), .O5(n1526_ch1_37_m),
    .I0(a[27]), .I1(b[10]), .I2(n910_sum0_37), .I3(n1093_sum0_37), .I4(n1524_ch1_36_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u502 (.O6(n1527_ch1_38_p), .O5(n1528_ch1_38_m),
    .I0(n741_sum0_38), .I1(n912_sum0_38), .I2(n1095_sum0_38), .I3(n1526_ch1_37_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u503 (.O6(n1529_ch1_39_p), .O5(n1530_ch1_39_m),
    .I0(a[27]), .I1(b[12]), .I2(n914_sum0_39), .I3(n1097_sum0_39), .I4(n1528_ch1_38_m), .I5(1'b1));
  (* RLOC = "X8Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u504 (.O6(n1531_ch1_40_p), .O5(n1532_ch1_40_m),
    .I0(a[27]), .I1(b[13]), .I2(n916_sum0_40), .I3(n1099_sum0_40), .I4(n1530_ch1_39_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u505 (.O6(n1533_ch1_41_p), .O5(n1534_ch1_41_m),
    .I0(n747_sum0_41), .I1(n918_sum0_41), .I2(n1101_sum0_41), .I3(n1532_ch1_40_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u506 (.O6(n1535_ch1_42_p), .O5(n1536_ch1_42_m),
    .I0(a[27]), .I1(b[15]), .I2(n920_sum0_42), .I3(n1103_sum0_42), .I4(n1534_ch1_41_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u507 (.O6(n1537_ch1_43_p), .O5(n1538_ch1_43_m),
    .I0(a[25]), .I1(b[18]), .I2(n922_sum0_43), .I3(n1105_sum0_43), .I4(n1536_ch1_42_m), .I5(1'b1));
  (* RLOC = "X8Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u508 (.O6(n1539_ch1_44_p), .O5(n1540_ch1_44_m),
    .I0(a[25]), .I1(b[19]), .I2(n924_sum0_44), .I3(n1107_sum0_44), .I4(n1538_ch1_43_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u509 (.O6(n1541_ch1_45_p), .O5(n1542_ch1_45_m),
    .I0(a[27]), .I1(b[18]), .I2(n926_sum0_45), .I3(n1109_sum0_45), .I4(n1540_ch1_44_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u510 (.O6(n1543_ch1_46_p), .O5(n1544_ch1_46_m),
    .I0(a[27]), .I1(b[19]), .I2(n928_sum0_46), .I3(n1111_sum0_46), .I4(n1542_ch1_45_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u511 (.O6(n1545_ch1_47_p), .O5(n1546_ch1_47_m),
    .I0(a[27]), .I1(b[20]), .I2(n1113_sum0_47), .I3(n1127_C2o0g_0), .I4(n1544_ch1_46_m), .I5(1'b1));
  (* RLOC = "X8Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u512 (.O6(n1547_ch1_48_p), .O5(n1548_ch1_48_m),
    .I0(a[26]), .I1(b[22]), .I2(n1115_sum0_48), .I3(n1128_C2o0g_1), .I4(n1546_ch1_47_m), .I5(1'b1));
  (* RLOC = "X8Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u513 (.O6(n1549_ch1_49_p), .O5(n1550_ch1_49_m),
    .I0(a[26]), .I1(b[23]), .I2(n934_sum0_49), .I3(n1117_sum0_49), .I4(n1548_ch1_48_m), .I5(1'b1));
  (* RLOC = "X8Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u514 (.O6(n1551_ch1_50_p), .O5(n1552_ch1_50_m),
    .I0(n935_co0_49), .I1(n1119_sum0_50), .I2(n1129_C2o0g_0), .I3(n1550_ch1_49_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X8Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u515 (.O6(n1553_ch1_51_p), .O5(n1554_ch1_51_m),
    .I0(a[26]), .I1(b[25]), .I2(n1121_sum0_51), .I3(n1130_C2o0g_1), .I4(n1552_ch1_50_m), .I5(1'b1));
  (* RLOC = "X8Y10", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u516 (.O(n1555_ch1_52_p),
    .I0(n1554_ch1_51_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X14Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u517 (.O6(n1644_C2o1g_0), .O5(n1645_C2o1g_1),
    .I0(a[3]), .I1(b[2]), .I2(a[4]), .I3(b[1]), .I4(n1134_C2o1g_1), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h7878787880808080)) u518 (.O6(n1646_ch2_2_p), .O5(n1647_ch2_2_m),
    .I0(a[2]), .I1(b[0]), .I2(n33_R2x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u519 (.O6(n1648_ch2_3_p), .O5(n1649_ch2_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n34_R2x3_3), .I3(n1381_sum1_3), .I4(n1647_ch2_2_m), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u520 (.O6(n1650_ch2_4_p), .O5(n1651_ch2_4_m),
    .I0(a[4]), .I1(b[0]), .I2(n1133_C2o1g_0), .I3(n1383_sum1_4), .I4(n1649_ch2_3_m), .I5(1'b1));
  (* RLOC = "X9Y0", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u521 (.O6(n1652_ch2_5_p), .O5(n1653_ch2_5_m),
    .I0(a[5]), .I1(b[0]), .I2(n1385_sum1_5), .I3(n1644_C2o1g_0), .I4(n1651_ch2_4_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u522 (.O6(n1654_ch2_6_p), .O5(n1655_ch2_6_m),
    .I0(a[6]), .I1(b[0]), .I2(n1387_sum1_6), .I3(n1645_C2o1g_1), .I4(n1653_ch2_5_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u523 (.O6(n1656_ch2_7_p), .O5(n1657_ch2_7_m),
    .I0(a[7]), .I1(b[0]), .I2(n1033_sum0_7), .I3(n1389_sum1_7), .I4(n1655_ch2_6_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u524 (.O6(n1658_ch2_8_p), .O5(n1659_ch2_8_m),
    .I0(a[8]), .I1(b[0]), .I2(n1035_sum0_8), .I3(n1391_sum1_8), .I4(n1657_ch2_7_m), .I5(1'b1));
  (* RLOC = "X9Y1", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u525 (.O6(n1660_ch2_9_p), .O5(n1661_ch2_9_m),
    .I0(a[9]), .I1(b[0]), .I2(n1393_sum1_9), .I3(n1556_sum1_9), .I4(n1659_ch2_8_m), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u526 (.O6(n1662_ch2_10_p), .O5(n1663_ch2_10_m),
    .I0(a[10]), .I1(b[0]), .I2(n1395_sum1_10), .I3(n1558_sum1_10), .I4(n1661_ch2_9_m), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u527 (.O6(n1664_ch2_11_p), .O5(n1665_ch2_11_m),
    .I0(n1214_sum1_11), .I1(n1397_sum1_11), .I2(n1560_sum1_11), .I3(n1663_ch2_10_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u528 (.O6(n1666_ch2_12_p), .O5(n1667_ch2_12_m),
    .I0(n1216_sum1_12), .I1(n1399_sum1_12), .I2(n1562_sum1_12), .I3(n1665_ch2_11_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y2", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u529 (.O6(n1668_ch2_13_p), .O5(n1669_ch2_13_m),
    .I0(n1218_sum1_13), .I1(n1401_sum1_13), .I2(n1564_sum1_13), .I3(n1667_ch2_12_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u530 (.O6(n1670_ch2_14_p), .O5(n1671_ch2_14_m),
    .I0(n1220_sum1_14), .I1(n1403_sum1_14), .I2(n1566_sum1_14), .I3(n1669_ch2_13_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u531 (.O6(n1672_ch2_15_p), .O5(n1673_ch2_15_m),
    .I0(n1222_sum1_15), .I1(n1405_sum1_15), .I2(n1568_sum1_15), .I3(n1671_ch2_14_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u532 (.O6(n1674_ch2_16_p), .O5(n1675_ch2_16_m),
    .I0(n1224_sum1_16), .I1(n1407_sum1_16), .I2(n1570_sum1_16), .I3(n1673_ch2_15_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y3", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u533 (.O6(n1676_ch2_17_p), .O5(n1677_ch2_17_m),
    .I0(n1226_sum1_17), .I1(n1409_sum1_17), .I2(n1572_sum1_17), .I3(n1675_ch2_16_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u534 (.O6(n1678_ch2_18_p), .O5(n1679_ch2_18_m),
    .I0(n1228_sum1_18), .I1(n1411_sum1_18), .I2(n1574_sum1_18), .I3(n1677_ch2_17_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u535 (.O6(n1680_ch2_19_p), .O5(n1681_ch2_19_m),
    .I0(n1230_sum1_19), .I1(n1413_sum1_19), .I2(n1576_sum1_19), .I3(n1679_ch2_18_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u536 (.O6(n1682_ch2_20_p), .O5(n1683_ch2_20_m),
    .I0(n1232_sum1_20), .I1(n1415_sum1_20), .I2(n1578_sum1_20), .I3(n1681_ch2_19_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y4", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u537 (.O6(n1684_ch2_21_p), .O5(n1685_ch2_21_m),
    .I0(n1234_sum1_21), .I1(n1417_sum1_21), .I2(n1580_sum1_21), .I3(n1683_ch2_20_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u538 (.O6(n1686_ch2_22_p), .O5(n1687_ch2_22_m),
    .I0(n1236_sum1_22), .I1(n1419_sum1_22), .I2(n1582_sum1_22), .I3(n1685_ch2_21_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u539 (.O6(n1688_ch2_23_p), .O5(n1689_ch2_23_m),
    .I0(n1238_sum1_23), .I1(n1421_sum1_23), .I2(n1584_sum1_23), .I3(n1687_ch2_22_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u540 (.O6(n1690_ch2_24_p), .O5(n1691_ch2_24_m),
    .I0(n1240_sum1_24), .I1(n1423_sum1_24), .I2(n1586_sum1_24), .I3(n1689_ch2_23_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y5", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u541 (.O6(n1692_ch2_25_p), .O5(n1693_ch2_25_m),
    .I0(n1242_sum1_25), .I1(n1425_sum1_25), .I2(n1588_sum1_25), .I3(n1691_ch2_24_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u542 (.O6(n1694_ch2_26_p), .O5(n1695_ch2_26_m),
    .I0(n1244_sum1_26), .I1(n1427_sum1_26), .I2(n1590_sum1_26), .I3(n1693_ch2_25_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u543 (.O6(n1696_ch2_27_p), .O5(n1697_ch2_27_m),
    .I0(n1246_sum1_27), .I1(n1429_sum1_27), .I2(n1592_sum1_27), .I3(n1695_ch2_26_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u544 (.O6(n1698_ch2_28_p), .O5(n1699_ch2_28_m),
    .I0(n1248_sum1_28), .I1(n1431_sum1_28), .I2(n1594_sum1_28), .I3(n1697_ch2_27_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y6", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u545 (.O6(n1700_ch2_29_p), .O5(n1701_ch2_29_m),
    .I0(n1250_sum1_29), .I1(n1433_sum1_29), .I2(n1596_sum1_29), .I3(n1699_ch2_28_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u546 (.O6(n1702_ch2_30_p), .O5(n1703_ch2_30_m),
    .I0(n1252_sum1_30), .I1(n1435_sum1_30), .I2(n1598_sum1_30), .I3(n1701_ch2_29_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u547 (.O6(n1704_ch2_31_p), .O5(n1705_ch2_31_m),
    .I0(n1254_sum1_31), .I1(n1437_sum1_31), .I2(n1600_sum1_31), .I3(n1703_ch2_30_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u548 (.O6(n1706_ch2_32_p), .O5(n1707_ch2_32_m),
    .I0(n1256_sum1_32), .I1(n1439_sum1_32), .I2(n1602_sum1_32), .I3(n1705_ch2_31_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y7", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u549 (.O6(n1708_ch2_33_p), .O5(n1709_ch2_33_m),
    .I0(n1258_sum1_33), .I1(n1441_sum1_33), .I2(n1604_sum1_33), .I3(n1707_ch2_32_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u550 (.O6(n1710_ch2_34_p), .O5(n1711_ch2_34_m),
    .I0(n1260_sum1_34), .I1(n1443_sum1_34), .I2(n1606_sum1_34), .I3(n1709_ch2_33_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u551 (.O6(n1712_ch2_35_p), .O5(n1713_ch2_35_m),
    .I0(n1262_sum1_35), .I1(n1445_sum1_35), .I2(n1608_sum1_35), .I3(n1711_ch2_34_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u552 (.O6(n1714_ch2_36_p), .O5(n1715_ch2_36_m),
    .I0(n1264_sum1_36), .I1(n1447_sum1_36), .I2(n1610_sum1_36), .I3(n1713_ch2_35_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y8", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u553 (.O6(n1716_ch2_37_p), .O5(n1717_ch2_37_m),
    .I0(n1266_sum1_37), .I1(n1449_sum1_37), .I2(n1612_sum1_37), .I3(n1715_ch2_36_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u554 (.O6(n1718_ch2_38_p), .O5(n1719_ch2_38_m),
    .I0(n1268_sum1_38), .I1(n1451_sum1_38), .I2(n1614_sum1_38), .I3(n1717_ch2_37_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u555 (.O6(n1720_ch2_39_p), .O5(n1721_ch2_39_m),
    .I0(n1270_sum1_39), .I1(n1453_sum1_39), .I2(n1616_sum1_39), .I3(n1719_ch2_38_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u556 (.O6(n1722_ch2_40_p), .O5(n1723_ch2_40_m),
    .I0(n1272_sum1_40), .I1(n1455_sum1_40), .I2(n1618_sum1_40), .I3(n1721_ch2_39_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y9", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u557 (.O6(n1724_ch2_41_p), .O5(n1725_ch2_41_m),
    .I0(n1274_sum1_41), .I1(n1457_sum1_41), .I2(n1620_sum1_41), .I3(n1723_ch2_40_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u558 (.O6(n1726_ch2_42_p), .O5(n1727_ch2_42_m),
    .I0(n1276_sum1_42), .I1(n1459_sum1_42), .I2(n1622_sum1_42), .I3(n1725_ch2_41_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u559 (.O6(n1728_ch2_43_p), .O5(n1729_ch2_43_m),
    .I0(n1278_sum1_43), .I1(n1461_sum1_43), .I2(n1624_sum1_43), .I3(n1727_ch2_42_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u560 (.O6(n1730_ch2_44_p), .O5(n1731_ch2_44_m),
    .I0(n1280_sum1_44), .I1(n1463_sum1_44), .I2(n1626_sum1_44), .I3(n1729_ch2_43_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y10", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u561 (.O6(n1732_ch2_45_p), .O5(n1733_ch2_45_m),
    .I0(n1282_sum1_45), .I1(n1465_sum1_45), .I2(n1628_sum1_45), .I3(n1731_ch2_44_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u562 (.O6(n1734_ch2_46_p), .O5(n1735_ch2_46_m),
    .I0(n1284_sum1_46), .I1(n1467_sum1_46), .I2(n1630_sum1_46), .I3(n1733_ch2_45_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u563 (.O6(n1736_ch2_47_p), .O5(n1737_ch2_47_m),
    .I0(n1286_sum1_47), .I1(n1468_co1_46), .I2(n1632_sum1_47), .I3(n1735_ch2_46_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u564 (.O6(n1738_ch2_48_p), .O5(n1739_ch2_48_m),
    .I0(a[27]), .I1(b[21]), .I2(n1288_sum1_48), .I3(n1634_sum1_48), .I4(n1737_ch2_47_m), .I5(1'b1));
  (* RLOC = "X9Y11", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u565 (.O6(n1740_ch2_49_p), .O5(n1741_ch2_49_m),
    .I0(a[27]), .I1(b[22]), .I2(n1290_sum1_49), .I3(n1636_sum1_49), .I4(n1739_ch2_48_m), .I5(1'b1));
  (* RLOC = "X9Y12", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u566 (.O6(n1742_ch2_50_p), .O5(n1743_ch2_50_m),
    .I0(a[27]), .I1(b[23]), .I2(n1292_sum1_50), .I3(n1638_sum1_50), .I4(n1741_ch2_49_m), .I5(1'b1));
  (* RLOC = "X9Y12", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u567 (.O6(n1744_ch2_51_p), .O5(n1745_ch2_51_m),
    .I0(a[27]), .I1(b[24]), .I2(n1293_co1_50), .I3(n1640_sum1_51), .I4(n1743_ch2_50_m), .I5(1'b1));
  (* RLOC = "X9Y12", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u568 (.O6(n1746_ch2_52_p), .O5(n1747_ch2_52_m),
    .I0(a[27]), .I1(b[25]), .I2(n1123_sum0_52), .I3(n1642_sum1_52), .I4(n1745_ch2_51_m), .I5(1'b1));
  (* RLOC = "X9Y12", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u569 (.O6(n1748_ch2_53_p), .O5(n1749_ch2_53_m),
    .I0(n1125_sum0_53), .I1(n1131_C2o0g_0), .I2(n1643_co1_52), .I3(n1747_ch2_52_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X9Y13", U_SET = "sfd_mult_28x28" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u570 (.O6(n1750_ch2_54_p), .O5(n1751_ch2_54_m),
    .I0(a[27]), .I1(b[27]), .I2(n1126_co0_53), .I3(n1132_C2o0g_1), .I4(n1749_ch2_53_m), .I5(1'b1));
  (* RLOC = "X9Y13", U_SET = "sfd_mult_28x28" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u571 (.O(n1752_ch2_55_p),
    .I0(n1751_ch2_54_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_0 (
    .CO({n275_co0_15,n273_co0_14,n271_co0_13,n269_co0_12}), .O({n274_sum0_15,n272_sum0_14,n270_sum0_13,n268_sum0_12}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n210_ch0_14_m,n208_ch0_13_m,n206_ch0_12_m,1'b0}), .S({n211_ch0_15_p,n209_ch0_14_p,n207_ch0_13_p,n205_ch0_12_p}));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_4 (
    .CO({n283_co0_19,n281_co0_18,n279_co0_17,n277_co0_16}), .O({n282_sum0_19,n280_sum0_18,n278_sum0_17,n276_sum0_16}),
    .CI(n275_co0_15), .CYINIT(1'b0), .DI({n218_ch0_18_m,n216_ch0_17_m,n214_ch0_16_m,n212_ch0_15_m}), .S({n219_ch0_19_p,n217_ch0_18_p,n215_ch0_17_p,n213_ch0_16_p}));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_8 (
    .CO({n291_co0_23,n289_co0_22,n287_co0_21,n285_co0_20}), .O({n290_sum0_23,n288_sum0_22,n286_sum0_21,n284_sum0_20}),
    .CI(n283_co0_19), .CYINIT(1'b0), .DI({n226_ch0_22_m,n224_ch0_21_m,n222_ch0_20_m,n220_ch0_19_m}), .S({n227_ch0_23_p,n225_ch0_22_p,n223_ch0_21_p,n221_ch0_20_p}));
  (* RLOC = "X0Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_12 (
    .CO({n299_co0_27,n297_co0_26,n295_co0_25,n293_co0_24}), .O({n298_sum0_27,n296_sum0_26,n294_sum0_25,n292_sum0_24}),
    .CI(n291_co0_23), .CYINIT(1'b0), .DI({n234_ch0_26_m,n232_ch0_25_m,n230_ch0_24_m,n228_ch0_23_m}), .S({n235_ch0_27_p,n233_ch0_26_p,n231_ch0_25_p,n229_ch0_24_p}));
  (* RLOC = "X0Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_16 (
    .CO({n307_co0_31,n305_co0_30,n303_co0_29,n301_co0_28}), .O({n306_sum0_31,n304_sum0_30,n302_sum0_29,n300_sum0_28}),
    .CI(n299_co0_27), .CYINIT(1'b0), .DI({n242_ch0_30_m,n240_ch0_29_m,n238_ch0_28_m,n236_ch0_27_m}), .S({n243_ch0_31_p,n241_ch0_30_p,n239_ch0_29_p,n237_ch0_28_p}));
  (* RLOC = "X0Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_20 (
    .CO({n315_co0_35,n313_co0_34,n311_co0_33,n309_co0_32}), .O({n314_sum0_35,n312_sum0_34,n310_sum0_33,n308_sum0_32}),
    .CI(n307_co0_31), .CYINIT(1'b0), .DI({n250_ch0_34_m,n248_ch0_33_m,n246_ch0_32_m,n244_ch0_31_m}), .S({n251_ch0_35_p,n249_ch0_34_p,n247_ch0_33_p,n245_ch0_32_p}));
  (* RLOC = "X0Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_24 (
    .CO({n323_co0_39,n321_co0_38,n319_co0_37,n317_co0_36}), .O({n322_sum0_39,n320_sum0_38,n318_sum0_37,n316_sum0_36}),
    .CI(n315_co0_35), .CYINIT(1'b0), .DI({n258_ch0_38_m,n256_ch0_37_m,n254_ch0_36_m,n252_ch0_35_m}), .S({n259_ch0_39_p,n257_ch0_38_p,n255_ch0_37_p,n253_ch0_36_p}));
  (* RLOC = "X0Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_12_31_28 (
    .CO({n331_co0_43,n329_co0_42,n327_co0_41,n325_co0_40}), .O({n330_sum0_43,n328_sum0_42,n326_sum0_41,n324_sum0_40}),
    .CI(n323_co0_39), .CYINIT(1'b0), .DI({n266_ch0_42_m,n264_ch0_41_m,n262_ch0_40_m,n260_ch0_39_m}), .S({n267_ch0_43_p,n265_ch0_42_p,n263_ch0_41_p,n261_ch0_40_p}));
  (* RLOC = "X1Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_0 (
    .CO({n402_co0_16,n400_co0_15,n398_co0_14,n396_co0_13}), .O({n401_sum0_16,n399_sum0_15,n397_sum0_14,n395_sum0_13}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n337_ch0_15_m,n335_ch0_14_m,n333_ch0_13_m,1'b0}), .S({n338_ch0_16_p,n336_ch0_15_p,n334_ch0_14_p,n332_ch0_13_p}));
  (* RLOC = "X1Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_4 (
    .CO({n410_co0_20,n408_co0_19,n406_co0_18,n404_co0_17}), .O({n409_sum0_20,n407_sum0_19,n405_sum0_18,n403_sum0_17}),
    .CI(n402_co0_16), .CYINIT(1'b0), .DI({n345_ch0_19_m,n343_ch0_18_m,n341_ch0_17_m,n339_ch0_16_m}), .S({n346_ch0_20_p,n344_ch0_19_p,n342_ch0_18_p,n340_ch0_17_p}));
  (* RLOC = "X1Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_8 (
    .CO({n418_co0_24,n416_co0_23,n414_co0_22,n412_co0_21}), .O({n417_sum0_24,n415_sum0_23,n413_sum0_22,n411_sum0_21}),
    .CI(n410_co0_20), .CYINIT(1'b0), .DI({n353_ch0_23_m,n351_ch0_22_m,n349_ch0_21_m,n347_ch0_20_m}), .S({n354_ch0_24_p,n352_ch0_23_p,n350_ch0_22_p,n348_ch0_21_p}));
  (* RLOC = "X1Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_12 (
    .CO({n426_co0_28,n424_co0_27,n422_co0_26,n420_co0_25}), .O({n425_sum0_28,n423_sum0_27,n421_sum0_26,n419_sum0_25}),
    .CI(n418_co0_24), .CYINIT(1'b0), .DI({n361_ch0_27_m,n359_ch0_26_m,n357_ch0_25_m,n355_ch0_24_m}), .S({n362_ch0_28_p,n360_ch0_27_p,n358_ch0_26_p,n356_ch0_25_p}));
  (* RLOC = "X1Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_16 (
    .CO({n434_co0_32,n432_co0_31,n430_co0_30,n428_co0_29}), .O({n433_sum0_32,n431_sum0_31,n429_sum0_30,n427_sum0_29}),
    .CI(n426_co0_28), .CYINIT(1'b0), .DI({n369_ch0_31_m,n367_ch0_30_m,n365_ch0_29_m,n363_ch0_28_m}), .S({n370_ch0_32_p,n368_ch0_31_p,n366_ch0_30_p,n364_ch0_29_p}));
  (* RLOC = "X1Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_20 (
    .CO({n442_co0_36,n440_co0_35,n438_co0_34,n436_co0_33}), .O({n441_sum0_36,n439_sum0_35,n437_sum0_34,n435_sum0_33}),
    .CI(n434_co0_32), .CYINIT(1'b0), .DI({n377_ch0_35_m,n375_ch0_34_m,n373_ch0_33_m,n371_ch0_32_m}), .S({n378_ch0_36_p,n376_ch0_35_p,n374_ch0_34_p,n372_ch0_33_p}));
  (* RLOC = "X1Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_24 (
    .CO({n450_co0_40,n448_co0_39,n446_co0_38,n444_co0_37}), .O({n449_sum0_40,n447_sum0_39,n445_sum0_38,n443_sum0_37}),
    .CI(n442_co0_36), .CYINIT(1'b0), .DI({n385_ch0_39_m,n383_ch0_38_m,n381_ch0_37_m,n379_ch0_36_m}), .S({n386_ch0_40_p,n384_ch0_39_p,n382_ch0_38_p,n380_ch0_37_p}));
  (* RLOC = "X1Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_13_31_28 (
    .CO({n458_co0_44,n456_co0_43,n454_co0_42,n452_co0_41}), .O({n457_sum0_44,n455_sum0_43,n453_sum0_42,n451_sum0_41}),
    .CI(n450_co0_40), .CYINIT(1'b0), .DI({n393_ch0_43_m,n391_ch0_42_m,n389_ch0_41_m,n387_ch0_40_m}), .S({n394_ch0_44_p,n392_ch0_43_p,n390_ch0_42_p,n388_ch0_41_p}));
  (* RLOC = "X2Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_0 (
    .CO({n537_co0_10,n535_co0_9,n533_co0_8,n531_co0_7}), .O({n536_sum0_10,n534_sum0_9,n532_sum0_8,n530_sum0_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n464_ch0_9_m,n462_ch0_8_m,n460_ch0_7_m,1'b0}), .S({n465_ch0_10_p,n463_ch0_9_p,n461_ch0_8_p,n459_ch0_7_p}));
  (* RLOC = "X2Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_4 (
    .CO({n545_co0_14,n543_co0_13,n541_co0_12,n539_co0_11}), .O({n544_sum0_14,n542_sum0_13,n540_sum0_12,n538_sum0_11}),
    .CI(n537_co0_10), .CYINIT(1'b0), .DI({n472_ch0_13_m,n470_ch0_12_m,n468_ch0_11_m,n466_ch0_10_m}), .S({n473_ch0_14_p,n471_ch0_13_p,n469_ch0_12_p,n467_ch0_11_p}));
  (* RLOC = "X2Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_8 (
    .CO({n553_co0_18,n551_co0_17,n549_co0_16,n547_co0_15}), .O({n552_sum0_18,n550_sum0_17,n548_sum0_16,n546_sum0_15}),
    .CI(n545_co0_14), .CYINIT(1'b0), .DI({n480_ch0_17_m,n478_ch0_16_m,n476_ch0_15_m,n474_ch0_14_m}), .S({n481_ch0_18_p,n479_ch0_17_p,n477_ch0_16_p,n475_ch0_15_p}));
  (* RLOC = "X2Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_12 (
    .CO({n561_co0_22,n559_co0_21,n557_co0_20,n555_co0_19}), .O({n560_sum0_22,n558_sum0_21,n556_sum0_20,n554_sum0_19}),
    .CI(n553_co0_18), .CYINIT(1'b0), .DI({n488_ch0_21_m,n486_ch0_20_m,n484_ch0_19_m,n482_ch0_18_m}), .S({n489_ch0_22_p,n487_ch0_21_p,n485_ch0_20_p,n483_ch0_19_p}));
  (* RLOC = "X2Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_16 (
    .CO({n569_co0_26,n567_co0_25,n565_co0_24,n563_co0_23}), .O({n568_sum0_26,n566_sum0_25,n564_sum0_24,n562_sum0_23}),
    .CI(n561_co0_22), .CYINIT(1'b0), .DI({n496_ch0_25_m,n494_ch0_24_m,n492_ch0_23_m,n490_ch0_22_m}), .S({n497_ch0_26_p,n495_ch0_25_p,n493_ch0_24_p,n491_ch0_23_p}));
  (* RLOC = "X2Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_20 (
    .CO({n577_co0_30,n575_co0_29,n573_co0_28,n571_co0_27}), .O({n576_sum0_30,n574_sum0_29,n572_sum0_28,n570_sum0_27}),
    .CI(n569_co0_26), .CYINIT(1'b0), .DI({n504_ch0_29_m,n502_ch0_28_m,n500_ch0_27_m,n498_ch0_26_m}), .S({n505_ch0_30_p,n503_ch0_29_p,n501_ch0_28_p,n499_ch0_27_p}));
  (* RLOC = "X2Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_24 (
    .CO({n585_co0_34,n583_co0_33,n581_co0_32,n579_co0_31}), .O({n584_sum0_34,n582_sum0_33,n580_sum0_32,n578_sum0_31}),
    .CI(n577_co0_30), .CYINIT(1'b0), .DI({n512_ch0_33_m,n510_ch0_32_m,n508_ch0_31_m,n506_ch0_30_m}), .S({n513_ch0_34_p,n511_ch0_33_p,n509_ch0_32_p,n507_ch0_31_p}));
  (* RLOC = "X2Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_28 (
    .CO({n593_co0_38,n591_co0_37,n589_co0_36,n587_co0_35}), .O({n592_sum0_38,n590_sum0_37,n588_sum0_36,n586_sum0_35}),
    .CI(n585_co0_34), .CYINIT(1'b0), .DI({n520_ch0_37_m,n518_ch0_36_m,n516_ch0_35_m,n514_ch0_34_m}), .S({n521_ch0_38_p,n519_ch0_37_p,n517_ch0_36_p,n515_ch0_35_p}));
  (* RLOC = "X2Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_7_35_32 (
    .CO({n601_co0_42,n599_co0_41,n597_co0_40,n595_co0_39}), .O({n600_sum0_42,n598_sum0_41,n596_sum0_40,n594_sum0_39}),
    .CI(n593_co0_38), .CYINIT(1'b0), .DI({n528_ch0_41_m,n526_ch0_40_m,n524_ch0_39_m,n522_ch0_38_m}), .S({n529_ch0_42_p,n527_ch0_41_p,n525_ch0_40_p,n523_ch0_39_p}));
  (* RLOC = "X3Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_0 (
    .CO({n688_co0_11,n686_co0_10,n684_co0_9,n682_co0_8}), .O({n687_sum0_11,n685_sum0_10,n683_sum0_9,n681_sum0_8}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n607_ch0_10_m,n605_ch0_9_m,n603_ch0_8_m,1'b0}), .S({n608_ch0_11_p,n606_ch0_10_p,n604_ch0_9_p,n602_ch0_8_p}));
  (* RLOC = "X3Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_4 (
    .CO({n696_co0_15,n694_co0_14,n692_co0_13,n690_co0_12}), .O({n695_sum0_15,n693_sum0_14,n691_sum0_13,n689_sum0_12}),
    .CI(n688_co0_11), .CYINIT(1'b0), .DI({n615_ch0_14_m,n613_ch0_13_m,n611_ch0_12_m,n609_ch0_11_m}), .S({n616_ch0_15_p,n614_ch0_14_p,n612_ch0_13_p,n610_ch0_12_p}));
  (* RLOC = "X3Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_8 (
    .CO({n704_co0_19,n702_co0_18,n700_co0_17,n698_co0_16}), .O({n703_sum0_19,n701_sum0_18,n699_sum0_17,n697_sum0_16}),
    .CI(n696_co0_15), .CYINIT(1'b0), .DI({n623_ch0_18_m,n621_ch0_17_m,n619_ch0_16_m,n617_ch0_15_m}), .S({n624_ch0_19_p,n622_ch0_18_p,n620_ch0_17_p,n618_ch0_16_p}));
  (* RLOC = "X3Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_12 (
    .CO({n712_co0_23,n710_co0_22,n708_co0_21,n706_co0_20}), .O({n711_sum0_23,n709_sum0_22,n707_sum0_21,n705_sum0_20}),
    .CI(n704_co0_19), .CYINIT(1'b0), .DI({n631_ch0_22_m,n629_ch0_21_m,n627_ch0_20_m,n625_ch0_19_m}), .S({n632_ch0_23_p,n630_ch0_22_p,n628_ch0_21_p,n626_ch0_20_p}));
  (* RLOC = "X3Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_16 (
    .CO({n720_co0_27,n718_co0_26,n716_co0_25,n714_co0_24}), .O({n719_sum0_27,n717_sum0_26,n715_sum0_25,n713_sum0_24}),
    .CI(n712_co0_23), .CYINIT(1'b0), .DI({n639_ch0_26_m,n637_ch0_25_m,n635_ch0_24_m,n633_ch0_23_m}), .S({n640_ch0_27_p,n638_ch0_26_p,n636_ch0_25_p,n634_ch0_24_p}));
  (* RLOC = "X3Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_20 (
    .CO({n728_co0_31,n726_co0_30,n724_co0_29,n722_co0_28}), .O({n727_sum0_31,n725_sum0_30,n723_sum0_29,n721_sum0_28}),
    .CI(n720_co0_27), .CYINIT(1'b0), .DI({n647_ch0_30_m,n645_ch0_29_m,n643_ch0_28_m,n641_ch0_27_m}), .S({n648_ch0_31_p,n646_ch0_30_p,n644_ch0_29_p,n642_ch0_28_p}));
  (* RLOC = "X3Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_24 (
    .CO({n736_co0_35,n734_co0_34,n732_co0_33,n730_co0_32}), .O({n735_sum0_35,n733_sum0_34,n731_sum0_33,n729_sum0_32}),
    .CI(n728_co0_31), .CYINIT(1'b0), .DI({n655_ch0_34_m,n653_ch0_33_m,n651_ch0_32_m,n649_ch0_31_m}), .S({n656_ch0_35_p,n654_ch0_34_p,n652_ch0_33_p,n650_ch0_32_p}));
  (* RLOC = "X3Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_28 (
    .CO({n744_co0_39,n742_co0_38,n740_co0_37,n738_co0_36}), .O({n743_sum0_39,n741_sum0_38,n739_sum0_37,n737_sum0_36}),
    .CI(n736_co0_35), .CYINIT(1'b0), .DI({n663_ch0_38_m,n661_ch0_37_m,n659_ch0_36_m,n657_ch0_35_m}), .S({n664_ch0_39_p,n662_ch0_38_p,n660_ch0_37_p,n658_ch0_36_p}));
  (* RLOC = "X3Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_32 (
    .CO({n752_co0_43,n750_co0_42,n748_co0_41,n746_co0_40}), .O({n751_sum0_43,n749_sum0_42,n747_sum0_41,n745_sum0_40}),
    .CI(n744_co0_39), .CYINIT(1'b0), .DI({n671_ch0_42_m,n669_ch0_41_m,n667_ch0_40_m,n665_ch0_39_m}), .S({n672_ch0_43_p,n670_ch0_42_p,n668_ch0_41_p,n666_ch0_40_p}));
  (* RLOC = "X3Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_8_39_36 (
    .CO({n760_co0_47,n758_co0_46,n756_co0_45,n754_co0_44}), .O({n759_sum0_47,n757_sum0_46,n755_sum0_45,n753_sum0_44}),
    .CI(n752_co0_43), .CYINIT(1'b0), .DI({n679_ch0_46_m,n677_ch0_45_m,n675_ch0_44_m,n673_ch0_43_m}), .S({n680_ch0_47_p,n678_ch0_46_p,n676_ch0_45_p,n674_ch0_44_p}));
  (* RLOC = "X4Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_0 (
    .CO({n855_co0_9,n853_co0_8,n851_co0_7,n849_co0_6}), .O({n854_sum0_9,n852_sum0_8,n850_sum0_7,n848_sum0_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n766_ch0_8_m,n764_ch0_7_m,n762_ch0_6_m,1'b0}), .S({n767_ch0_9_p,n765_ch0_8_p,n763_ch0_7_p,n761_ch0_6_p}));
  (* RLOC = "X4Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_4 (
    .CO({n863_co0_13,n861_co0_12,n859_co0_11,n857_co0_10}), .O({n862_sum0_13,n860_sum0_12,n858_sum0_11,n856_sum0_10}),
    .CI(n855_co0_9), .CYINIT(1'b0), .DI({n774_ch0_12_m,n772_ch0_11_m,n770_ch0_10_m,n768_ch0_9_m}), .S({n775_ch0_13_p,n773_ch0_12_p,n771_ch0_11_p,n769_ch0_10_p}));
  (* RLOC = "X4Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_8 (
    .CO({n871_co0_17,n869_co0_16,n867_co0_15,n865_co0_14}), .O({n870_sum0_17,n868_sum0_16,n866_sum0_15,n864_sum0_14}),
    .CI(n863_co0_13), .CYINIT(1'b0), .DI({n782_ch0_16_m,n780_ch0_15_m,n778_ch0_14_m,n776_ch0_13_m}), .S({n783_ch0_17_p,n781_ch0_16_p,n779_ch0_15_p,n777_ch0_14_p}));
  (* RLOC = "X4Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_12 (
    .CO({n879_co0_21,n877_co0_20,n875_co0_19,n873_co0_18}), .O({n878_sum0_21,n876_sum0_20,n874_sum0_19,n872_sum0_18}),
    .CI(n871_co0_17), .CYINIT(1'b0), .DI({n790_ch0_20_m,n788_ch0_19_m,n786_ch0_18_m,n784_ch0_17_m}), .S({n791_ch0_21_p,n789_ch0_20_p,n787_ch0_19_p,n785_ch0_18_p}));
  (* RLOC = "X4Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_16 (
    .CO({n887_co0_25,n885_co0_24,n883_co0_23,n881_co0_22}), .O({n886_sum0_25,n884_sum0_24,n882_sum0_23,n880_sum0_22}),
    .CI(n879_co0_21), .CYINIT(1'b0), .DI({n798_ch0_24_m,n796_ch0_23_m,n794_ch0_22_m,n792_ch0_21_m}), .S({n799_ch0_25_p,n797_ch0_24_p,n795_ch0_23_p,n793_ch0_22_p}));
  (* RLOC = "X4Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_20 (
    .CO({n895_co0_29,n893_co0_28,n891_co0_27,n889_co0_26}), .O({n894_sum0_29,n892_sum0_28,n890_sum0_27,n888_sum0_26}),
    .CI(n887_co0_25), .CYINIT(1'b0), .DI({n806_ch0_28_m,n804_ch0_27_m,n802_ch0_26_m,n800_ch0_25_m}), .S({n807_ch0_29_p,n805_ch0_28_p,n803_ch0_27_p,n801_ch0_26_p}));
  (* RLOC = "X4Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_24 (
    .CO({n903_co0_33,n901_co0_32,n899_co0_31,n897_co0_30}), .O({n902_sum0_33,n900_sum0_32,n898_sum0_31,n896_sum0_30}),
    .CI(n895_co0_29), .CYINIT(1'b0), .DI({n814_ch0_32_m,n812_ch0_31_m,n810_ch0_30_m,n808_ch0_29_m}), .S({n815_ch0_33_p,n813_ch0_32_p,n811_ch0_31_p,n809_ch0_30_p}));
  (* RLOC = "X4Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_28 (
    .CO({n911_co0_37,n909_co0_36,n907_co0_35,n905_co0_34}), .O({n910_sum0_37,n908_sum0_36,n906_sum0_35,n904_sum0_34}),
    .CI(n903_co0_33), .CYINIT(1'b0), .DI({n822_ch0_36_m,n820_ch0_35_m,n818_ch0_34_m,n816_ch0_33_m}), .S({n823_ch0_37_p,n821_ch0_36_p,n819_ch0_35_p,n817_ch0_34_p}));
  (* RLOC = "X4Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_32 (
    .CO({n919_co0_41,n917_co0_40,n915_co0_39,n913_co0_38}), .O({n918_sum0_41,n916_sum0_40,n914_sum0_39,n912_sum0_38}),
    .CI(n911_co0_37), .CYINIT(1'b0), .DI({n830_ch0_40_m,n828_ch0_39_m,n826_ch0_38_m,n824_ch0_37_m}), .S({n831_ch0_41_p,n829_ch0_40_p,n827_ch0_39_p,n825_ch0_38_p}));
  (* RLOC = "X4Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_36 (
    .CO({n927_co0_45,n925_co0_44,n923_co0_43,n921_co0_42}), .O({n926_sum0_45,n924_sum0_44,n922_sum0_43,n920_sum0_42}),
    .CI(n919_co0_41), .CYINIT(1'b0), .DI({n838_ch0_44_m,n836_ch0_43_m,n834_ch0_42_m,n832_ch0_41_m}), .S({n839_ch0_45_p,n837_ch0_44_p,n835_ch0_43_p,n833_ch0_42_p}));
  (* RLOC = "X4Y10", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_43_40 (
    .CO({n935_co0_49,n933_co0_48,n931_co0_47,n929_co0_46}), .O({n934_sum0_49,n932_sum0_48,n930_sum0_47,n928_sum0_46}),
    .CI(n927_co0_45), .CYINIT(1'b0), .DI({n846_ch0_48_m,n844_ch0_47_m,n842_ch0_46_m,n840_ch0_45_m}), .S({n847_ch0_49_p,n845_ch0_48_p,n843_ch0_47_p,n841_ch0_46_p}));
  (* RLOC = "X5Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_0 (
    .CO({n1038_co0_9,n1036_co0_8,n1034_co0_7,n1032_co0_6}), .O({n1037_sum0_9,n1035_sum0_8,n1033_sum0_7,n1031_sum0_6}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n941_ch0_8_m,n939_ch0_7_m,n937_ch0_6_m,1'b0}), .S({n942_ch0_9_p,n940_ch0_8_p,n938_ch0_7_p,n936_ch0_6_p}));
  (* RLOC = "X5Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_4 (
    .CO({n1046_co0_13,n1044_co0_12,n1042_co0_11,n1040_co0_10}), .O({n1045_sum0_13,n1043_sum0_12,n1041_sum0_11,n1039_sum0_10}),
    .CI(n1038_co0_9), .CYINIT(1'b0), .DI({n949_ch0_12_m,n947_ch0_11_m,n945_ch0_10_m,n943_ch0_9_m}), .S({n950_ch0_13_p,n948_ch0_12_p,n946_ch0_11_p,n944_ch0_10_p}));
  (* RLOC = "X5Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_8 (
    .CO({n1054_co0_17,n1052_co0_16,n1050_co0_15,n1048_co0_14}), .O({n1053_sum0_17,n1051_sum0_16,n1049_sum0_15,n1047_sum0_14}),
    .CI(n1046_co0_13), .CYINIT(1'b0), .DI({n957_ch0_16_m,n955_ch0_15_m,n953_ch0_14_m,n951_ch0_13_m}), .S({n958_ch0_17_p,n956_ch0_16_p,n954_ch0_15_p,n952_ch0_14_p}));
  (* RLOC = "X5Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_12 (
    .CO({n1062_co0_21,n1060_co0_20,n1058_co0_19,n1056_co0_18}), .O({n1061_sum0_21,n1059_sum0_20,n1057_sum0_19,n1055_sum0_18}),
    .CI(n1054_co0_17), .CYINIT(1'b0), .DI({n965_ch0_20_m,n963_ch0_19_m,n961_ch0_18_m,n959_ch0_17_m}), .S({n966_ch0_21_p,n964_ch0_20_p,n962_ch0_19_p,n960_ch0_18_p}));
  (* RLOC = "X5Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_16 (
    .CO({n1070_co0_25,n1068_co0_24,n1066_co0_23,n1064_co0_22}), .O({n1069_sum0_25,n1067_sum0_24,n1065_sum0_23,n1063_sum0_22}),
    .CI(n1062_co0_21), .CYINIT(1'b0), .DI({n973_ch0_24_m,n971_ch0_23_m,n969_ch0_22_m,n967_ch0_21_m}), .S({n974_ch0_25_p,n972_ch0_24_p,n970_ch0_23_p,n968_ch0_22_p}));
  (* RLOC = "X5Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_20 (
    .CO({n1078_co0_29,n1076_co0_28,n1074_co0_27,n1072_co0_26}), .O({n1077_sum0_29,n1075_sum0_28,n1073_sum0_27,n1071_sum0_26}),
    .CI(n1070_co0_25), .CYINIT(1'b0), .DI({n981_ch0_28_m,n979_ch0_27_m,n977_ch0_26_m,n975_ch0_25_m}), .S({n982_ch0_29_p,n980_ch0_28_p,n978_ch0_27_p,n976_ch0_26_p}));
  (* RLOC = "X5Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_24 (
    .CO({n1086_co0_33,n1084_co0_32,n1082_co0_31,n1080_co0_30}), .O({n1085_sum0_33,n1083_sum0_32,n1081_sum0_31,n1079_sum0_30}),
    .CI(n1078_co0_29), .CYINIT(1'b0), .DI({n989_ch0_32_m,n987_ch0_31_m,n985_ch0_30_m,n983_ch0_29_m}), .S({n990_ch0_33_p,n988_ch0_32_p,n986_ch0_31_p,n984_ch0_30_p}));
  (* RLOC = "X5Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_28 (
    .CO({n1094_co0_37,n1092_co0_36,n1090_co0_35,n1088_co0_34}), .O({n1093_sum0_37,n1091_sum0_36,n1089_sum0_35,n1087_sum0_34}),
    .CI(n1086_co0_33), .CYINIT(1'b0), .DI({n997_ch0_36_m,n995_ch0_35_m,n993_ch0_34_m,n991_ch0_33_m}), .S({n998_ch0_37_p,n996_ch0_36_p,n994_ch0_35_p,n992_ch0_34_p}));
  (* RLOC = "X5Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_32 (
    .CO({n1102_co0_41,n1100_co0_40,n1098_co0_39,n1096_co0_38}), .O({n1101_sum0_41,n1099_sum0_40,n1097_sum0_39,n1095_sum0_38}),
    .CI(n1094_co0_37), .CYINIT(1'b0), .DI({n1005_ch0_40_m,n1003_ch0_39_m,n1001_ch0_38_m,n999_ch0_37_m}), .S({n1006_ch0_41_p,n1004_ch0_40_p,n1002_ch0_39_p,n1000_ch0_38_p}));
  (* RLOC = "X5Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_36 (
    .CO({n1110_co0_45,n1108_co0_44,n1106_co0_43,n1104_co0_42}), .O({n1109_sum0_45,n1107_sum0_44,n1105_sum0_43,n1103_sum0_42}),
    .CI(n1102_co0_41), .CYINIT(1'b0), .DI({n1013_ch0_44_m,n1011_ch0_43_m,n1009_ch0_42_m,n1007_ch0_41_m}), .S({n1014_ch0_45_p,n1012_ch0_44_p,n1010_ch0_43_p,n1008_ch0_42_p}));
  (* RLOC = "X5Y10", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_40 (
    .CO({n1118_co0_49,n1116_co0_48,n1114_co0_47,n1112_co0_46}), .O({n1117_sum0_49,n1115_sum0_48,n1113_sum0_47,n1111_sum0_46}),
    .CI(n1110_co0_45), .CYINIT(1'b0), .DI({n1021_ch0_48_m,n1019_ch0_47_m,n1017_ch0_46_m,n1015_ch0_45_m}), .S({n1022_ch0_49_p,n1020_ch0_48_p,n1018_ch0_47_p,n1016_ch0_46_p}));
  (* RLOC = "X5Y11", U_SET = "sfd_mult_28x28" *) CARRY4 cy_0_6_47_44 (
    .CO({n1126_co0_53,n1124_co0_52,n1122_co0_51,n1120_co0_50}), .O({n1125_sum0_53,n1123_sum0_52,n1121_sum0_51,n1119_sum0_50}),
    .CI(n1118_co0_49), .CYINIT(1'b0), .DI({n1029_ch0_52_m,n1027_ch0_51_m,n1025_ch0_50_m,n1023_ch0_49_m}), .S({n1030_ch0_53_p,n1028_ch0_52_p,n1026_ch0_51_p,n1024_ch0_50_p}));
  (* RLOC = "X6Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_0 (
    .CO({n1221_co1_14,n1219_co1_13,n1217_co1_12,n1215_co1_11}), .O({n1220_sum1_14,n1218_sum1_13,n1216_sum1_12,n1214_sum1_11}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1140_ch1_13_m,n1138_ch1_12_m,n1136_ch1_11_m,1'b0}), .S({n1141_ch1_14_p,n1139_ch1_13_p,n1137_ch1_12_p,n1135_ch1_11_p}));
  (* RLOC = "X6Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_4 (
    .CO({n1229_co1_18,n1227_co1_17,n1225_co1_16,n1223_co1_15}), .O({n1228_sum1_18,n1226_sum1_17,n1224_sum1_16,n1222_sum1_15}),
    .CI(n1221_co1_14), .CYINIT(1'b0), .DI({n1148_ch1_17_m,n1146_ch1_16_m,n1144_ch1_15_m,n1142_ch1_14_m}), .S({n1149_ch1_18_p,n1147_ch1_17_p,n1145_ch1_16_p,n1143_ch1_15_p}));
  (* RLOC = "X6Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_8 (
    .CO({n1237_co1_22,n1235_co1_21,n1233_co1_20,n1231_co1_19}), .O({n1236_sum1_22,n1234_sum1_21,n1232_sum1_20,n1230_sum1_19}),
    .CI(n1229_co1_18), .CYINIT(1'b0), .DI({n1156_ch1_21_m,n1154_ch1_20_m,n1152_ch1_19_m,n1150_ch1_18_m}), .S({n1157_ch1_22_p,n1155_ch1_21_p,n1153_ch1_20_p,n1151_ch1_19_p}));
  (* RLOC = "X6Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_12 (
    .CO({n1245_co1_26,n1243_co1_25,n1241_co1_24,n1239_co1_23}), .O({n1244_sum1_26,n1242_sum1_25,n1240_sum1_24,n1238_sum1_23}),
    .CI(n1237_co1_22), .CYINIT(1'b0), .DI({n1164_ch1_25_m,n1162_ch1_24_m,n1160_ch1_23_m,n1158_ch1_22_m}), .S({n1165_ch1_26_p,n1163_ch1_25_p,n1161_ch1_24_p,n1159_ch1_23_p}));
  (* RLOC = "X6Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_16 (
    .CO({n1253_co1_30,n1251_co1_29,n1249_co1_28,n1247_co1_27}), .O({n1252_sum1_30,n1250_sum1_29,n1248_sum1_28,n1246_sum1_27}),
    .CI(n1245_co1_26), .CYINIT(1'b0), .DI({n1172_ch1_29_m,n1170_ch1_28_m,n1168_ch1_27_m,n1166_ch1_26_m}), .S({n1173_ch1_30_p,n1171_ch1_29_p,n1169_ch1_28_p,n1167_ch1_27_p}));
  (* RLOC = "X6Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_20 (
    .CO({n1261_co1_34,n1259_co1_33,n1257_co1_32,n1255_co1_31}), .O({n1260_sum1_34,n1258_sum1_33,n1256_sum1_32,n1254_sum1_31}),
    .CI(n1253_co1_30), .CYINIT(1'b0), .DI({n1180_ch1_33_m,n1178_ch1_32_m,n1176_ch1_31_m,n1174_ch1_30_m}), .S({n1181_ch1_34_p,n1179_ch1_33_p,n1177_ch1_32_p,n1175_ch1_31_p}));
  (* RLOC = "X6Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_24 (
    .CO({n1269_co1_38,n1267_co1_37,n1265_co1_36,n1263_co1_35}), .O({n1268_sum1_38,n1266_sum1_37,n1264_sum1_36,n1262_sum1_35}),
    .CI(n1261_co1_34), .CYINIT(1'b0), .DI({n1188_ch1_37_m,n1186_ch1_36_m,n1184_ch1_35_m,n1182_ch1_34_m}), .S({n1189_ch1_38_p,n1187_ch1_37_p,n1185_ch1_36_p,n1183_ch1_35_p}));
  (* RLOC = "X6Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_28 (
    .CO({n1277_co1_42,n1275_co1_41,n1273_co1_40,n1271_co1_39}), .O({n1276_sum1_42,n1274_sum1_41,n1272_sum1_40,n1270_sum1_39}),
    .CI(n1269_co1_38), .CYINIT(1'b0), .DI({n1196_ch1_41_m,n1194_ch1_40_m,n1192_ch1_39_m,n1190_ch1_38_m}), .S({n1197_ch1_42_p,n1195_ch1_41_p,n1193_ch1_40_p,n1191_ch1_39_p}));
  (* RLOC = "X6Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_32 (
    .CO({n1285_co1_46,n1283_co1_45,n1281_co1_44,n1279_co1_43}), .O({n1284_sum1_46,n1282_sum1_45,n1280_sum1_44,n1278_sum1_43}),
    .CI(n1277_co1_42), .CYINIT(1'b0), .DI({n1204_ch1_45_m,n1202_ch1_44_m,n1200_ch1_43_m,n1198_ch1_42_m}), .S({n1205_ch1_46_p,n1203_ch1_45_p,n1201_ch1_44_p,n1199_ch1_43_p}));
  (* RLOC = "X6Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_11_39_36 (
    .CO({n1293_co1_50,n1291_co1_49,n1289_co1_48,n1287_co1_47}), .O({n1292_sum1_50,n1290_sum1_49,n1288_sum1_48,n1286_sum1_47}),
    .CI(n1285_co1_46), .CYINIT(1'b0), .DI({n1212_ch1_49_m,n1210_ch1_48_m,n1208_ch1_47_m,n1206_ch1_46_m}), .S({n1213_ch1_50_p,n1211_ch1_49_p,n1209_ch1_48_p,n1207_ch1_47_p}));
  (* RLOC = "X7Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_0 (
    .CO({n1388_co1_6,n1386_co1_5,n1384_co1_4,n1382_co1_3}), .O({n1387_sum1_6,n1385_sum1_5,n1383_sum1_4,n1381_sum1_3}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1299_ch1_5_m,n1297_ch1_4_m,n1295_ch1_3_m,1'b0}), .S({n1300_ch1_6_p,n1298_ch1_5_p,n1296_ch1_4_p,n1294_ch1_3_p}));
  (* RLOC = "X7Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_4 (
    .CO({n1396_co1_10,n1394_co1_9,n1392_co1_8,n1390_co1_7}), .O({n1395_sum1_10,n1393_sum1_9,n1391_sum1_8,n1389_sum1_7}),
    .CI(n1388_co1_6), .CYINIT(1'b0), .DI({n1307_ch1_9_m,n1305_ch1_8_m,n1303_ch1_7_m,n1301_ch1_6_m}), .S({n1308_ch1_10_p,n1306_ch1_9_p,n1304_ch1_8_p,n1302_ch1_7_p}));
  (* RLOC = "X7Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_8 (
    .CO({n1404_co1_14,n1402_co1_13,n1400_co1_12,n1398_co1_11}), .O({n1403_sum1_14,n1401_sum1_13,n1399_sum1_12,n1397_sum1_11}),
    .CI(n1396_co1_10), .CYINIT(1'b0), .DI({n1315_ch1_13_m,n1313_ch1_12_m,n1311_ch1_11_m,n1309_ch1_10_m}), .S({n1316_ch1_14_p,n1314_ch1_13_p,n1312_ch1_12_p,n1310_ch1_11_p}));
  (* RLOC = "X7Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_12 (
    .CO({n1412_co1_18,n1410_co1_17,n1408_co1_16,n1406_co1_15}), .O({n1411_sum1_18,n1409_sum1_17,n1407_sum1_16,n1405_sum1_15}),
    .CI(n1404_co1_14), .CYINIT(1'b0), .DI({n1323_ch1_17_m,n1321_ch1_16_m,n1319_ch1_15_m,n1317_ch1_14_m}), .S({n1324_ch1_18_p,n1322_ch1_17_p,n1320_ch1_16_p,n1318_ch1_15_p}));
  (* RLOC = "X7Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_16 (
    .CO({n1420_co1_22,n1418_co1_21,n1416_co1_20,n1414_co1_19}), .O({n1419_sum1_22,n1417_sum1_21,n1415_sum1_20,n1413_sum1_19}),
    .CI(n1412_co1_18), .CYINIT(1'b0), .DI({n1331_ch1_21_m,n1329_ch1_20_m,n1327_ch1_19_m,n1325_ch1_18_m}), .S({n1332_ch1_22_p,n1330_ch1_21_p,n1328_ch1_20_p,n1326_ch1_19_p}));
  (* RLOC = "X7Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_20 (
    .CO({n1428_co1_26,n1426_co1_25,n1424_co1_24,n1422_co1_23}), .O({n1427_sum1_26,n1425_sum1_25,n1423_sum1_24,n1421_sum1_23}),
    .CI(n1420_co1_22), .CYINIT(1'b0), .DI({n1339_ch1_25_m,n1337_ch1_24_m,n1335_ch1_23_m,n1333_ch1_22_m}), .S({n1340_ch1_26_p,n1338_ch1_25_p,n1336_ch1_24_p,n1334_ch1_23_p}));
  (* RLOC = "X7Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_24 (
    .CO({n1436_co1_30,n1434_co1_29,n1432_co1_28,n1430_co1_27}), .O({n1435_sum1_30,n1433_sum1_29,n1431_sum1_28,n1429_sum1_27}),
    .CI(n1428_co1_26), .CYINIT(1'b0), .DI({n1347_ch1_29_m,n1345_ch1_28_m,n1343_ch1_27_m,n1341_ch1_26_m}), .S({n1348_ch1_30_p,n1346_ch1_29_p,n1344_ch1_28_p,n1342_ch1_27_p}));
  (* RLOC = "X7Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_28 (
    .CO({n1444_co1_34,n1442_co1_33,n1440_co1_32,n1438_co1_31}), .O({n1443_sum1_34,n1441_sum1_33,n1439_sum1_32,n1437_sum1_31}),
    .CI(n1436_co1_30), .CYINIT(1'b0), .DI({n1355_ch1_33_m,n1353_ch1_32_m,n1351_ch1_31_m,n1349_ch1_30_m}), .S({n1356_ch1_34_p,n1354_ch1_33_p,n1352_ch1_32_p,n1350_ch1_31_p}));
  (* RLOC = "X7Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_32 (
    .CO({n1452_co1_38,n1450_co1_37,n1448_co1_36,n1446_co1_35}), .O({n1451_sum1_38,n1449_sum1_37,n1447_sum1_36,n1445_sum1_35}),
    .CI(n1444_co1_34), .CYINIT(1'b0), .DI({n1363_ch1_37_m,n1361_ch1_36_m,n1359_ch1_35_m,n1357_ch1_34_m}), .S({n1364_ch1_38_p,n1362_ch1_37_p,n1360_ch1_36_p,n1358_ch1_35_p}));
  (* RLOC = "X7Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_36 (
    .CO({n1460_co1_42,n1458_co1_41,n1456_co1_40,n1454_co1_39}), .O({n1459_sum1_42,n1457_sum1_41,n1455_sum1_40,n1453_sum1_39}),
    .CI(n1452_co1_38), .CYINIT(1'b0), .DI({n1371_ch1_41_m,n1369_ch1_40_m,n1367_ch1_39_m,n1365_ch1_38_m}), .S({n1372_ch1_42_p,n1370_ch1_41_p,n1368_ch1_40_p,n1366_ch1_39_p}));
  (* RLOC = "X7Y10", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_3_43_40 (
    .CO({n1468_co1_46,n1466_co1_45,n1464_co1_44,n1462_co1_43}), .O({n1467_sum1_46,n1465_sum1_45,n1463_sum1_44,n1461_sum1_43}),
    .CI(n1460_co1_42), .CYINIT(1'b0), .DI({n1379_ch1_45_m,n1377_ch1_44_m,n1375_ch1_43_m,n1373_ch1_42_m}), .S({n1380_ch1_46_p,n1378_ch1_45_p,n1376_ch1_44_p,n1374_ch1_43_p}));
  (* RLOC = "X8Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_0 (
    .CO({n1563_co1_12,n1561_co1_11,n1559_co1_10,n1557_co1_9}), .O({n1562_sum1_12,n1560_sum1_11,n1558_sum1_10,n1556_sum1_9}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1474_ch1_11_m,n1472_ch1_10_m,n1470_ch1_9_m,1'b0}), .S({n1475_ch1_12_p,n1473_ch1_11_p,n1471_ch1_10_p,n1469_ch1_9_p}));
  (* RLOC = "X8Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_4 (
    .CO({n1571_co1_16,n1569_co1_15,n1567_co1_14,n1565_co1_13}), .O({n1570_sum1_16,n1568_sum1_15,n1566_sum1_14,n1564_sum1_13}),
    .CI(n1563_co1_12), .CYINIT(1'b0), .DI({n1482_ch1_15_m,n1480_ch1_14_m,n1478_ch1_13_m,n1476_ch1_12_m}), .S({n1483_ch1_16_p,n1481_ch1_15_p,n1479_ch1_14_p,n1477_ch1_13_p}));
  (* RLOC = "X8Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_8 (
    .CO({n1579_co1_20,n1577_co1_19,n1575_co1_18,n1573_co1_17}), .O({n1578_sum1_20,n1576_sum1_19,n1574_sum1_18,n1572_sum1_17}),
    .CI(n1571_co1_16), .CYINIT(1'b0), .DI({n1490_ch1_19_m,n1488_ch1_18_m,n1486_ch1_17_m,n1484_ch1_16_m}), .S({n1491_ch1_20_p,n1489_ch1_19_p,n1487_ch1_18_p,n1485_ch1_17_p}));
  (* RLOC = "X8Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_12 (
    .CO({n1587_co1_24,n1585_co1_23,n1583_co1_22,n1581_co1_21}), .O({n1586_sum1_24,n1584_sum1_23,n1582_sum1_22,n1580_sum1_21}),
    .CI(n1579_co1_20), .CYINIT(1'b0), .DI({n1498_ch1_23_m,n1496_ch1_22_m,n1494_ch1_21_m,n1492_ch1_20_m}), .S({n1499_ch1_24_p,n1497_ch1_23_p,n1495_ch1_22_p,n1493_ch1_21_p}));
  (* RLOC = "X8Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_16 (
    .CO({n1595_co1_28,n1593_co1_27,n1591_co1_26,n1589_co1_25}), .O({n1594_sum1_28,n1592_sum1_27,n1590_sum1_26,n1588_sum1_25}),
    .CI(n1587_co1_24), .CYINIT(1'b0), .DI({n1506_ch1_27_m,n1504_ch1_26_m,n1502_ch1_25_m,n1500_ch1_24_m}), .S({n1507_ch1_28_p,n1505_ch1_27_p,n1503_ch1_26_p,n1501_ch1_25_p}));
  (* RLOC = "X8Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_20 (
    .CO({n1603_co1_32,n1601_co1_31,n1599_co1_30,n1597_co1_29}), .O({n1602_sum1_32,n1600_sum1_31,n1598_sum1_30,n1596_sum1_29}),
    .CI(n1595_co1_28), .CYINIT(1'b0), .DI({n1514_ch1_31_m,n1512_ch1_30_m,n1510_ch1_29_m,n1508_ch1_28_m}), .S({n1515_ch1_32_p,n1513_ch1_31_p,n1511_ch1_30_p,n1509_ch1_29_p}));
  (* RLOC = "X8Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_24 (
    .CO({n1611_co1_36,n1609_co1_35,n1607_co1_34,n1605_co1_33}), .O({n1610_sum1_36,n1608_sum1_35,n1606_sum1_34,n1604_sum1_33}),
    .CI(n1603_co1_32), .CYINIT(1'b0), .DI({n1522_ch1_35_m,n1520_ch1_34_m,n1518_ch1_33_m,n1516_ch1_32_m}), .S({n1523_ch1_36_p,n1521_ch1_35_p,n1519_ch1_34_p,n1517_ch1_33_p}));
  (* RLOC = "X8Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_28 (
    .CO({n1619_co1_40,n1617_co1_39,n1615_co1_38,n1613_co1_37}), .O({n1618_sum1_40,n1616_sum1_39,n1614_sum1_38,n1612_sum1_37}),
    .CI(n1611_co1_36), .CYINIT(1'b0), .DI({n1530_ch1_39_m,n1528_ch1_38_m,n1526_ch1_37_m,n1524_ch1_36_m}), .S({n1531_ch1_40_p,n1529_ch1_39_p,n1527_ch1_38_p,n1525_ch1_37_p}));
  (* RLOC = "X8Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_32 (
    .CO({n1627_co1_44,n1625_co1_43,n1623_co1_42,n1621_co1_41}), .O({n1626_sum1_44,n1624_sum1_43,n1622_sum1_42,n1620_sum1_41}),
    .CI(n1619_co1_40), .CYINIT(1'b0), .DI({n1538_ch1_43_m,n1536_ch1_42_m,n1534_ch1_41_m,n1532_ch1_40_m}), .S({n1539_ch1_44_p,n1537_ch1_43_p,n1535_ch1_42_p,n1533_ch1_41_p}));
  (* RLOC = "X8Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_36 (
    .CO({n1635_co1_48,n1633_co1_47,n1631_co1_46,n1629_co1_45}), .O({n1634_sum1_48,n1632_sum1_47,n1630_sum1_46,n1628_sum1_45}),
    .CI(n1627_co1_44), .CYINIT(1'b0), .DI({n1546_ch1_47_m,n1544_ch1_46_m,n1542_ch1_45_m,n1540_ch1_44_m}), .S({n1547_ch1_48_p,n1545_ch1_47_p,n1543_ch1_46_p,n1541_ch1_45_p}));
  (* RLOC = "X8Y10", U_SET = "sfd_mult_28x28" *) CARRY4 cy_1_9_43_40 (
    .CO({n1643_co1_52,n1641_co1_51,n1639_co1_50,n1637_co1_49}), .O({n1642_sum1_52,n1640_sum1_51,n1638_sum1_50,n1636_sum1_49}),
    .CI(n1635_co1_48), .CYINIT(1'b0), .DI({n1554_ch1_51_m,n1552_ch1_50_m,n1550_ch1_49_m,n1548_ch1_48_m}), .S({n1555_ch1_52_p,n1553_ch1_51_p,n1551_ch1_50_p,n1549_ch1_49_p}));
  (* RLOC = "X9Y0", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_0 (
    .CO({n1760_co2_5,n1758_co2_4,n1756_co2_3,n1754_co2_2}), .O({n1759_sum2_5,n1757_sum2_4,n1755_sum2_3,n1753_sum2_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n1651_ch2_4_m,n1649_ch2_3_m,n1647_ch2_2_m,1'b0}), .S({n1652_ch2_5_p,n1650_ch2_4_p,n1648_ch2_3_p,n1646_ch2_2_p}));
  (* RLOC = "X9Y1", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_4 (
    .CO({n1768_co2_9,n1766_co2_8,n1764_co2_7,n1762_co2_6}), .O({n1767_sum2_9,n1765_sum2_8,n1763_sum2_7,n1761_sum2_6}),
    .CI(n1760_co2_5), .CYINIT(1'b0), .DI({n1659_ch2_8_m,n1657_ch2_7_m,n1655_ch2_6_m,n1653_ch2_5_m}), .S({n1660_ch2_9_p,n1658_ch2_8_p,n1656_ch2_7_p,n1654_ch2_6_p}));
  (* RLOC = "X9Y2", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_8 (
    .CO({n1776_co2_13,n1774_co2_12,n1772_co2_11,n1770_co2_10}), .O({n1775_sum2_13,n1773_sum2_12,n1771_sum2_11,n1769_sum2_10}),
    .CI(n1768_co2_9), .CYINIT(1'b0), .DI({n1667_ch2_12_m,n1665_ch2_11_m,n1663_ch2_10_m,n1661_ch2_9_m}), .S({n1668_ch2_13_p,n1666_ch2_12_p,n1664_ch2_11_p,n1662_ch2_10_p}));
  (* RLOC = "X9Y3", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_12 (
    .CO({n1784_co2_17,n1782_co2_16,n1780_co2_15,n1778_co2_14}), .O({n1783_sum2_17,n1781_sum2_16,n1779_sum2_15,n1777_sum2_14}),
    .CI(n1776_co2_13), .CYINIT(1'b0), .DI({n1675_ch2_16_m,n1673_ch2_15_m,n1671_ch2_14_m,n1669_ch2_13_m}), .S({n1676_ch2_17_p,n1674_ch2_16_p,n1672_ch2_15_p,n1670_ch2_14_p}));
  (* RLOC = "X9Y4", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_16 (
    .CO({n1792_co2_21,n1790_co2_20,n1788_co2_19,n1786_co2_18}), .O({n1791_sum2_21,n1789_sum2_20,n1787_sum2_19,n1785_sum2_18}),
    .CI(n1784_co2_17), .CYINIT(1'b0), .DI({n1683_ch2_20_m,n1681_ch2_19_m,n1679_ch2_18_m,n1677_ch2_17_m}), .S({n1684_ch2_21_p,n1682_ch2_20_p,n1680_ch2_19_p,n1678_ch2_18_p}));
  (* RLOC = "X9Y5", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_20 (
    .CO({n1800_co2_25,n1798_co2_24,n1796_co2_23,n1794_co2_22}), .O({n1799_sum2_25,n1797_sum2_24,n1795_sum2_23,n1793_sum2_22}),
    .CI(n1792_co2_21), .CYINIT(1'b0), .DI({n1691_ch2_24_m,n1689_ch2_23_m,n1687_ch2_22_m,n1685_ch2_21_m}), .S({n1692_ch2_25_p,n1690_ch2_24_p,n1688_ch2_23_p,n1686_ch2_22_p}));
  (* RLOC = "X9Y6", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_24 (
    .CO({n1808_co2_29,n1806_co2_28,n1804_co2_27,n1802_co2_26}), .O({n1807_sum2_29,n1805_sum2_28,n1803_sum2_27,n1801_sum2_26}),
    .CI(n1800_co2_25), .CYINIT(1'b0), .DI({n1699_ch2_28_m,n1697_ch2_27_m,n1695_ch2_26_m,n1693_ch2_25_m}), .S({n1700_ch2_29_p,n1698_ch2_28_p,n1696_ch2_27_p,n1694_ch2_26_p}));
  (* RLOC = "X9Y7", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_28 (
    .CO({n1816_co2_33,n1814_co2_32,n1812_co2_31,n1810_co2_30}), .O({n1815_sum2_33,n1813_sum2_32,n1811_sum2_31,n1809_sum2_30}),
    .CI(n1808_co2_29), .CYINIT(1'b0), .DI({n1707_ch2_32_m,n1705_ch2_31_m,n1703_ch2_30_m,n1701_ch2_29_m}), .S({n1708_ch2_33_p,n1706_ch2_32_p,n1704_ch2_31_p,n1702_ch2_30_p}));
  (* RLOC = "X9Y8", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_32 (
    .CO({n1824_co2_37,n1822_co2_36,n1820_co2_35,n1818_co2_34}), .O({n1823_sum2_37,n1821_sum2_36,n1819_sum2_35,n1817_sum2_34}),
    .CI(n1816_co2_33), .CYINIT(1'b0), .DI({n1715_ch2_36_m,n1713_ch2_35_m,n1711_ch2_34_m,n1709_ch2_33_m}), .S({n1716_ch2_37_p,n1714_ch2_36_p,n1712_ch2_35_p,n1710_ch2_34_p}));
  (* RLOC = "X9Y9", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_36 (
    .CO({n1832_co2_41,n1830_co2_40,n1828_co2_39,n1826_co2_38}), .O({n1831_sum2_41,n1829_sum2_40,n1827_sum2_39,n1825_sum2_38}),
    .CI(n1824_co2_37), .CYINIT(1'b0), .DI({n1723_ch2_40_m,n1721_ch2_39_m,n1719_ch2_38_m,n1717_ch2_37_m}), .S({n1724_ch2_41_p,n1722_ch2_40_p,n1720_ch2_39_p,n1718_ch2_38_p}));
  (* RLOC = "X9Y10", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_40 (
    .CO({n1840_co2_45,n1838_co2_44,n1836_co2_43,n1834_co2_42}), .O({n1839_sum2_45,n1837_sum2_44,n1835_sum2_43,n1833_sum2_42}),
    .CI(n1832_co2_41), .CYINIT(1'b0), .DI({n1731_ch2_44_m,n1729_ch2_43_m,n1727_ch2_42_m,n1725_ch2_41_m}), .S({n1732_ch2_45_p,n1730_ch2_44_p,n1728_ch2_43_p,n1726_ch2_42_p}));
  (* RLOC = "X9Y11", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_44 (
    .CO({n1848_co2_49,n1846_co2_48,n1844_co2_47,n1842_co2_46}), .O({n1847_sum2_49,n1845_sum2_48,n1843_sum2_47,n1841_sum2_46}),
    .CI(n1840_co2_45), .CYINIT(1'b0), .DI({n1739_ch2_48_m,n1737_ch2_47_m,n1735_ch2_46_m,n1733_ch2_45_m}), .S({n1740_ch2_49_p,n1738_ch2_48_p,n1736_ch2_47_p,n1734_ch2_46_p}));
  (* RLOC = "X9Y12", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_48 (
    .CO({n1856_co2_53,n1854_co2_52,n1852_co2_51,n1850_co2_50}), .O({n1855_sum2_53,n1853_sum2_52,n1851_sum2_51,n1849_sum2_50}),
    .CI(n1848_co2_49), .CYINIT(1'b0), .DI({n1747_ch2_52_m,n1745_ch2_51_m,n1743_ch2_50_m,n1741_ch2_49_m}), .S({n1748_ch2_53_p,n1746_ch2_52_p,n1744_ch2_51_p,n1742_ch2_50_p}));
  wire cy_2_2_53_52_pad_o2, cy_2_2_53_52_pad_c2;
  wire cy_2_2_53_52_pad_o3, cy_2_2_53_52_pad_c3;
  (* RLOC = "X9Y13", U_SET = "sfd_mult_28x28" *) CARRY4 cy_2_2_53_52 (
    .CO({cy_2_2_53_52_pad_c3,cy_2_2_53_52_pad_c2,n1860_co2_55,n1858_co2_54}), .O({cy_2_2_53_52_pad_o3,cy_2_2_53_52_pad_o2,n1859_sum2_55,n1857_sum2_54}),
    .CI(n1856_co2_53), .CYINIT(1'b0), .DI({1'b0,1'b0,n1751_ch2_54_m,n1749_ch2_53_m}), .S({n3_R1x2_0,n1_R1x2_0,n1752_ch2_55_p,n1750_ch2_54_p}));
  assign r[0] = n31_R2x3_0;
  assign r[1] = n32_R2x3_1;
  assign r[2] = n1753_sum2_2;
  assign r[3] = n1755_sum2_3;
  assign r[4] = n1757_sum2_4;
  assign r[5] = n1759_sum2_5;
  assign r[6] = n1761_sum2_6;
  assign r[7] = n1763_sum2_7;
  assign r[8] = n1765_sum2_8;
  assign r[9] = n1767_sum2_9;
  assign r[10] = n1769_sum2_10;
  assign r[11] = n1771_sum2_11;
  assign r[12] = n1773_sum2_12;
  assign r[13] = n1775_sum2_13;
  assign r[14] = n1777_sum2_14;
  assign r[15] = n1779_sum2_15;
  assign r[16] = n1781_sum2_16;
  assign r[17] = n1783_sum2_17;
  assign r[18] = n1785_sum2_18;
  assign r[19] = n1787_sum2_19;
  assign r[20] = n1789_sum2_20;
  assign r[21] = n1791_sum2_21;
  assign r[22] = n1793_sum2_22;
  assign r[23] = n1795_sum2_23;
  assign r[24] = n1797_sum2_24;
  assign r[25] = n1799_sum2_25;
  assign r[26] = n1801_sum2_26;
  assign r[27] = n1803_sum2_27;
  assign r[28] = n1805_sum2_28;
  assign r[29] = n1807_sum2_29;
  assign r[30] = n1809_sum2_30;
  assign r[31] = n1811_sum2_31;
  assign r[32] = n1813_sum2_32;
  assign r[33] = n1815_sum2_33;
  assign r[34] = n1817_sum2_34;
  assign r[35] = n1819_sum2_35;
  assign r[36] = n1821_sum2_36;
  assign r[37] = n1823_sum2_37;
  assign r[38] = n1825_sum2_38;
  assign r[39] = n1827_sum2_39;
  assign r[40] = n1829_sum2_40;
  assign r[41] = n1831_sum2_41;
  assign r[42] = n1833_sum2_42;
  assign r[43] = n1835_sum2_43;
  assign r[44] = n1837_sum2_44;
  assign r[45] = n1839_sum2_45;
  assign r[46] = n1841_sum2_46;
  assign r[47] = n1843_sum2_47;
  assign r[48] = n1845_sum2_48;
  assign r[49] = n1847_sum2_49;
  assign r[50] = n1849_sum2_50;
  assign r[51] = n1851_sum2_51;
  assign r[52] = n1853_sum2_52;
  assign r[53] = n1855_sum2_53;
  assign r[54] = n1857_sum2_54;
  assign r[55] = n1859_sum2_55;
endmodule
