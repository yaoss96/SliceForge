// SliceForge: ILP-based slice-granular multiplier
// 4 x 4, 12 LUT sites, 2 CARRY4
module sfd_mult_4x4 (
  input  wire [3:0] a,
  input  wire [3:0] b,
  output wire [7:0] r);
  wire n1_R3x2_0;
  wire n2_R3x2_1;
  wire n3_R3x2_2;
  wire n4_R3x2_3;
  wire n5_R3x2_4;
  wire n6_R3x2_0;
  wire n7_R3x2_1;
  wire n8_R3x2_2;
  wire n9_R3x2_3;
  wire n10_R3x2_4;
  wire n11_ch0_2_p;
  wire n12_ch0_2_m;
  wire n13_ch0_3_p;
  wire n14_ch0_3_m;
  wire n15_ch0_4_p;
  wire n16_ch0_4_m;
  wire n17_ch0_5_p;
  wire n18_ch0_5_m;
  wire n19_ch0_6_p;
  wire n20_ch0_6_m;
  wire n21_ch0_7_p;
  wire n22_sum0_2;
  wire n23_co0_2;
  wire n24_sum0_3;
  wire n25_co0_3;
  wire n26_sum0_4;
  wire n27_co0_4;
  wire n28_sum0_5;
  wire n29_co0_5;
  wire n30_sum0_6;
  wire n31_co0_6;
  wire n32_sum0_7;
  wire n33_co0_7;
  (* RLOC = "X0Y1", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u0 (.O6(n1_R3x2_0), .O5(n2_R3x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u1 (.O6(n3_R3x2_2), .O5(n4_R3x2_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[0]), .I4(b[1]), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_4x4" *) LUT6 #(.INIT(64'h8000800080008000)) u2 (.O(n5_R3x2_4),
    .I0(a[1]), .I1(a[2]), .I2(b[0]), .I3(b[1]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'hA0A0A0A06AC06AC0)) u3 (.O6(n6_R3x2_0), .O5(n7_R3x2_1),
    .I0(a[0]), .I1(a[1]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'hB4CCF00038F00000)) u4 (.O6(n8_R3x2_2), .O5(n9_R3x2_3),
    .I0(a[0]), .I1(a[1]), .I2(a[2]), .I3(b[2]), .I4(b[3]), .I5(1'b1));
  (* RLOC = "X0Y2", U_SET = "sfd_mult_4x4" *) LUT6 #(.INIT(64'h8000800080008000)) u5 (.O(n10_R3x2_4),
    .I0(a[1]), .I1(a[2]), .I2(b[2]), .I3(b[3]), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'h6666666688888888)) u6 (.O6(n11_ch0_2_p), .O5(n12_ch0_2_m),
    .I0(n3_R3x2_2), .I1(n6_R3x2_0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u7 (.O6(n13_ch0_3_p), .O5(n14_ch0_3_m),
    .I0(a[3]), .I1(b[0]), .I2(n4_R3x2_3), .I3(n7_R3x2_1), .I4(n12_ch0_2_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'h78878778F880F880)) u8 (.O6(n15_ch0_4_p), .O5(n16_ch0_4_m),
    .I0(a[3]), .I1(b[1]), .I2(n5_R3x2_4), .I3(n8_R3x2_2), .I4(n14_ch0_3_m), .I5(1'b1));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'h8778877880808080)) u9 (.O6(n17_ch0_5_p), .O5(n18_ch0_5_m),
    .I0(a[3]), .I1(b[2]), .I2(n9_R3x2_3), .I3(n16_ch0_4_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_4x4" *) LUT6_2 #(.INIT(64'h8778877880808080)) u10 (.O6(n19_ch0_6_p), .O5(n20_ch0_6_m),
    .I0(a[3]), .I1(b[3]), .I2(n10_R3x2_4), .I3(n18_ch0_5_m), .I4(1'b0), .I5(1'b1));
  (* RLOC = "X0Y1", U_SET = "sfd_mult_4x4" *) LUT6 #(.INIT(64'hAAAAAAAAAAAAAAAA)) u11 (.O(n21_ch0_7_p),
    .I0(n20_ch0_6_m), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
  (* RLOC = "X0Y0", U_SET = "sfd_mult_4x4" *) CARRY4 cy_0_2_5_0 (
    .CO({n29_co0_5,n27_co0_4,n25_co0_3,n23_co0_2}), .O({n28_sum0_5,n26_sum0_4,n24_sum0_3,n22_sum0_2}),
    .CI(1'b0), .CYINIT(1'b0), .DI({n16_ch0_4_m,n14_ch0_3_m,n12_ch0_2_m,1'b0}), .S({n17_ch0_5_p,n15_ch0_4_p,n13_ch0_3_p,n11_ch0_2_p}));
  wire cy_0_2_5_4_pad_o2, cy_0_2_5_4_pad_c2;
  wire cy_0_2_5_4_pad_o3, cy_0_2_5_4_pad_c3;
  (* RLOC = "X0Y1", U_SET = "sfd_mult_4x4" *) CARRY4 cy_0_2_5_4 (
    .CO({cy_0_2_5_4_pad_c3,cy_0_2_5_4_pad_c2,n33_co0_7,n31_co0_6}), .O({cy_0_2_5_4_pad_o3,cy_0_2_5_4_pad_o2,n32_sum0_7,n30_sum0_6}),
    .CI(n29_co0_5), .CYINIT(1'b0), .DI({1'b0,1'b0,n20_ch0_6_m,n18_ch0_5_m}), .S({n3_R3x2_2,n1_R3x2_0,n21_ch0_7_p,n19_ch0_6_p}));
  assign r[0] = n1_R3x2_0;
  assign r[1] = n2_R3x2_1;
  assign r[2] = n22_sum0_2;
  assign r[3] = n24_sum0_3;
  assign r[4] = n26_sum0_4;
  assign r[5] = n28_sum0_5;
  assign r[6] = n30_sum0_6;
  assign r[7] = n32_sum0_7;
endmodule
