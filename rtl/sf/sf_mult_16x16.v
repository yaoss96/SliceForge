// SliceForge: ILP-based slice-granular multiplier
// 16 x 16, 248 LUT sites, 28 CARRY4
module sf_mult_16x16 (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [31:0] r);
  wire n1_R1x1_0;
  wire n2_R1x1_0;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R2x3_0;
  wire n6_R2x3_1;
  wire n7_R2x3_2;
  wire n8_R2x3_3;
  wire n9_R2x3_4;
  wire n10_R3x2_0;
  wire n11_R3x2_1;
  wire n12_R3x2_2;
  wire n13_R3x2_3;
  wire n14_R3x2_4;
  wire n15_R3x3_0;
  wire n16_R3x3_1;
  wire n17_R3x3_2;
  wire n18_R3x3_3;
  wire n19_R3x3_4;
  wire n20_R3x3_5;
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
  wire n129_ch0_10_p;
  wire n130_ch0_10_m;
  wire n131_ch0_11_p;
  wire n132_ch0_11_m;
  wire n133_ch0_12_p;
  wire n134_ch0_12_m;
  wire n135_ch0_13_p;
  wire n136_ch0_13_m;
  wire n137_ch0_14_p;
  wire n138_ch0_14_m;
  wire n139_ch0_15_p;
  wire n140_ch0_15_m;
  wire n141_ch0_16_p;
  wire n142_ch0_16_m;
  wire n143_ch0_17_p;
  wire n144_ch0_17_m;
  wire n145_ch0_18_p;
  wire n146_ch0_18_m;
  wire n147_ch0_19_p;
  wire n148_ch0_19_m;
  wire n149_ch0_20_p;
  wire n150_ch0_20_m;
  wire n151_ch0_21_p;
  wire n152_ch0_21_m;
  wire n153_ch0_22_p;
  wire n154_ch0_22_m;
  wire n181_ch0_12_p;
  wire n182_ch0_12_m;
  wire n183_ch0_13_p;
  wire n184_ch0_13_m;
  wire n185_ch0_14_p;
  wire n186_ch0_14_m;
  wire n187_ch0_15_p;
  wire n188_ch0_15_m;
  wire n189_ch0_16_p;
  wire n190_ch0_16_m;
  wire n191_ch0_17_p;
  wire n192_ch0_17_m;
  wire n193_ch0_18_p;
  wire n194_ch0_18_m;
  wire n195_ch0_19_p;
  wire n196_ch0_19_m;
  wire n197_ch0_20_p;
  wire n198_ch0_20_m;
  wire n199_ch0_21_p;
  wire n200_ch0_21_m;
  wire n201_ch0_22_p;
  wire n202_ch0_22_m;
  wire n203_ch0_23_p;
  wire n204_ch0_23_m;
  wire n205_ch0_24_p;
  wire n206_ch0_24_m;
  wire n233_C0o2g_0;
  wire n234_C0o2g_1;
  wire n235_C0o2g_0;
  wire n236_C0o2g_1;
  wire n237_C0o5g_0;
  wire n238_C0o5g_1;
  wire n239_C0o5g_2;
  wire n240_C1o2g_0;
  wire n241_C1o2g_1;
  wire n242_C1o2g_0;
  wire n243_C1o2g_1;
  wire n244_C1o2g_0;
  wire n245_C1o2g_1;
  wire n246_C1o2g_0;
  wire n247_C1o2g_1;
  wire n248_C1o2g_0;
  wire n249_C1o2g_1;
  wire n250_C1o2g_0;
  wire n251_C1o2g_1;
  wire n252_C1o2g_0;
  wire n253_C1o2g_1;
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
  wire n266_C2o1g_0;
  wire n267_C2o1g_1;
  wire n268_C2o1g_0;
  wire n269_C2o1g_1;
  wire n270_C2o1g_0;
  wire n271_C2o1g_1;
  wire n272_C2o1g_0;
  wire n273_C2o1g_1;
  wire n274_C2o1g_0;
  wire n275_C2o1g_1;
  wire n276_C2o1g_0;
  wire n277_C2o1g_1;
  wire n278_C2o1g_0;
  wire n279_C2o1g_1;
  wire n280_C2o1g_0;
  wire n281_C2o1g_1;
  wire n282_C2o1g_0;
  wire n283_C2o1g_1;
  wire n284_C2o1g_0;
  wire n285_C2o1g_1;
  wire n286_C2o1g_0;
  wire n287_C2o1g_1;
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
  wire n312_C3o0g_0;
  wire n313_C3o0g_1;
  wire n314_ch1_7_p;
  wire n315_ch1_7_m;
  wire n316_ch1_8_p;
  wire n317_ch1_8_m;
  wire n318_ch1_9_p;
  wire n319_ch1_9_m;
  wire n320_ch1_10_p;
  wire n321_ch1_10_m;
  wire n322_ch1_11_p;
  wire n323_ch1_11_m;
  wire n324_ch1_12_p;
  wire n325_ch1_12_m;
  wire n326_ch1_13_p;
  wire n327_ch1_13_m;
  wire n328_ch1_14_p;
  wire n329_ch1_14_m;
  wire n330_ch1_15_p;
  wire n331_ch1_15_m;
  wire n332_ch1_16_p;
  wire n333_ch1_16_m;
  wire n334_ch1_17_p;
  wire n335_ch1_17_m;
  wire n336_ch1_18_p;
  wire n337_ch1_18_m;
  wire n338_ch1_19_p;
  wire n339_ch1_19_m;
  wire n340_ch1_20_p;
  wire n341_ch1_20_m;
  wire n342_ch1_21_p;
  wire n343_ch1_21_m;
  wire n344_ch1_22_p;
  wire n345_ch1_22_m;
  wire n346_ch1_23_p;
  wire n347_ch1_23_m;
  wire n348_ch1_24_p;
  wire n349_ch1_24_m;
  wire n350_ch1_25_p;
  wire n351_ch1_25_m;
  wire n352_ch1_26_p;
  wire n353_ch1_26_m;
  wire n354_ch1_27_p;
  wire n355_ch1_27_m;
  wire n398_ch1_5_p;
  wire n399_ch1_5_m;
  wire n400_ch1_6_p;
  wire n401_ch1_6_m;
  wire n402_ch1_7_p;
  wire n403_ch1_7_m;
  wire n404_ch1_8_p;
  wire n405_ch1_8_m;
  wire n406_ch1_9_p;
  wire n407_ch1_9_m;
  wire n408_ch1_10_p;
  wire n409_ch1_10_m;
  wire n410_ch1_11_p;
  wire n411_ch1_11_m;
  wire n412_ch1_12_p;
  wire n413_ch1_12_m;
  wire n414_ch1_13_p;
  wire n415_ch1_13_m;
  wire n416_ch1_14_p;
  wire n417_ch1_14_m;
  wire n418_ch1_15_p;
  wire n419_ch1_15_m;
  wire n420_ch1_16_p;
  wire n421_ch1_16_m;
  wire n422_ch1_17_p;
  wire n423_ch1_17_m;
  wire n424_ch1_18_p;
  wire n425_ch1_18_m;
  wire n426_ch1_19_p;
  wire n427_ch1_19_m;
  wire n428_ch1_20_p;
  wire n429_ch1_20_m;
  wire n430_ch1_21_p;
  wire n431_ch1_21_m;
  wire n432_ch1_22_p;
  wire n433_ch1_22_m;
  wire n434_ch1_23_p;
  wire n435_ch1_23_m;
  wire n436_ch1_24_p;
  wire n437_ch1_24_m;
  wire n438_ch1_25_p;
  wire n439_ch1_25_m;
  wire n440_ch1_26_p;
  wire n441_ch1_26_m;
  wire n442_ch1_27_p;
  wire n443_ch1_27_m;
  wire n444_ch1_28_p;
  wire n445_ch1_28_m;
  wire n446_ch1_29_p;
  wire n447_ch1_29_m;
  wire n498_C0o2g_0;
  wire n499_C0o2g_1;
  wire n500_C1o2g_0;
  wire n501_C1o2g_1;
  wire n502_ch2_4_p;
  wire n503_ch2_4_m;
  wire n504_ch2_5_p;
  wire n505_ch2_5_m;
  wire n506_ch2_6_p;
  wire n507_ch2_6_m;
  wire n508_ch2_7_p;
  wire n509_ch2_7_m;
  wire n510_ch2_8_p;
  wire n511_ch2_8_m;
  wire n512_ch2_9_p;
  wire n513_ch2_9_m;
  wire n514_ch2_10_p;
  wire n515_ch2_10_m;
  wire n516_ch2_11_p;
  wire n517_ch2_11_m;
  wire n518_ch2_12_p;
  wire n519_ch2_12_m;
  wire n520_ch2_13_p;
  wire n521_ch2_13_m;
  wire n522_ch2_14_p;
  wire n523_ch2_14_m;
  wire n524_ch2_15_p;
  wire n525_ch2_15_m;
  wire n526_ch2_16_p;
  wire n527_ch2_16_m;
  wire n528_ch2_17_p;
  wire n529_ch2_17_m;
  wire n530_ch2_18_p;
  wire n531_ch2_18_m;
  wire n532_ch2_19_p;
  wire n533_ch2_19_m;
  wire n534_ch2_20_p;
  wire n535_ch2_20_m;
  wire n536_ch2_21_p;
  wire n537_ch2_21_m;
  wire n538_ch2_22_p;
  wire n539_ch2_22_m;
  wire n540_ch2_23_p;
  wire n541_ch2_23_m;
  wire n542_ch2_24_p;
  wire n543_ch2_24_m;
  wire n544_ch2_25_p;
  wire n545_ch2_25_m;
  wire n546_ch2_26_p;
  wire n547_ch2_26_m;
  wire n548_ch2_27_p;
  wire n549_ch2_27_m;
  wire n550_ch2_28_p;
  wire n551_ch2_28_m;
  wire n552_ch2_29_p;
  wire n553_ch2_29_m;
  wire n554_ch2_30_p;
  wire n555_ch2_30_m;
  wire n556_ch2_31_p;
  wire n557_ch2_31_m;
  wire n155_sum0_10;
  wire n156_co0_10;
  wire n157_sum0_11;
  wire n158_co0_11;
  wire n159_sum0_12;
  wire n160_co0_12;
  wire n161_sum0_13;
  wire n162_co0_13;
  wire n163_sum0_14;
  wire n164_co0_14;
  wire n165_sum0_15;
  wire n166_co0_15;
  wire n167_sum0_16;
  wire n168_co0_16;
  wire n169_sum0_17;
  wire n170_co0_17;
  wire n171_sum0_18;
  wire n172_co0_18;
  wire n173_sum0_19;
  wire n174_co0_19;
  wire n175_sum0_20;
  wire n176_co0_20;
  wire n177_sum0_21;
  wire n178_co0_21;
  wire n179_sum0_22;
  wire n180_co0_22;
  wire n207_sum0_12;
  wire n208_co0_12;
  wire n209_sum0_13;
  wire n210_co0_13;
  wire n211_sum0_14;
  wire n212_co0_14;
  wire n213_sum0_15;
  wire n214_co0_15;
  wire n215_sum0_16;
  wire n216_co0_16;
  wire n217_sum0_17;
  wire n218_co0_17;
  wire n219_sum0_18;
  wire n220_co0_18;
  wire n221_sum0_19;
  wire n222_co0_19;
  wire n223_sum0_20;
  wire n224_co0_20;
  wire n225_sum0_21;
  wire n226_co0_21;
  wire n227_sum0_22;
  wire n228_co0_22;
  wire n229_sum0_23;
  wire n230_co0_23;
  wire n231_sum0_24;
  wire n232_co0_24;
  wire n356_sum1_7;
  wire n357_co1_7;
  wire n358_sum1_8;
  wire n359_co1_8;
  wire n360_sum1_9;
  wire n361_co1_9;
  wire n362_sum1_10;
  wire n363_co1_10;
  wire n364_sum1_11;
  wire n365_co1_11;
  wire n366_sum1_12;
  wire n367_co1_12;
  wire n368_sum1_13;
  wire n369_co1_13;
  wire n370_sum1_14;
  wire n371_co1_14;
  wire n372_sum1_15;
  wire n373_co1_15;
  wire n374_sum1_16;
  wire n375_co1_16;
  wire n376_sum1_17;
  wire n377_co1_17;
  wire n378_sum1_18;
  wire n379_co1_18;
  wire n380_sum1_19;
  wire n381_co1_19;
  wire n382_sum1_20;
  wire n383_co1_20;
  wire n384_sum1_21;
  wire n385_co1_21;
  wire n386_sum1_22;
  wire n387_co1_22;
  wire n388_sum1_23;
  wire n389_co1_23;
  wire n390_sum1_24;
  wire n391_co1_24;
  wire n392_sum1_25;
  wire n393_co1_25;
  wire n394_sum1_26;
  wire n395_co1_26;
  wire n396_sum1_27;
  wire n397_co1_27;
  wire n448_sum1_5;
  wire n449_co1_5;
  wire n450_sum1_6;
  wire n451_co1_6;
  wire n452_sum1_7;
  wire n453_co1_7;
  wire n454_sum1_8;
  wire n455_co1_8;
  wire n456_sum1_9;
  wire n457_co1_9;
  wire n458_sum1_10;
  wire n459_co1_10;
  wire n460_sum1_11;
  wire n461_co1_11;
  wire n462_sum1_12;
  wire n463_co1_12;
  wire n464_sum1_13;
  wire n465_co1_13;
  wire n466_sum1_14;
  wire n467_co1_14;
  wire n468_sum1_15;
  wire n469_co1_15;
  wire n470_sum1_16;
  wire n471_co1_16;
  wire n472_sum1_17;
  wire n473_co1_17;
  wire n474_sum1_18;
  wire n475_co1_18;
  wire n476_sum1_19;
  wire n477_co1_19;
  wire n478_sum1_20;
  wire n479_co1_20;
  wire n480_sum1_21;
  wire n481_co1_21;
  wire n482_sum1_22;
  wire n483_co1_22;
  wire n484_sum1_23;
  wire n485_co1_23;
  wire n486_sum1_24;
  wire n487_co1_24;
  wire n488_sum1_25;
  wire n489_co1_25;
  wire n490_sum1_26;
  wire n491_co1_26;
  wire n492_sum1_27;
  wire n493_co1_27;
  wire n494_sum1_28;
  wire n495_co1_28;
  wire n496_sum1_29;
  wire n497_co1_29;
  wire n558_sum2_4;
  wire n559_co2_4;
  wire n560_sum2_5;
  wire n561_co2_5;
  wire n562_sum2_6;
  wire n563_co2_6;
  wire n564_sum2_7;
  wire n565_co2_7;
  wire n566_sum2_8;
  wire n567_co2_8;
  wire n568_sum2_9;
  wire n569_co2_9;
  wire n570_sum2_10;
  wire n571_co2_10;
  wire n572_sum2_11;
  wire n573_co2_11;
  wire n574_sum2_12;
  wire n575_co2_12;
  wire n576_sum2_13;
  wire n577_co2_13;
  wire n578_sum2_14;
  wire n579_co2_14;
  wire n580_sum2_15;
  wire n581_co2_15;
  wire n582_sum2_16;
  wire n583_co2_16;
  wire n584_sum2_17;
  wire n585_co2_17;
  wire n586_sum2_18;
  wire n587_co2_18;
  wire n588_sum2_19;
  wire n589_co2_19;
  wire n590_sum2_20;
  wire n591_co2_20;
  wire n592_sum2_21;
  wire n593_co2_21;
  wire n594_sum2_22;
  wire n595_co2_22;
  wire n596_sum2_23;
  wire n597_co2_23;
  wire n598_sum2_24;
  wire n599_co2_24;
  wire n600_sum2_25;
  wire n601_co2_25;
  wire n602_sum2_26;
  wire n603_co2_26;
  wire n604_sum2_27;
  wire n605_co2_27;
  wire n606_sum2_28;
  wire n607_co2_28;
  wire n608_sum2_29;
  wire n609_co2_29;
  wire n610_sum2_30;
  wire n611_co2_30;
  wire n612_sum2_31;
  wire n613_co2_31;
  (* RLOC = "X0Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h8888888888888888)) u0 (.O(n1_R1x1_0),
    .I0(a[8]), .I1(b[15]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h8888888888888888)) u1 (.O(n2_R1x1_0),
    .I0(a[15]), .I1(b[10]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u2 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[14]), .I1(a[15]), .I2(b[15]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u3 (.O6(n5_R2x3_0), .O5(n6_R2x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE6AA4C0044CC8000)) u4 (.O6(n7_R2x3_2), .O5(n8_R2x3_3),
    .I0(a[0]), .I1(a[1]), .I2(b[4]), .I3(b[5]), .I4(b[6]), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u5 (.O(n9_R2x3_4),
    .I0(a[0]), .I1(a[1]), .I2(b[5]), .I3(b[6]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X1Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u6 (.O6(n10_R3x2_0), .O5(n11_R3x2_1),
    .I0(a[8]), .I1(a[9]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u7 (.O6(n12_R3x2_2), .O5(n13_R3x2_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[10]), .I4(b[11]), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h8000800080008000)) u8 (.O(n14_R3x2_4),
    .I0(a[9]), .I1(a[10]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X2Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u9 (.O6(n15_R3x3_0), .O5(n16_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u10 (.O(n17_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X2Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u11 (.O(n18_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u12 (.O(n19_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u13 (.O(n20_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X1Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u14 (.O6(n21_R3x3_0), .O5(n22_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[10]), .I3(b[11]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u15 (.O(n23_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u16 (.O(n24_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u17 (.O(n25_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u18 (.O(n26_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[10]), .I4(b[11]), .I5(b[12]));
  (* RLOC = "X1Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u19 (.O6(n27_R3x3_0), .O5(n28_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[13]), .I3(b[14]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u20 (.O(n29_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u21 (.O(n30_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u22 (.O(n31_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X2Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u23 (.O(n32_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[13]), .I4(b[14]), .I5(b[15]));
  (* RLOC = "X3Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u24 (.O6(n33_R3x3_0), .O5(n34_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u25 (.O(n35_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u26 (.O(n36_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X3Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u27 (.O(n37_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u28 (.O(n38_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X4Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u29 (.O6(n39_R3x3_0), .O5(n40_R3x3_1),
    .I0(a[2]), .I1(a[3]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u30 (.O(n41_R3x3_2),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X4Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u31 (.O(n42_R3x3_3),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X4Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u32 (.O(n43_R3x3_4),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X4Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u33 (.O(n44_R3x3_5),
    .I0(a[2]), .I1(a[3]), .I2(a[4]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X4Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u34 (.O6(n45_R3x3_0), .O5(n46_R3x3_1),
    .I0(a[3]), .I1(a[4]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u35 (.O(n47_R3x3_2),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u36 (.O(n48_R3x3_3),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u37 (.O(n49_R3x3_4),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u38 (.O(n50_R3x3_5),
    .I0(a[3]), .I1(a[4]), .I2(a[5]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u39 (.O6(n51_R3x3_0), .O5(n52_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u40 (.O(n53_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X4Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u41 (.O(n54_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X4Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u42 (.O(n55_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X4Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u43 (.O(n56_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[2]), .I4(b[3]), .I5(b[4]));
  (* RLOC = "X4Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u44 (.O6(n57_R3x3_0), .O5(n58_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u45 (.O(n59_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u46 (.O(n60_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u47 (.O(n61_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u48 (.O(n62_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X4Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u49 (.O6(n63_R3x3_0), .O5(n64_R3x3_1),
    .I0(a[5]), .I1(a[6]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u50 (.O(n65_R3x3_2),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X4Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u51 (.O(n66_R3x3_3),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X4Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u52 (.O(n67_R3x3_4),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X4Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u53 (.O(n68_R3x3_5),
    .I0(a[5]), .I1(a[6]), .I2(a[7]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X4Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u54 (.O6(n69_R3x3_0), .O5(n70_R3x3_1),
    .I0(a[6]), .I1(a[7]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X4Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u55 (.O(n71_R3x3_2),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u56 (.O(n72_R3x3_3),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u57 (.O(n73_R3x3_4),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u58 (.O(n74_R3x3_5),
    .I0(a[6]), .I1(a[7]), .I2(a[8]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X4Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u59 (.O6(n75_R3x3_0), .O5(n76_R3x3_1),
    .I0(a[8]), .I1(a[9]), .I2(b[7]), .I3(b[8]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u60 (.O(n77_R3x3_2),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X5Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u61 (.O(n78_R3x3_3),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X5Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u62 (.O(n79_R3x3_4),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X5Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u63 (.O(n80_R3x3_5),
    .I0(a[8]), .I1(a[9]), .I2(a[10]), .I3(b[7]), .I4(b[8]), .I5(b[9]));
  (* RLOC = "X5Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u64 (.O6(n81_R3x3_0), .O5(n82_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[1]), .I3(b[2]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u65 (.O(n83_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X5Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u66 (.O(n84_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X5Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u67 (.O(n85_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X5Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u68 (.O(n86_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[1]), .I4(b[2]), .I5(b[3]));
  (* RLOC = "X5Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u69 (.O6(n87_R3x3_0), .O5(n88_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[4]), .I3(b[5]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u70 (.O(n89_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X5Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u71 (.O(n90_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X5Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u72 (.O(n91_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X5Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u73 (.O(n92_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[4]), .I4(b[5]), .I5(b[6]));
  (* RLOC = "X5Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u74 (.O6(n93_R3x3_0), .O5(n94_R3x3_1),
    .I0(a[9]), .I1(a[10]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u75 (.O(n95_R3x3_2),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X5Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u76 (.O(n96_R3x3_3),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X5Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u77 (.O(n97_R3x3_4),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X5Y4", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u78 (.O(n98_R3x3_5),
    .I0(a[9]), .I1(a[10]), .I2(a[11]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X5Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u79 (.O6(n99_R3x3_0), .O5(n100_R3x3_1),
    .I0(a[11]), .I1(a[12]), .I2(b[9]), .I3(b[10]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u80 (.O(n101_R3x3_2),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X5Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u81 (.O(n102_R3x3_3),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X5Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u82 (.O(n103_R3x3_4),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X5Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u83 (.O(n104_R3x3_5),
    .I0(a[11]), .I1(a[12]), .I2(a[13]), .I3(b[9]), .I4(b[10]), .I5(b[11]));
  (* RLOC = "X5Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u84 (.O6(n105_R3x3_0), .O5(n106_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u85 (.O(n107_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u86 (.O(n108_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y6", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u87 (.O(n109_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u88 (.O(n110_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X5Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u89 (.O6(n111_R3x3_0), .O5(n112_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[3]), .I3(b[4]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X5Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u90 (.O(n113_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X5Y7", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u91 (.O(n114_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X6Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u92 (.O(n115_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X6Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u93 (.O(n116_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[3]), .I4(b[4]), .I5(b[5]));
  (* RLOC = "X6Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u94 (.O6(n117_R3x3_0), .O5(n118_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[6]), .I3(b[7]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y0", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u95 (.O(n119_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X6Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u96 (.O(n120_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X6Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u97 (.O(n121_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X6Y1", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u98 (.O(n122_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[6]), .I4(b[7]), .I5(b[8]));
  (* RLOC = "X6Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u99 (.O6(n123_R3x3_0), .O5(n124_R3x3_1),
    .I0(a[12]), .I1(a[13]), .I2(b[12]), .I3(b[13]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u100 (.O(n125_R3x3_2),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X6Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u101 (.O(n126_R3x3_3),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X6Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h983870F0C0000000)) u102 (.O(n127_R3x3_4),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X6Y2", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE0C0800000000000)) u103 (.O(n128_R3x3_5),
    .I0(a[12]), .I1(a[13]), .I2(a[14]), .I3(b[12]), .I4(b[13]), .I5(b[14]));
  (* RLOC = "X0Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u104 (.O6(n129_ch0_10_p), .O5(n130_ch0_10_m),
    .I0(n21_R3x3_0), .I1(n37_R3x3_4), .I2(n40_R3x3_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u105 (.O6(n131_ch0_11_p), .O5(n132_ch0_11_m),
    .I0(n21_R3x3_0), .I1(n37_R3x3_4), .I2(n40_R3x3_1), .I3(n22_R3x3_1), .I4(n38_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u106 (.O6(n133_ch0_12_p), .O5(n134_ch0_12_m),
    .I0(n22_R3x3_1), .I1(n38_R3x3_5), .I2(n23_R3x3_2), .I3(n42_R3x3_3), .I4(n56_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u107 (.O6(n135_ch0_13_p), .O5(n136_ch0_13_m),
    .I0(n23_R3x3_2), .I1(n42_R3x3_3), .I2(n56_R3x3_5), .I3(n24_R3x3_3), .I4(n27_R3x3_0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u108 (.O6(n137_ch0_14_p), .O5(n138_ch0_14_m),
    .I0(n24_R3x3_3), .I1(n27_R3x3_0), .I2(n25_R3x3_4), .I3(n28_R3x3_1), .I4(n44_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u109 (.O6(n139_ch0_15_p), .O5(n140_ch0_15_m),
    .I0(n25_R3x3_4), .I1(n28_R3x3_1), .I2(n44_R3x3_5), .I3(n26_R3x3_5), .I4(n29_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u110 (.O6(n141_ch0_16_p), .O5(n142_ch0_16_m),
    .I0(n26_R3x3_5), .I1(n29_R3x3_2), .I2(n30_R3x3_3), .I3(n46_R3x3_1), .I4(n62_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u111 (.O6(n143_ch0_17_p), .O5(n144_ch0_17_m),
    .I0(n30_R3x3_3), .I1(n46_R3x3_1), .I2(n62_R3x3_5), .I3(n31_R3x3_4), .I4(n47_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u112 (.O6(n145_ch0_18_p), .O5(n146_ch0_18_m),
    .I0(n31_R3x3_4), .I1(n47_R3x3_2), .I2(n10_R3x2_0), .I3(n32_R3x3_5), .I4(n48_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u113 (.O6(n147_ch0_19_p), .O5(n148_ch0_19_m),
    .I0(n10_R3x2_0), .I1(n32_R3x3_5), .I2(n48_R3x3_3), .I3(n11_R3x2_1), .I4(n49_R3x3_4), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u114 (.O6(n149_ch0_20_p), .O5(n150_ch0_20_m),
    .I0(n11_R3x2_1), .I1(n49_R3x3_4), .I2(n12_R3x2_2), .I3(n50_R3x3_5), .I4(n71_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u115 (.O6(n151_ch0_21_p), .O5(n152_ch0_21_m),
    .I0(n12_R3x2_2), .I1(n50_R3x3_5), .I2(n71_R3x3_2), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u116 (.O6(n153_ch0_22_p), .O5(n154_ch0_22_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h6666666600000000)) u117 (.O6(n181_ch0_12_p), .O5(n182_ch0_12_m),
    .I0(n58_R3x3_1), .I1(n83_R3x3_2), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u118 (.O6(n183_ch0_13_p), .O5(n184_ch0_13_m),
    .I0(n58_R3x3_1), .I1(n83_R3x3_2), .I2(n43_R3x3_4), .I3(n59_R3x3_2), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u119 (.O6(n185_ch0_14_p), .O5(n186_ch0_14_m),
    .I0(n43_R3x3_4), .I1(n59_R3x3_2), .I2(n60_R3x3_3), .I3(n63_R3x3_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u120 (.O6(n187_ch0_15_p), .O5(n188_ch0_15_m),
    .I0(n60_R3x3_3), .I1(n63_R3x3_0), .I2(n45_R3x3_0), .I3(n61_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u121 (.O6(n189_ch0_16_p), .O5(n190_ch0_16_m),
    .I0(n45_R3x3_0), .I1(n61_R3x3_4), .I2(n65_R3x3_2), .I3(n76_R3x3_1), .I4(n90_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u122 (.O6(n191_ch0_17_p), .O5(n192_ch0_17_m),
    .I0(n65_R3x3_2), .I1(n76_R3x3_1), .I2(n90_R3x3_3), .I3(n66_R3x3_3), .I4(n77_R3x3_2), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u123 (.O6(n193_ch0_18_p), .O5(n194_ch0_18_m),
    .I0(n66_R3x3_3), .I1(n77_R3x3_2), .I2(n67_R3x3_4), .I3(n69_R3x3_0), .I4(n78_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u124 (.O6(n195_ch0_19_p), .O5(n196_ch0_19_m),
    .I0(n67_R3x3_4), .I1(n69_R3x3_0), .I2(n78_R3x3_3), .I3(n68_R3x3_5), .I4(n70_R3x3_1), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u125 (.O6(n197_ch0_20_p), .O5(n198_ch0_20_m),
    .I0(n68_R3x3_5), .I1(n70_R3x3_1), .I2(n80_R3x3_5), .I3(n99_R3x3_0), .I4(n116_R3x3_5), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u126 (.O6(n199_ch0_21_p), .O5(n200_ch0_21_m),
    .I0(n80_R3x3_5), .I1(n99_R3x3_0), .I2(n116_R3x3_5), .I3(n13_R3x2_3), .I4(n72_R3x3_3), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u127 (.O6(n201_ch0_22_p), .O5(n202_ch0_22_m),
    .I0(n13_R3x2_3), .I1(n72_R3x3_3), .I2(n14_R3x2_4), .I3(n73_R3x3_4), .I4(n94_R3x3_1), .I5(1'b1));
  (* RLOC = "X0Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u128 (.O6(n203_ch0_23_p), .O5(n204_ch0_23_m),
    .I0(n14_R3x2_4), .I1(n73_R3x3_4), .I2(n94_R3x3_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u129 (.O6(n205_ch0_24_p), .O5(n206_ch0_24_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h6666666688888888)) u130 (.O6(n233_C0o2g_0), .O5(n234_C0o2g_1),
    .I0(n1_R1x1_0), .I1(n74_R3x3_5), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h6666666688888888)) u131 (.O6(n235_C0o2g_0), .O5(n236_C0o2g_1),
    .I0(n3_R2x1_0), .I1(n128_R3x3_5), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h96696996177E7EE8)) u132 (.O6(n237_C0o5g_0), .O5(n238_C0o5g_1),
    .I0(n64_R3x3_1), .I1(n75_R3x3_0), .I2(n86_R3x3_5), .I3(n89_R3x3_2), .I4(n108_R3x3_3), .I5(1'b1));
  (* RLOC = "X6Y3", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hE8808000E8808000)) u133 (.O(n239_C0o5g_2),
    .I0(n64_R3x3_1), .I1(n75_R3x3_0), .I2(n86_R3x3_5), .I3(n89_R3x3_2), .I4(n108_R3x3_3), .I5(1'b0));
  (* RLOC = "X6Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u134 (.O6(n240_C1o2g_0), .O5(n241_C1o2g_1),
    .I0(a[6]), .I1(b[5]), .I2(n41_R3x3_2), .I3(n55_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u135 (.O6(n242_C1o2g_0), .O5(n243_C1o2g_1),
    .I0(a[3]), .I1(b[11]), .I2(n85_R3x3_4), .I3(n88_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u136 (.O6(n244_C1o2g_0), .O5(n245_C1o2g_1),
    .I0(a[15]), .I1(b[1]), .I2(n109_R3x3_4), .I3(n112_R3x3_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u137 (.O6(n246_C1o2g_0), .O5(n247_C1o2g_1),
    .I0(a[15]), .I1(b[2]), .I2(n91_R3x3_4), .I3(n110_R3x3_5), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u138 (.O6(n248_C1o2g_0), .O5(n249_C1o2g_1),
    .I0(a[3]), .I1(b[15]), .I2(n92_R3x3_5), .I3(n114_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u139 (.O6(n250_C1o2g_0), .O5(n251_C1o2g_1),
    .I0(a[4]), .I1(b[15]), .I2(n79_R3x3_4), .I3(n115_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u140 (.O6(n252_C1o2g_0), .O5(n253_C1o2g_1),
    .I0(a[9]), .I1(b[15]), .I2(n96_R3x3_3), .I3(n103_R3x3_4), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X6Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u141 (.O6(n254_C2o1g_0), .O5(n255_C2o1g_1),
    .I0(a[0]), .I1(b[3]), .I2(a[3]), .I3(b[0]), .I4(n18_R3x3_3), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u142 (.O6(n256_C2o1g_0), .O5(n257_C2o1g_1),
    .I0(a[2]), .I1(b[3]), .I2(a[3]), .I3(b[2]), .I4(n6_R2x3_1), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u143 (.O6(n258_C2o1g_0), .O5(n259_C2o1g_1),
    .I0(a[4]), .I1(b[1]), .I2(a[5]), .I3(b[0]), .I4(n20_R3x3_5), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u144 (.O6(n260_C2o1g_0), .O5(n261_C2o1g_1),
    .I0(a[3]), .I1(b[3]), .I2(a[4]), .I3(b[2]), .I4(n7_R2x3_2), .I5(1'b1));
  (* RLOC = "X6Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u145 (.O6(n262_C2o1g_0), .O5(n263_C2o1g_1),
    .I0(a[5]), .I1(b[1]), .I2(a[6]), .I3(b[0]), .I4(n33_R3x3_0), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u146 (.O6(n264_C2o1g_0), .O5(n265_C2o1g_1),
    .I0(a[0]), .I1(b[7]), .I2(a[4]), .I3(b[3]), .I4(n8_R2x3_3), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u147 (.O6(n266_C2o1g_0), .O5(n267_C2o1g_1),
    .I0(a[6]), .I1(b[1]), .I2(a[7]), .I3(b[0]), .I4(n34_R3x3_1), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u148 (.O6(n268_C2o1g_0), .O5(n269_C2o1g_1),
    .I0(a[0]), .I1(b[8]), .I2(a[1]), .I3(b[7]), .I4(n9_R2x3_4), .I5(1'b1));
  (* RLOC = "X6Y7", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u149 (.O6(n270_C2o1g_0), .O5(n271_C2o1g_1),
    .I0(a[7]), .I1(b[1]), .I2(a[8]), .I3(b[0]), .I4(n35_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u150 (.O6(n272_C2o1g_0), .O5(n273_C2o1g_1),
    .I0(a[0]), .I1(b[9]), .I2(a[1]), .I3(b[8]), .I4(n36_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u151 (.O6(n274_C2o1g_0), .O5(n275_C2o1g_1),
    .I0(a[8]), .I1(b[1]), .I2(a[9]), .I3(b[0]), .I4(n39_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u152 (.O6(n276_C2o1g_0), .O5(n277_C2o1g_1),
    .I0(a[1]), .I1(b[9]), .I2(a[5]), .I3(b[5]), .I4(n54_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u153 (.O6(n278_C2o1g_0), .O5(n279_C2o1g_1),
    .I0(a[8]), .I1(b[2]), .I2(a[10]), .I3(b[0]), .I4(n81_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u154 (.O6(n280_C2o1g_0), .O5(n281_C2o1g_1),
    .I0(a[8]), .I1(b[3]), .I2(a[11]), .I3(b[0]), .I4(n57_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u155 (.O6(n282_C2o1g_0), .O5(n283_C2o1g_1),
    .I0(a[7]), .I1(b[5]), .I2(a[8]), .I3(b[4]), .I4(n105_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u156 (.O6(n284_C2o1g_0), .O5(n285_C2o1g_1),
    .I0(a[3]), .I1(b[10]), .I2(a[8]), .I3(b[5]), .I4(n84_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u157 (.O6(n286_C2o1g_0), .O5(n287_C2o1g_1),
    .I0(a[4]), .I1(b[10]), .I2(a[8]), .I3(b[6]), .I4(n107_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u158 (.O6(n288_C2o1g_0), .O5(n289_C2o1g_1),
    .I0(a[4]), .I1(b[11]), .I2(a[15]), .I3(b[0]), .I4(n111_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u159 (.O6(n290_C2o1g_0), .O5(n291_C2o1g_1),
    .I0(a[11]), .I1(b[7]), .I2(a[15]), .I3(b[3]), .I4(n117_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u160 (.O6(n292_C2o1g_0), .O5(n293_C2o1g_1),
    .I0(a[11]), .I1(b[8]), .I2(a[15]), .I3(b[4]), .I4(n118_R3x3_1), .I5(1'b1));
  (* RLOC = "X7Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u161 (.O6(n294_C2o1g_0), .O5(n295_C2o1g_1),
    .I0(a[5]), .I1(b[15]), .I2(a[15]), .I3(b[5]), .I4(n119_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u162 (.O6(n296_C2o1g_0), .O5(n297_C2o1g_1),
    .I0(a[6]), .I1(b[15]), .I2(a[15]), .I3(b[6]), .I4(n93_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u163 (.O6(n298_C2o1g_0), .O5(n299_C2o1g_1),
    .I0(a[7]), .I1(b[15]), .I2(a[15]), .I3(b[7]), .I4(n101_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u164 (.O6(n300_C2o1g_0), .O5(n301_C2o1g_1),
    .I0(a[14]), .I1(b[9]), .I2(a[15]), .I3(b[8]), .I4(n95_R3x3_2), .I5(1'b1));
  (* RLOC = "X7Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u165 (.O6(n302_C2o1g_0), .O5(n303_C2o1g_1),
    .I0(a[14]), .I1(b[10]), .I2(a[15]), .I3(b[9]), .I4(n123_R3x3_0), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u166 (.O6(n304_C2o1g_0), .O5(n305_C2o1g_1),
    .I0(a[10]), .I1(b[15]), .I2(a[14]), .I3(b[11]), .I4(n2_R1x1_0), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u167 (.O6(n306_C2o1g_0), .O5(n307_C2o1g_1),
    .I0(a[11]), .I1(b[15]), .I2(a[15]), .I3(b[11]), .I4(n98_R3x3_5), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u168 (.O6(n308_C2o1g_0), .O5(n309_C2o1g_1),
    .I0(a[12]), .I1(b[15]), .I2(a[15]), .I3(b[12]), .I4(n126_R3x3_3), .I5(1'b1));
  (* RLOC = "X7Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87777888F8888000)) u169 (.O6(n310_C2o1g_0), .O5(n311_C2o1g_1),
    .I0(a[13]), .I1(b[15]), .I2(a[15]), .I3(b[13]), .I4(n127_R3x3_4), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'h8777788878887888)) u170 (.O(n312_C3o0g_0),
    .I0(a[1]), .I1(b[3]), .I2(a[3]), .I3(b[1]), .I4(a[4]), .I5(b[0]));
  (* RLOC = "X7Y5", U_SET = "sf_mult_16x16" *) LUT6 #(.INIT(64'hF888800080008000)) u171 (.O(n313_C3o0g_1),
    .I0(a[1]), .I1(b[3]), .I2(a[3]), .I3(b[1]), .I4(a[4]), .I5(b[0]));
  (* RLOC = "X1Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u172 (.O6(n314_ch1_7_p), .O5(n315_ch1_7_m),
    .I0(n51_R3x3_0), .I1(n261_C2o1g_1), .I2(n263_C2o1g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u173 (.O6(n316_ch1_8_p), .O5(n317_ch1_8_m),
    .I0(n51_R3x3_0), .I1(n261_C2o1g_1), .I2(n263_C2o1g_1), .I3(n52_R3x3_1), .I4(n265_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u174 (.O6(n318_ch1_9_p), .O5(n319_ch1_9_m),
    .I0(n52_R3x3_1), .I1(n265_C2o1g_1), .I2(n53_R3x3_2), .I3(n269_C2o1g_1), .I4(n271_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u175 (.O6(n320_ch1_10_p), .O5(n321_ch1_10_m),
    .I0(n53_R3x3_2), .I1(n269_C2o1g_1), .I2(n271_C2o1g_1), .I3(n155_sum0_10), .I4(n273_C2o1g_1), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u176 (.O6(n322_ch1_11_p), .O5(n323_ch1_11_m),
    .I0(n155_sum0_10), .I1(n273_C2o1g_1), .I2(n82_R3x3_1), .I3(n157_sum0_11), .I4(n240_C1o2g_0), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u177 (.O6(n324_ch1_12_p), .O5(n325_ch1_12_m),
    .I0(n82_R3x3_1), .I1(n157_sum0_11), .I2(n240_C1o2g_0), .I3(n159_sum0_12), .I4(n207_sum0_12), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u178 (.O6(n326_ch1_13_p), .O5(n327_ch1_13_m),
    .I0(n159_sum0_12), .I1(n207_sum0_12), .I2(n87_R3x3_0), .I3(n106_R3x3_1), .I4(n161_sum0_13), .I5(1'b1));
  (* RLOC = "X1Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u179 (.O6(n328_ch1_14_p), .O5(n329_ch1_14_m),
    .I0(n87_R3x3_0), .I1(n106_R3x3_1), .I2(n161_sum0_13), .I3(n163_sum0_14), .I4(n211_sum0_14), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u180 (.O6(n330_ch1_15_p), .O5(n331_ch1_15_m),
    .I0(n163_sum0_14), .I1(n211_sum0_14), .I2(n165_sum0_15), .I3(n213_sum0_15), .I4(n237_C0o5g_0), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u181 (.O6(n332_ch1_16_p), .O5(n333_ch1_16_m),
    .I0(n165_sum0_15), .I1(n213_sum0_15), .I2(n237_C0o5g_0), .I3(n167_sum0_16), .I4(n215_sum0_16), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u182 (.O6(n334_ch1_17_p), .O5(n335_ch1_17_m),
    .I0(n167_sum0_16), .I1(n215_sum0_16), .I2(n113_R3x3_2), .I3(n169_sum0_17), .I4(n217_sum0_17), .I5(1'b1));
  (* RLOC = "X1Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u183 (.O6(n336_ch1_18_p), .O5(n337_ch1_18_m),
    .I0(n113_R3x3_2), .I1(n169_sum0_17), .I2(n217_sum0_17), .I3(n171_sum0_18), .I4(n219_sum0_18), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u184 (.O6(n338_ch1_19_p), .O5(n339_ch1_19_m),
    .I0(n171_sum0_18), .I1(n219_sum0_18), .I2(n173_sum0_19), .I3(n221_sum0_19), .I4(n249_C1o2g_1), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u185 (.O6(n340_ch1_20_p), .O5(n341_ch1_20_m),
    .I0(n173_sum0_19), .I1(n221_sum0_19), .I2(n249_C1o2g_1), .I3(n175_sum0_20), .I4(n223_sum0_20), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u186 (.O6(n342_ch1_21_p), .O5(n343_ch1_21_m),
    .I0(n175_sum0_20), .I1(n223_sum0_20), .I2(n100_R3x3_1), .I3(n120_R3x3_3), .I4(n177_sum0_21), .I5(1'b1));
  (* RLOC = "X1Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u187 (.O6(n344_ch1_22_p), .O5(n345_ch1_22_m),
    .I0(n100_R3x3_1), .I1(n120_R3x3_3), .I2(n177_sum0_21), .I3(n121_R3x3_4), .I4(n179_sum0_22), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u188 (.O6(n346_ch1_23_p), .O5(n347_ch1_23_m),
    .I0(n121_R3x3_4), .I1(n179_sum0_22), .I2(n102_R3x3_3), .I3(n122_R3x3_5), .I4(n229_sum0_23), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u189 (.O6(n348_ch1_24_p), .O5(n349_ch1_24_m),
    .I0(n102_R3x3_3), .I1(n122_R3x3_5), .I2(n229_sum0_23), .I3(n231_sum0_24), .I4(n234_C0o2g_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u190 (.O6(n350_ch1_25_p), .O5(n351_ch1_25_m),
    .I0(n231_sum0_24), .I1(n234_C0o2g_1), .I2(n97_R3x3_4), .I3(n104_R3x3_5), .I4(n124_R3x3_1), .I5(1'b1));
  (* RLOC = "X1Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u191 (.O6(n352_ch1_26_p), .O5(n353_ch1_26_m),
    .I0(n97_R3x3_4), .I1(n104_R3x3_5), .I2(n124_R3x3_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X1Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u192 (.O6(n354_ch1_27_p), .O5(n355_ch1_27_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u193 (.O6(n398_ch1_5_p), .O5(n399_ch1_5_m),
    .I0(n256_C2o1g_0), .I1(n258_C2o1g_0), .I2(n313_C3o0g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u194 (.O6(n400_ch1_6_p), .O5(n401_ch1_6_m),
    .I0(n256_C2o1g_0), .I1(n258_C2o1g_0), .I2(n313_C3o0g_1), .I3(n257_C2o1g_1), .I4(n259_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u195 (.O6(n402_ch1_7_p), .O5(n403_ch1_7_m),
    .I0(n257_C2o1g_1), .I1(n259_C2o1g_1), .I2(n264_C2o1g_0), .I3(n266_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u196 (.O6(n404_ch1_8_p), .O5(n405_ch1_8_m),
    .I0(n264_C2o1g_0), .I1(n266_C2o1g_0), .I2(n267_C2o1g_1), .I3(n268_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u197 (.O6(n406_ch1_9_p), .O5(n407_ch1_9_m),
    .I0(n267_C2o1g_1), .I1(n268_C2o1g_0), .I2(n272_C2o1g_0), .I3(n274_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u198 (.O6(n408_ch1_10_p), .O5(n409_ch1_10_m),
    .I0(n272_C2o1g_0), .I1(n274_C2o1g_0), .I2(n275_C2o1g_1), .I3(n276_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u199 (.O6(n410_ch1_11_p), .O5(n411_ch1_11_m),
    .I0(n275_C2o1g_1), .I1(n276_C2o1g_0), .I2(n277_C2o1g_1), .I3(n279_C2o1g_1), .I4(n280_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u200 (.O6(n412_ch1_12_p), .O5(n413_ch1_12_m),
    .I0(n277_C2o1g_1), .I1(n279_C2o1g_1), .I2(n280_C2o1g_0), .I3(n241_C1o2g_1), .I4(n281_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u201 (.O6(n414_ch1_13_p), .O5(n415_ch1_13_m),
    .I0(n241_C1o2g_1), .I1(n281_C2o1g_1), .I2(n209_sum0_13), .I3(n283_C2o1g_1), .I4(n284_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u202 (.O6(n416_ch1_14_p), .O5(n417_ch1_14_m),
    .I0(n209_sum0_13), .I1(n283_C2o1g_1), .I2(n284_C2o1g_0), .I3(n242_C1o2g_0), .I4(n285_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u203 (.O6(n418_ch1_15_p), .O5(n419_ch1_15_m),
    .I0(n242_C1o2g_0), .I1(n285_C2o1g_1), .I2(n243_C1o2g_1), .I3(n287_C2o1g_1), .I4(n288_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u204 (.O6(n420_ch1_16_p), .O5(n421_ch1_16_m),
    .I0(n243_C1o2g_1), .I1(n287_C2o1g_1), .I2(n288_C2o1g_0), .I3(n238_C0o5g_1), .I4(n244_C1o2g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u205 (.O6(n422_ch1_17_p), .O5(n423_ch1_17_m),
    .I0(n238_C0o5g_1), .I1(n244_C1o2g_0), .I2(n239_C0o5g_2), .I3(n245_C1o2g_1), .I4(n246_C1o2g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u206 (.O6(n424_ch1_18_p), .O5(n425_ch1_18_m),
    .I0(n239_C0o5g_2), .I1(n245_C1o2g_1), .I2(n246_C1o2g_0), .I3(n247_C1o2g_1), .I4(n248_C1o2g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u207 (.O6(n426_ch1_19_p), .O5(n427_ch1_19_m),
    .I0(n247_C1o2g_1), .I1(n248_C1o2g_0), .I2(n250_C1o2g_0), .I3(n291_C2o1g_1), .I4(n292_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u208 (.O6(n428_ch1_20_p), .O5(n429_ch1_20_m),
    .I0(n250_C1o2g_0), .I1(n291_C2o1g_1), .I2(n292_C2o1g_0), .I3(n251_C1o2g_1), .I4(n293_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u209 (.O6(n430_ch1_21_p), .O5(n431_ch1_21_m),
    .I0(n251_C1o2g_1), .I1(n293_C2o1g_1), .I2(n225_sum0_21), .I3(n295_C2o1g_1), .I4(n296_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u210 (.O6(n432_ch1_22_p), .O5(n433_ch1_22_m),
    .I0(n225_sum0_21), .I1(n295_C2o1g_1), .I2(n296_C2o1g_0), .I3(n227_sum0_22), .I4(n297_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u211 (.O6(n434_ch1_23_p), .O5(n435_ch1_23_m),
    .I0(n227_sum0_22), .I1(n297_C2o1g_1), .I2(n233_C0o2g_0), .I3(n299_C2o1g_1), .I4(n300_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u212 (.O6(n436_ch1_24_p), .O5(n437_ch1_24_m),
    .I0(n233_C0o2g_0), .I1(n299_C2o1g_1), .I2(n300_C2o1g_0), .I3(n252_C1o2g_0), .I4(n301_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u213 (.O6(n438_ch1_25_p), .O5(n439_ch1_25_m),
    .I0(n252_C1o2g_0), .I1(n301_C2o1g_1), .I2(n253_C1o2g_1), .I3(n303_C2o1g_1), .I4(n304_C2o1g_0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u214 (.O6(n440_ch1_26_p), .O5(n441_ch1_26_m),
    .I0(n253_C1o2g_1), .I1(n303_C2o1g_1), .I2(n304_C2o1g_0), .I3(n125_R3x3_2), .I4(n305_C2o1g_1), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8778877888888888)) u215 (.O6(n442_ch1_27_p), .O5(n443_ch1_27_m),
    .I0(n125_R3x3_2), .I1(n305_C2o1g_1), .I2(n307_C2o1g_1), .I3(n308_C2o1g_0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h8888888888888888)) u216 (.O6(n444_ch1_28_p), .O5(n445_ch1_28_m),
    .I0(n307_C2o1g_1), .I1(n308_C2o1g_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X2Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h0000000000000000)) u217 (.O6(n446_ch1_29_p), .O5(n447_ch1_29_m),
    .I0(1'b0), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h6666666688888888)) u218 (.O6(n498_C0o2g_0), .O5(n499_C0o2g_1),
    .I0(n5_R2x3_0), .I1(n19_R3x3_4), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X7Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u219 (.O6(n500_C1o2g_0), .O5(n501_C1o2g_1),
    .I0(a[15]), .I1(b[14]), .I2(n235_C0o2g_0), .I3(n311_C2o1g_1), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h9696969600000000)) u220 (.O6(n502_ch2_4_p), .O5(n503_ch2_4_m),
    .I0(n255_C2o1g_1), .I1(n312_C3o0g_0), .I2(n498_C0o2g_0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u221 (.O6(n504_ch2_5_p), .O5(n505_ch2_5_m),
    .I0(n255_C2o1g_1), .I1(n312_C3o0g_0), .I2(n498_C0o2g_0), .I3(n448_sum1_5), .I4(n499_C0o2g_1), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u222 (.O6(n506_ch2_6_p), .O5(n507_ch2_6_m),
    .I0(n448_sum1_5), .I1(n499_C0o2g_1), .I2(n260_C2o1g_0), .I3(n262_C2o1g_0), .I4(n450_sum1_6), .I5(1'b1));
  (* RLOC = "X3Y0", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u223 (.O6(n508_ch2_7_p), .O5(n509_ch2_7_m),
    .I0(n260_C2o1g_0), .I1(n262_C2o1g_0), .I2(n450_sum1_6), .I3(n356_sum1_7), .I4(n452_sum1_7), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u224 (.O6(n510_ch2_8_p), .O5(n511_ch2_8_m),
    .I0(n356_sum1_7), .I1(n452_sum1_7), .I2(n270_C2o1g_0), .I3(n358_sum1_8), .I4(n454_sum1_8), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u225 (.O6(n512_ch2_9_p), .O5(n513_ch2_9_m),
    .I0(n270_C2o1g_0), .I1(n358_sum1_8), .I2(n454_sum1_8), .I3(n360_sum1_9), .I4(n456_sum1_9), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u226 (.O6(n514_ch2_10_p), .O5(n515_ch2_10_m),
    .I0(n360_sum1_9), .I1(n456_sum1_9), .I2(n278_C2o1g_0), .I3(n362_sum1_10), .I4(n458_sum1_10), .I5(1'b1));
  (* RLOC = "X3Y1", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u227 (.O6(n516_ch2_11_p), .O5(n517_ch2_11_m),
    .I0(n278_C2o1g_0), .I1(n362_sum1_10), .I2(n458_sum1_10), .I3(n364_sum1_11), .I4(n460_sum1_11), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u228 (.O6(n518_ch2_12_p), .O5(n519_ch2_12_m),
    .I0(n364_sum1_11), .I1(n460_sum1_11), .I2(n282_C2o1g_0), .I3(n366_sum1_12), .I4(n462_sum1_12), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u229 (.O6(n520_ch2_13_p), .O5(n521_ch2_13_m),
    .I0(n282_C2o1g_0), .I1(n366_sum1_12), .I2(n462_sum1_12), .I3(n368_sum1_13), .I4(n464_sum1_13), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u230 (.O6(n522_ch2_14_p), .O5(n523_ch2_14_m),
    .I0(n368_sum1_13), .I1(n464_sum1_13), .I2(n286_C2o1g_0), .I3(n370_sum1_14), .I4(n466_sum1_14), .I5(1'b1));
  (* RLOC = "X3Y2", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u231 (.O6(n524_ch2_15_p), .O5(n525_ch2_15_m),
    .I0(n286_C2o1g_0), .I1(n370_sum1_14), .I2(n466_sum1_14), .I3(n372_sum1_15), .I4(n468_sum1_15), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u232 (.O6(n526_ch2_16_p), .O5(n527_ch2_16_m),
    .I0(n372_sum1_15), .I1(n468_sum1_15), .I2(n289_C2o1g_1), .I3(n374_sum1_16), .I4(n470_sum1_16), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u233 (.O6(n528_ch2_17_p), .O5(n529_ch2_17_m),
    .I0(n289_C2o1g_1), .I1(n374_sum1_16), .I2(n470_sum1_16), .I3(n376_sum1_17), .I4(n472_sum1_17), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u234 (.O6(n530_ch2_18_p), .O5(n531_ch2_18_m),
    .I0(n376_sum1_17), .I1(n472_sum1_17), .I2(n290_C2o1g_0), .I3(n378_sum1_18), .I4(n474_sum1_18), .I5(1'b1));
  (* RLOC = "X3Y3", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u235 (.O6(n532_ch2_19_p), .O5(n533_ch2_19_m),
    .I0(n290_C2o1g_0), .I1(n378_sum1_18), .I2(n474_sum1_18), .I3(n380_sum1_19), .I4(n476_sum1_19), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u236 (.O6(n534_ch2_20_p), .O5(n535_ch2_20_m),
    .I0(n380_sum1_19), .I1(n476_sum1_19), .I2(n294_C2o1g_0), .I3(n382_sum1_20), .I4(n478_sum1_20), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u237 (.O6(n536_ch2_21_p), .O5(n537_ch2_21_m),
    .I0(n294_C2o1g_0), .I1(n382_sum1_20), .I2(n478_sum1_20), .I3(n384_sum1_21), .I4(n480_sum1_21), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u238 (.O6(n538_ch2_22_p), .O5(n539_ch2_22_m),
    .I0(n384_sum1_21), .I1(n480_sum1_21), .I2(n298_C2o1g_0), .I3(n386_sum1_22), .I4(n482_sum1_22), .I5(1'b1));
  (* RLOC = "X3Y4", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u239 (.O6(n540_ch2_23_p), .O5(n541_ch2_23_m),
    .I0(n298_C2o1g_0), .I1(n386_sum1_22), .I2(n482_sum1_22), .I3(n388_sum1_23), .I4(n484_sum1_23), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u240 (.O6(n542_ch2_24_p), .O5(n543_ch2_24_m),
    .I0(n388_sum1_23), .I1(n484_sum1_23), .I2(n302_C2o1g_0), .I3(n390_sum1_24), .I4(n486_sum1_24), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u241 (.O6(n544_ch2_25_p), .O5(n545_ch2_25_m),
    .I0(n302_C2o1g_0), .I1(n390_sum1_24), .I2(n486_sum1_24), .I3(n392_sum1_25), .I4(n488_sum1_25), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u242 (.O6(n546_ch2_26_p), .O5(n547_ch2_26_m),
    .I0(n392_sum1_25), .I1(n488_sum1_25), .I2(n306_C2o1g_0), .I3(n394_sum1_26), .I4(n490_sum1_26), .I5(1'b1));
  (* RLOC = "X3Y5", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u243 (.O6(n548_ch2_27_p), .O5(n549_ch2_27_m),
    .I0(n306_C2o1g_0), .I1(n394_sum1_26), .I2(n490_sum1_26), .I3(n396_sum1_27), .I4(n492_sum1_27), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u244 (.O6(n550_ch2_28_p), .O5(n551_ch2_28_m),
    .I0(n396_sum1_27), .I1(n492_sum1_27), .I2(n309_C2o1g_1), .I3(n310_C2o1g_0), .I4(n494_sum1_28), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE81717E8E8E8E8E8)) u245 (.O6(n552_ch2_29_p), .O5(n553_ch2_29_m),
    .I0(n309_C2o1g_1), .I1(n310_C2o1g_0), .I2(n494_sum1_28), .I3(n496_sum1_29), .I4(n500_C1o2g_0), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'h7887877888888888)) u246 (.O6(n554_ch2_30_p), .O5(n555_ch2_30_m),
    .I0(n496_sum1_29), .I1(n500_C1o2g_0), .I2(n4_R2x1_1), .I3(n236_C0o2g_1), .I4(n501_C1o2g_1), .I5(1'b1));
  (* RLOC = "X3Y6", U_SET = "sf_mult_16x16" *) LUT6_2 #(.INIT(64'hE8E8E8E8E8E8E8E8)) u247 (.O6(n556_ch2_31_p), .O5(n557_ch2_31_m),
    .I0(n4_R2x1_1), .I1(n236_C0o2g_1), .I2(n501_C1o2g_1), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_10_11_0 (
    .CO({n162_co0_13,n160_co0_12,n158_co0_11,n156_co0_10}), .O({n161_sum0_13,n159_sum0_12,n157_sum0_11,n155_sum0_10}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n136_ch0_13_m,n134_ch0_12_m,n132_ch0_11_m,n130_ch0_10_m}), .S({n135_ch0_13_p,n133_ch0_12_p,n131_ch0_11_p,n129_ch0_10_p}));
  (* RLOC = "X0Y1", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_10_11_4 (
    .CO({n170_co0_17,n168_co0_16,n166_co0_15,n164_co0_14}), .O({n169_sum0_17,n167_sum0_16,n165_sum0_15,n163_sum0_14}),
    .CI(n162_co0_13), .CYINIT(1'b0), .DI({n144_ch0_17_m,n142_ch0_16_m,n140_ch0_15_m,n138_ch0_14_m}), .S({n143_ch0_17_p,n141_ch0_16_p,n139_ch0_15_p,n137_ch0_14_p}));
  (* RLOC = "X0Y2", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_10_11_8 (
    .CO({n178_co0_21,n176_co0_20,n174_co0_19,n172_co0_18}), .O({n177_sum0_21,n175_sum0_20,n173_sum0_19,n171_sum0_18}),
    .CI(n170_co0_17), .CYINIT(1'b0), .DI({n152_ch0_21_m,n150_ch0_20_m,n148_ch0_19_m,n146_ch0_18_m}), .S({n151_ch0_21_p,n149_ch0_20_p,n147_ch0_19_p,n145_ch0_18_p}));
  wire cy_0_10_11_12_pad_o1, cy_0_10_11_12_pad_c1;
  wire cy_0_10_11_12_pad_o2, cy_0_10_11_12_pad_c2;
  wire cy_0_10_11_12_pad_o3, cy_0_10_11_12_pad_c3;
  (* RLOC = "X0Y3", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_10_11_12 (
    .CO({cy_0_10_11_12_pad_c3,cy_0_10_11_12_pad_c2,cy_0_10_11_12_pad_c1,n180_co0_22}), .O({cy_0_10_11_12_pad_o3,cy_0_10_11_12_pad_o2,cy_0_10_11_12_pad_o1,n179_sum0_22}),
    .CI(n178_co0_21), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n154_ch0_22_m}), .S({n3_R2x1_0,n2_R1x1_0,n1_R1x1_0,n153_ch0_22_p}));
  (* RLOC = "X0Y4", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_12_11_0 (
    .CO({n214_co0_15,n212_co0_14,n210_co0_13,n208_co0_12}), .O({n213_sum0_15,n211_sum0_14,n209_sum0_13,n207_sum0_12}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n188_ch0_15_m,n186_ch0_14_m,n184_ch0_13_m,n182_ch0_12_m}), .S({n187_ch0_15_p,n185_ch0_14_p,n183_ch0_13_p,n181_ch0_12_p}));
  (* RLOC = "X0Y5", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_12_11_4 (
    .CO({n222_co0_19,n220_co0_18,n218_co0_17,n216_co0_16}), .O({n221_sum0_19,n219_sum0_18,n217_sum0_17,n215_sum0_16}),
    .CI(n214_co0_15), .CYINIT(1'b0), .DI({n196_ch0_19_m,n194_ch0_18_m,n192_ch0_17_m,n190_ch0_16_m}), .S({n195_ch0_19_p,n193_ch0_18_p,n191_ch0_17_p,n189_ch0_16_p}));
  (* RLOC = "X0Y6", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_12_11_8 (
    .CO({n230_co0_23,n228_co0_22,n226_co0_21,n224_co0_20}), .O({n229_sum0_23,n227_sum0_22,n225_sum0_21,n223_sum0_20}),
    .CI(n222_co0_19), .CYINIT(1'b0), .DI({n204_ch0_23_m,n202_ch0_22_m,n200_ch0_21_m,n198_ch0_20_m}), .S({n203_ch0_23_p,n201_ch0_22_p,n199_ch0_21_p,n197_ch0_20_p}));
  wire cy_0_12_11_12_pad_o1, cy_0_12_11_12_pad_c1;
  wire cy_0_12_11_12_pad_o2, cy_0_12_11_12_pad_c2;
  wire cy_0_12_11_12_pad_o3, cy_0_12_11_12_pad_c3;
  (* RLOC = "X0Y7", U_SET = "sf_mult_16x16" *) CARRY4 cy_0_12_11_12 (
    .CO({cy_0_12_11_12_pad_c3,cy_0_12_11_12_pad_c2,cy_0_12_11_12_pad_c1,n232_co0_24}), .O({cy_0_12_11_12_pad_o3,cy_0_12_11_12_pad_o2,cy_0_12_11_12_pad_o1,n231_sum0_24}),
    .CI(n230_co0_23), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n206_ch0_24_m}), .S({n9_R2x3_4,n7_R2x3_2,n5_R2x3_0,n205_ch0_24_p}));
  (* RLOC = "X1Y0", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_0 (
    .CO({n363_co1_10,n361_co1_9,n359_co1_8,n357_co1_7}), .O({n362_sum1_10,n360_sum1_9,n358_sum1_8,n356_sum1_7}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n321_ch1_10_m,n319_ch1_9_m,n317_ch1_8_m,n315_ch1_7_m}), .S({n320_ch1_10_p,n318_ch1_9_p,n316_ch1_8_p,n314_ch1_7_p}));
  (* RLOC = "X1Y1", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_4 (
    .CO({n371_co1_14,n369_co1_13,n367_co1_12,n365_co1_11}), .O({n370_sum1_14,n368_sum1_13,n366_sum1_12,n364_sum1_11}),
    .CI(n363_co1_10), .CYINIT(1'b0), .DI({n329_ch1_14_m,n327_ch1_13_m,n325_ch1_12_m,n323_ch1_11_m}), .S({n328_ch1_14_p,n326_ch1_13_p,n324_ch1_12_p,n322_ch1_11_p}));
  (* RLOC = "X1Y2", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_8 (
    .CO({n379_co1_18,n377_co1_17,n375_co1_16,n373_co1_15}), .O({n378_sum1_18,n376_sum1_17,n374_sum1_16,n372_sum1_15}),
    .CI(n371_co1_14), .CYINIT(1'b0), .DI({n337_ch1_18_m,n335_ch1_17_m,n333_ch1_16_m,n331_ch1_15_m}), .S({n336_ch1_18_p,n334_ch1_17_p,n332_ch1_16_p,n330_ch1_15_p}));
  (* RLOC = "X1Y3", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_12 (
    .CO({n387_co1_22,n385_co1_21,n383_co1_20,n381_co1_19}), .O({n386_sum1_22,n384_sum1_21,n382_sum1_20,n380_sum1_19}),
    .CI(n379_co1_18), .CYINIT(1'b0), .DI({n345_ch1_22_m,n343_ch1_21_m,n341_ch1_20_m,n339_ch1_19_m}), .S({n344_ch1_22_p,n342_ch1_21_p,n340_ch1_20_p,n338_ch1_19_p}));
  (* RLOC = "X1Y4", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_16 (
    .CO({n395_co1_26,n393_co1_25,n391_co1_24,n389_co1_23}), .O({n394_sum1_26,n392_sum1_25,n390_sum1_24,n388_sum1_23}),
    .CI(n387_co1_22), .CYINIT(1'b0), .DI({n353_ch1_26_m,n351_ch1_25_m,n349_ch1_24_m,n347_ch1_23_m}), .S({n352_ch1_26_p,n350_ch1_25_p,n348_ch1_24_p,n346_ch1_23_p}));
  wire cy_1_7_19_20_pad_o1, cy_1_7_19_20_pad_c1;
  wire cy_1_7_19_20_pad_o2, cy_1_7_19_20_pad_c2;
  wire cy_1_7_19_20_pad_o3, cy_1_7_19_20_pad_c3;
  (* RLOC = "X1Y5", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_7_19_20 (
    .CO({cy_1_7_19_20_pad_c3,cy_1_7_19_20_pad_c2,cy_1_7_19_20_pad_c1,n397_co1_27}), .O({cy_1_7_19_20_pad_o3,cy_1_7_19_20_pad_o2,cy_1_7_19_20_pad_o1,n396_sum1_27}),
    .CI(n395_co1_26), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n355_ch1_27_m}), .S({n14_R3x2_4,n12_R3x2_2,n10_R3x2_0,n354_ch1_27_p}));
  (* RLOC = "X2Y0", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_0 (
    .CO({n455_co1_8,n453_co1_7,n451_co1_6,n449_co1_5}), .O({n454_sum1_8,n452_sum1_7,n450_sum1_6,n448_sum1_5}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n405_ch1_8_m,n403_ch1_7_m,n401_ch1_6_m,n399_ch1_5_m}), .S({n404_ch1_8_p,n402_ch1_7_p,n400_ch1_6_p,n398_ch1_5_p}));
  (* RLOC = "X2Y1", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_4 (
    .CO({n463_co1_12,n461_co1_11,n459_co1_10,n457_co1_9}), .O({n462_sum1_12,n460_sum1_11,n458_sum1_10,n456_sum1_9}),
    .CI(n455_co1_8), .CYINIT(1'b0), .DI({n413_ch1_12_m,n411_ch1_11_m,n409_ch1_10_m,n407_ch1_9_m}), .S({n412_ch1_12_p,n410_ch1_11_p,n408_ch1_10_p,n406_ch1_9_p}));
  (* RLOC = "X2Y2", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_8 (
    .CO({n471_co1_16,n469_co1_15,n467_co1_14,n465_co1_13}), .O({n470_sum1_16,n468_sum1_15,n466_sum1_14,n464_sum1_13}),
    .CI(n463_co1_12), .CYINIT(1'b0), .DI({n421_ch1_16_m,n419_ch1_15_m,n417_ch1_14_m,n415_ch1_13_m}), .S({n420_ch1_16_p,n418_ch1_15_p,n416_ch1_14_p,n414_ch1_13_p}));
  (* RLOC = "X2Y3", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_12 (
    .CO({n479_co1_20,n477_co1_19,n475_co1_18,n473_co1_17}), .O({n478_sum1_20,n476_sum1_19,n474_sum1_18,n472_sum1_17}),
    .CI(n471_co1_16), .CYINIT(1'b0), .DI({n429_ch1_20_m,n427_ch1_19_m,n425_ch1_18_m,n423_ch1_17_m}), .S({n428_ch1_20_p,n426_ch1_19_p,n424_ch1_18_p,n422_ch1_17_p}));
  (* RLOC = "X2Y4", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_16 (
    .CO({n487_co1_24,n485_co1_23,n483_co1_22,n481_co1_21}), .O({n486_sum1_24,n484_sum1_23,n482_sum1_22,n480_sum1_21}),
    .CI(n479_co1_20), .CYINIT(1'b0), .DI({n437_ch1_24_m,n435_ch1_23_m,n433_ch1_22_m,n431_ch1_21_m}), .S({n436_ch1_24_p,n434_ch1_23_p,n432_ch1_22_p,n430_ch1_21_p}));
  (* RLOC = "X2Y5", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_20 (
    .CO({n495_co1_28,n493_co1_27,n491_co1_26,n489_co1_25}), .O({n494_sum1_28,n492_sum1_27,n490_sum1_26,n488_sum1_25}),
    .CI(n487_co1_24), .CYINIT(1'b0), .DI({n445_ch1_28_m,n443_ch1_27_m,n441_ch1_26_m,n439_ch1_25_m}), .S({n444_ch1_28_p,n442_ch1_27_p,n440_ch1_26_p,n438_ch1_25_p}));
  wire cy_1_5_23_24_pad_o1, cy_1_5_23_24_pad_c1;
  wire cy_1_5_23_24_pad_o2, cy_1_5_23_24_pad_c2;
  wire cy_1_5_23_24_pad_o3, cy_1_5_23_24_pad_c3;
  (* RLOC = "X2Y6", U_SET = "sf_mult_16x16" *) CARRY4 cy_1_5_23_24 (
    .CO({cy_1_5_23_24_pad_c3,cy_1_5_23_24_pad_c2,cy_1_5_23_24_pad_c1,n497_co1_29}), .O({cy_1_5_23_24_pad_o3,cy_1_5_23_24_pad_o2,cy_1_5_23_24_pad_o1,n496_sum1_29}),
    .CI(n495_co1_28), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n447_ch1_29_m}), .S({n18_R3x3_3,n17_R3x3_2,n15_R3x3_0,n446_ch1_29_p}));
  (* RLOC = "X3Y0", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_0 (
    .CO({n565_co2_7,n563_co2_6,n561_co2_5,n559_co2_4}), .O({n564_sum2_7,n562_sum2_6,n560_sum2_5,n558_sum2_4}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n509_ch2_7_m,n507_ch2_6_m,n505_ch2_5_m,n503_ch2_4_m}), .S({n508_ch2_7_p,n506_ch2_6_p,n504_ch2_5_p,n502_ch2_4_p}));
  (* RLOC = "X3Y1", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_4 (
    .CO({n573_co2_11,n571_co2_10,n569_co2_9,n567_co2_8}), .O({n572_sum2_11,n570_sum2_10,n568_sum2_9,n566_sum2_8}),
    .CI(n565_co2_7), .CYINIT(1'b0), .DI({n517_ch2_11_m,n515_ch2_10_m,n513_ch2_9_m,n511_ch2_8_m}), .S({n516_ch2_11_p,n514_ch2_10_p,n512_ch2_9_p,n510_ch2_8_p}));
  (* RLOC = "X3Y2", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_8 (
    .CO({n581_co2_15,n579_co2_14,n577_co2_13,n575_co2_12}), .O({n580_sum2_15,n578_sum2_14,n576_sum2_13,n574_sum2_12}),
    .CI(n573_co2_11), .CYINIT(1'b0), .DI({n525_ch2_15_m,n523_ch2_14_m,n521_ch2_13_m,n519_ch2_12_m}), .S({n524_ch2_15_p,n522_ch2_14_p,n520_ch2_13_p,n518_ch2_12_p}));
  (* RLOC = "X3Y3", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_12 (
    .CO({n589_co2_19,n587_co2_18,n585_co2_17,n583_co2_16}), .O({n588_sum2_19,n586_sum2_18,n584_sum2_17,n582_sum2_16}),
    .CI(n581_co2_15), .CYINIT(1'b0), .DI({n533_ch2_19_m,n531_ch2_18_m,n529_ch2_17_m,n527_ch2_16_m}), .S({n532_ch2_19_p,n530_ch2_18_p,n528_ch2_17_p,n526_ch2_16_p}));
  (* RLOC = "X3Y4", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_16 (
    .CO({n597_co2_23,n595_co2_22,n593_co2_21,n591_co2_20}), .O({n596_sum2_23,n594_sum2_22,n592_sum2_21,n590_sum2_20}),
    .CI(n589_co2_19), .CYINIT(1'b0), .DI({n541_ch2_23_m,n539_ch2_22_m,n537_ch2_21_m,n535_ch2_20_m}), .S({n540_ch2_23_p,n538_ch2_22_p,n536_ch2_21_p,n534_ch2_20_p}));
  (* RLOC = "X3Y5", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_20 (
    .CO({n605_co2_27,n603_co2_26,n601_co2_25,n599_co2_24}), .O({n604_sum2_27,n602_sum2_26,n600_sum2_25,n598_sum2_24}),
    .CI(n597_co2_23), .CYINIT(1'b0), .DI({n549_ch2_27_m,n547_ch2_26_m,n545_ch2_25_m,n543_ch2_24_m}), .S({n548_ch2_27_p,n546_ch2_26_p,n544_ch2_25_p,n542_ch2_24_p}));
  (* RLOC = "X3Y6", U_SET = "sf_mult_16x16" *) CARRY4 cy_2_4_27_24 (
    .CO({n613_co2_31,n611_co2_30,n609_co2_29,n607_co2_28}), .O({n612_sum2_31,n610_sum2_30,n608_sum2_29,n606_sum2_28}),
    .CI(n605_co2_27), .CYINIT(1'b0), .DI({n557_ch2_31_m,n555_ch2_30_m,n553_ch2_29_m,n551_ch2_28_m}), .S({n556_ch2_31_p,n554_ch2_30_p,n552_ch2_29_p,n550_ch2_28_p}));
  assign r[0] = n15_R3x3_0;
  assign r[1] = n16_R3x3_1;
  assign r[2] = n17_R3x3_2;
  assign r[3] = n254_C2o1g_0;
  assign r[4] = n558_sum2_4;
  assign r[5] = n560_sum2_5;
  assign r[6] = n562_sum2_6;
  assign r[7] = n564_sum2_7;
  assign r[8] = n566_sum2_8;
  assign r[9] = n568_sum2_9;
  assign r[10] = n570_sum2_10;
  assign r[11] = n572_sum2_11;
  assign r[12] = n574_sum2_12;
  assign r[13] = n576_sum2_13;
  assign r[14] = n578_sum2_14;
  assign r[15] = n580_sum2_15;
  assign r[16] = n582_sum2_16;
  assign r[17] = n584_sum2_17;
  assign r[18] = n586_sum2_18;
  assign r[19] = n588_sum2_19;
  assign r[20] = n590_sum2_20;
  assign r[21] = n592_sum2_21;
  assign r[22] = n594_sum2_22;
  assign r[23] = n596_sum2_23;
  assign r[24] = n598_sum2_24;
  assign r[25] = n600_sum2_25;
  assign r[26] = n602_sum2_26;
  assign r[27] = n604_sum2_27;
  assign r[28] = n606_sum2_28;
  assign r[29] = n608_sum2_29;
  assign r[30] = n610_sum2_30;
  assign r[31] = n612_sum2_31;
endmodule
