// SliceForge: ILP-based slice-granular multiplier
// 4 x 4, 12 LUT sites, 2 CARRY4
module sfl_rpm_mult_4x4 (
  input  wire [3:0] a,
  input  wire [3:0] b,
  output wire [7:0] r);
  wire n1_R1x2_0;
  wire n2_R1x2_1;
  wire n3_R2x1_0;
  wire n4_R2x1_1;
  wire n5_R3x3_0;
  wire n6_R3x3_1;
  wire n7_R3x3_2;
  wire n8_R3x3_3;
  wire n9_R3x3_4;
  wire n10_R3x3_5;
  wire n11_ch0_3_p;
  wire n12_ch0_3_m;
  wire n13_ch0_4_p;
  wire n14_ch0_4_m;
  wire n15_ch0_5_p;
  wire n16_ch0_5_m;
  wire n17_ch0_6_p;
  wire n18_ch0_6_m;
  wire n19_ch0_7_p;
  wire n20_sum0_3;
  wire n21_co0_3;
  wire n22_sum0_4;
  wire n23_co0_4;
  wire n24_sum0_5;
  wire n25_co0_5;
  wire n26_sum0_6;
  wire n27_co0_6;
  wire n28_sum0_7;
  wire n29_co0_7;
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'h88888888A0A0A0A0)) u0 (.O6(n1_R1x2_0), .O5(n2_R1x2_1),
    .I0(a[3]), .I1(b[1]), .I2(b[2]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A0C0C0C0C0)) u1 (.O6(n3_R2x1_0), .O5(n4_R2x1_1),
    .I0(a[0]), .I1(a[1]), .I2(b[3]), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u2 (.O6(n5_R3x3_0), .O5(n6_R3x3_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_4x4" *) LUT6 #(.INIT(64'h1E665AAAB4CCF000)) u3 (.O(n7_R3x3_2),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_4x4" *) LUT6 #(.INIT(64'h54B46CCC38F00000)) u4 (.O(n8_R3x3_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_4x4" *) LUT6 #(.INIT(64'h983870F0C0000000)) u5 (.O(n9_R3x3_4),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y2", U_SET = "sfl_rpm_mult_4x4" *) LUT6 #(.INIT(64'hE0C0800000000000)) u6 (.O(n10_R3x3_5),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(b[2]));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'h87788778F880F880)) u7 (.O6(n11_ch0_3_p), .O5(n12_ch0_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n3_R2x1_0), .I3(n8_R3x3_3), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'h69966996E8E8E8E8)) u8 (.O6(n13_ch0_4_p), .O5(n14_ch0_4_m),
    .I0(n1_R1x2_0), .I1(n4_R2x1_1), .I2(n9_R3x3_4), .I3(n12_ch0_3_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u9 (.O6(n15_ch0_5_p), .O5(n16_ch0_5_m),
    .I0(a[2]), .I1(b[3]), .I2(n2_R1x2_1), .I3(n10_R3x3_5), .I4(n14_ch0_4_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_4x4" *) LUT6_2 #(.INIT(64'h7878787800000000)) u10 (.O6(n17_ch0_6_p), .O5(n18_ch0_6_m),
    .I0(a[3]), .I1(b[3]), .I2(n16_ch0_5_m), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_4x4" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u11 (.O(n19_ch0_7_p),
    .I0(n18_ch0_6_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfl_rpm_mult_4x4" *) CARRY4 cy_0_3_4_0 (
    .CO({n27_co0_6,n25_co0_5,n23_co0_4,n21_co0_3}), .O({n26_sum0_6,n24_sum0_5,n22_sum0_4,n20_sum0_3}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n16_ch0_5_m,n14_ch0_4_m,n12_ch0_3_m,1'b0}), .S({n17_ch0_6_p,n15_ch0_5_p,n13_ch0_4_p,n11_ch0_3_p}));
  wire cy_0_3_4_4_pad_o1, cy_0_3_4_4_pad_c1;
  wire cy_0_3_4_4_pad_o2, cy_0_3_4_4_pad_c2;
  wire cy_0_3_4_4_pad_o3, cy_0_3_4_4_pad_c3;
  (* RLOC = "X0Y1", U_SET = "sfl_rpm_mult_4x4" *) CARRY4 cy_0_3_4_4 (
    .CO({cy_0_3_4_4_pad_c3,cy_0_3_4_4_pad_c2,cy_0_3_4_4_pad_c1,n29_co0_7}), .O({cy_0_3_4_4_pad_o3,cy_0_3_4_4_pad_o2,cy_0_3_4_4_pad_o1,n28_sum0_7}),
    .CI(n27_co0_6), .CYINIT(1'b0), .DI({1'b0,1'b0,1'b0,n18_ch0_6_m}), .S({n5_R3x3_0,n3_R2x1_0,n1_R1x2_0,n19_ch0_7_p}));
  assign r[0] = n5_R3x3_0;
  assign r[1] = n6_R3x3_1;
  assign r[2] = n7_R3x3_2;
  assign r[3] = n20_sum0_3;
  assign r[4] = n22_sum0_4;
  assign r[5] = n24_sum0_5;
  assign r[6] = n26_sum0_6;
  assign r[7] = n28_sum0_7;
endmodule
