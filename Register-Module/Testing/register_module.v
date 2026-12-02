`include "ac_timing.vh"
// Generated from the KiCad netlist by gen_verilog.py. Do not edit by hand.
module register_module (
  input  AEN,
  input  ASEL0,
  input  ASEL1,
  input  ASEL2,
  input  BEN,
  input  BSEL0,
  input  BSEL1,
  input  BSEL2,
  input  CLKA,
  input  CLKB,
  input  HOLD,
  input  W0,
  input  W1,
  input  W2,
  input  W3,
  input  W4,
  input  W5,
  input  W6,
  input  W7,
  input  W8,
  input  W9,
  input  W10,
  input  W11,
  input  W12,
  input  W13,
  input  W14,
  input  W15,
  input  WEN,
  input  WSEL0,
  input  WSEL1,
  input  WSEL2,
  inout  A0,
  inout  A1,
  inout  A2,
  inout  A3,
  inout  A4,
  inout  A5,
  inout  A6,
  inout  A7,
  inout  A8,
  inout  A9,
  inout  A10,
  inout  A11,
  inout  A12,
  inout  A13,
  inout  A14,
  inout  A15,
  inout  B0,
  inout  B1,
  inout  B2,
  inout  B3,
  inout  B4,
  inout  B5,
  inout  B6,
  inout  B7,
  inout  B8,
  inout  B9,
  inout  B10,
  inout  B11,
  inout  B12,
  inout  B13,
  inout  B14,
  inout  B15
);
  supply1 VCC;
  supply0 GND;
  wire ADEC0_n;
  wire ADEC1_n;
  wire ADEC2_n;
  wire ADEC3_n;
  wire ADEC4_n;
  wire ADEC5_n;
  wire ADEC6_n;
  wire ADEC7_n;
  wire AE0_n;
  wire AE1_n;
  wire AE2_n;
  wire AE3_n;
  wire AE4_n;
  wire AE5_n;
  wire AE6_n;
  wire AE7_n;
  wire BDEC0_n;
  wire BDEC1_n;
  wire BDEC2_n;
  wire BDEC3_n;
  wire BDEC4_n;
  wire BDEC5_n;
  wire BDEC6_n;
  wire BDEC7_n;
  wire BE0_n;
  wire BE1_n;
  wire BE2_n;
  wire BE3_n;
  wire BE4_n;
  wire BE5_n;
  wire BE6_n;
  wire BE7_n;
  wire Q0_0;
  wire Q0_1;
  wire Q0_2;
  wire Q0_3;
  wire Q0_4;
  wire Q0_5;
  wire Q0_6;
  wire Q0_7;
  wire Q0_8;
  wire Q0_9;
  wire Q0_10;
  wire Q0_11;
  wire Q0_12;
  wire Q0_13;
  wire Q0_14;
  wire Q0_15;
  wire Q1_0;
  wire Q1_1;
  wire Q1_2;
  wire Q1_3;
  wire Q1_4;
  wire Q1_5;
  wire Q1_6;
  wire Q1_7;
  wire Q1_8;
  wire Q1_9;
  wire Q1_10;
  wire Q1_11;
  wire Q1_12;
  wire Q1_13;
  wire Q1_14;
  wire Q1_15;
  wire Q2_0;
  wire Q2_1;
  wire Q2_2;
  wire Q2_3;
  wire Q2_4;
  wire Q2_5;
  wire Q2_6;
  wire Q2_7;
  wire Q2_8;
  wire Q2_9;
  wire Q2_10;
  wire Q2_11;
  wire Q2_12;
  wire Q2_13;
  wire Q2_14;
  wire Q2_15;
  wire Q3_0;
  wire Q3_1;
  wire Q3_2;
  wire Q3_3;
  wire Q3_4;
  wire Q3_5;
  wire Q3_6;
  wire Q3_7;
  wire Q3_8;
  wire Q3_9;
  wire Q3_10;
  wire Q3_11;
  wire Q3_12;
  wire Q3_13;
  wire Q3_14;
  wire Q3_15;
  wire Q4_0;
  wire Q4_1;
  wire Q4_2;
  wire Q4_3;
  wire Q4_4;
  wire Q4_5;
  wire Q4_6;
  wire Q4_7;
  wire Q4_8;
  wire Q4_9;
  wire Q4_10;
  wire Q4_11;
  wire Q4_12;
  wire Q4_13;
  wire Q4_14;
  wire Q4_15;
  wire Q5_0;
  wire Q5_1;
  wire Q5_2;
  wire Q5_3;
  wire Q5_4;
  wire Q5_5;
  wire Q5_6;
  wire Q5_7;
  wire Q5_8;
  wire Q5_9;
  wire Q5_10;
  wire Q5_11;
  wire Q5_12;
  wire Q5_13;
  wire Q5_14;
  wire Q5_15;
  wire Q6_0;
  wire Q6_1;
  wire Q6_2;
  wire Q6_3;
  wire Q6_4;
  wire Q6_5;
  wire Q6_6;
  wire Q6_7;
  wire Q6_8;
  wire Q6_9;
  wire Q6_10;
  wire Q6_11;
  wire Q6_12;
  wire Q6_13;
  wire Q6_14;
  wire Q6_15;
  wire Q7_0;
  wire Q7_1;
  wire Q7_2;
  wire Q7_3;
  wire Q7_4;
  wire Q7_5;
  wire Q7_6;
  wire Q7_7;
  wire Q7_8;
  wire Q7_9;
  wire Q7_10;
  wire Q7_11;
  wire Q7_12;
  wire Q7_13;
  wire Q7_14;
  wire Q7_15;
  wire WR0_n;
  wire WR1_n;
  wire WR2_n;
  wire WR3_n;
  wire WR4_n;
  wire WR5_n;
  wire WR6_n;
  wire WR7_n;
  pulldown (CLKA);   // R129, 10k
  pulldown (CLKB);   // R130, 10k
  pulldown (HOLD);   // R131, 10k
  pulldown (WSEL0);   // R132, 10k
  pulldown (WSEL1);   // R133, 10k
  pulldown (WSEL2);   // R134, 10k
  pulldown (WEN);   // R135, 10k
  pulldown (ASEL0);   // R136, 10k
  pulldown (ASEL1);   // R137, 10k
  pulldown (ASEL2);   // R138, 10k
  pulldown (AEN);   // R139, 10k
  pulldown (BSEL0);   // R140, 10k
  pulldown (BSEL1);   // R141, 10k
  pulldown (BSEL2);   // R142, 10k
  pulldown (BEN);   // R143, 10k
  ac377 U1 (.p1(WR0_n), .p2(Q0_1), .p3(W1), .p4(W3), .p5(Q0_3), .p6(Q0_5), .p7(W5), .p8(W7), .p9(Q0_7), .p10(GND), .p11(CLKA), .p12(Q0_6), .p13(W6), .p14(W4), .p15(Q0_4), .p16(Q0_2), .p17(W2), .p18(W0), .p19(Q0_0), .p20(VCC));
  ac377 U2 (.p1(WR0_n), .p2(Q0_9), .p3(W9), .p4(W11), .p5(Q0_11), .p6(Q0_13), .p7(W13), .p8(W15), .p9(Q0_15), .p10(GND), .p11(CLKA), .p12(Q0_14), .p13(W14), .p14(W12), .p15(Q0_12), .p16(Q0_10), .p17(W10), .p18(W8), .p19(Q0_8), .p20(VCC));
  ac377 U3 (.p1(WR1_n), .p2(Q1_1), .p3(W1), .p4(W3), .p5(Q1_3), .p6(Q1_5), .p7(W5), .p8(W7), .p9(Q1_7), .p10(GND), .p11(CLKA), .p12(Q1_6), .p13(W6), .p14(W4), .p15(Q1_4), .p16(Q1_2), .p17(W2), .p18(W0), .p19(Q1_0), .p20(VCC));
  ac377 U4 (.p1(WR1_n), .p2(Q1_9), .p3(W9), .p4(W11), .p5(Q1_11), .p6(Q1_13), .p7(W13), .p8(W15), .p9(Q1_15), .p10(GND), .p11(CLKA), .p12(Q1_14), .p13(W14), .p14(W12), .p15(Q1_12), .p16(Q1_10), .p17(W10), .p18(W8), .p19(Q1_8), .p20(VCC));
  ac377 U5 (.p1(WR2_n), .p2(Q2_1), .p3(W1), .p4(W3), .p5(Q2_3), .p6(Q2_5), .p7(W5), .p8(W7), .p9(Q2_7), .p10(GND), .p11(CLKA), .p12(Q2_6), .p13(W6), .p14(W4), .p15(Q2_4), .p16(Q2_2), .p17(W2), .p18(W0), .p19(Q2_0), .p20(VCC));
  ac377 U6 (.p1(WR2_n), .p2(Q2_9), .p3(W9), .p4(W11), .p5(Q2_11), .p6(Q2_13), .p7(W13), .p8(W15), .p9(Q2_15), .p10(GND), .p11(CLKA), .p12(Q2_14), .p13(W14), .p14(W12), .p15(Q2_12), .p16(Q2_10), .p17(W10), .p18(W8), .p19(Q2_8), .p20(VCC));
  ac377 U7 (.p1(WR3_n), .p2(Q3_1), .p3(W1), .p4(W3), .p5(Q3_3), .p6(Q3_5), .p7(W5), .p8(W7), .p9(Q3_7), .p10(GND), .p11(CLKA), .p12(Q3_6), .p13(W6), .p14(W4), .p15(Q3_4), .p16(Q3_2), .p17(W2), .p18(W0), .p19(Q3_0), .p20(VCC));
  ac377 U8 (.p1(WR3_n), .p2(Q3_9), .p3(W9), .p4(W11), .p5(Q3_11), .p6(Q3_13), .p7(W13), .p8(W15), .p9(Q3_15), .p10(GND), .p11(CLKA), .p12(Q3_14), .p13(W14), .p14(W12), .p15(Q3_12), .p16(Q3_10), .p17(W10), .p18(W8), .p19(Q3_8), .p20(VCC));
  ac377 U9 (.p1(WR4_n), .p2(Q4_1), .p3(W1), .p4(W3), .p5(Q4_3), .p6(Q4_5), .p7(W5), .p8(W7), .p9(Q4_7), .p10(GND), .p11(CLKB), .p12(Q4_6), .p13(W6), .p14(W4), .p15(Q4_4), .p16(Q4_2), .p17(W2), .p18(W0), .p19(Q4_0), .p20(VCC));
  ac377 U10 (.p1(WR4_n), .p2(Q4_9), .p3(W9), .p4(W11), .p5(Q4_11), .p6(Q4_13), .p7(W13), .p8(W15), .p9(Q4_15), .p10(GND), .p11(CLKB), .p12(Q4_14), .p13(W14), .p14(W12), .p15(Q4_12), .p16(Q4_10), .p17(W10), .p18(W8), .p19(Q4_8), .p20(VCC));
  ac377 U11 (.p1(WR5_n), .p2(Q5_1), .p3(W1), .p4(W3), .p5(Q5_3), .p6(Q5_5), .p7(W5), .p8(W7), .p9(Q5_7), .p10(GND), .p11(CLKB), .p12(Q5_6), .p13(W6), .p14(W4), .p15(Q5_4), .p16(Q5_2), .p17(W2), .p18(W0), .p19(Q5_0), .p20(VCC));
  ac377 U12 (.p1(WR5_n), .p2(Q5_9), .p3(W9), .p4(W11), .p5(Q5_11), .p6(Q5_13), .p7(W13), .p8(W15), .p9(Q5_15), .p10(GND), .p11(CLKB), .p12(Q5_14), .p13(W14), .p14(W12), .p15(Q5_12), .p16(Q5_10), .p17(W10), .p18(W8), .p19(Q5_8), .p20(VCC));
  ac377 U13 (.p1(WR6_n), .p2(Q6_1), .p3(W1), .p4(W3), .p5(Q6_3), .p6(Q6_5), .p7(W5), .p8(W7), .p9(Q6_7), .p10(GND), .p11(CLKB), .p12(Q6_6), .p13(W6), .p14(W4), .p15(Q6_4), .p16(Q6_2), .p17(W2), .p18(W0), .p19(Q6_0), .p20(VCC));
  ac377 U14 (.p1(WR6_n), .p2(Q6_9), .p3(W9), .p4(W11), .p5(Q6_11), .p6(Q6_13), .p7(W13), .p8(W15), .p9(Q6_15), .p10(GND), .p11(CLKB), .p12(Q6_14), .p13(W14), .p14(W12), .p15(Q6_12), .p16(Q6_10), .p17(W10), .p18(W8), .p19(Q6_8), .p20(VCC));
  ac377 U15 (.p1(WR7_n), .p2(Q7_1), .p3(W1), .p4(W3), .p5(Q7_3), .p6(Q7_5), .p7(W5), .p8(W7), .p9(Q7_7), .p10(GND), .p11(CLKB), .p12(Q7_6), .p13(W6), .p14(W4), .p15(Q7_4), .p16(Q7_2), .p17(W2), .p18(W0), .p19(Q7_0), .p20(VCC));
  ac377 U16 (.p1(WR7_n), .p2(Q7_9), .p3(W9), .p4(W11), .p5(Q7_11), .p6(Q7_13), .p7(W13), .p8(W15), .p9(Q7_15), .p10(GND), .p11(CLKB), .p12(Q7_14), .p13(W14), .p14(W12), .p15(Q7_12), .p16(Q7_10), .p17(W10), .p18(W8), .p19(Q7_8), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U17 (.p1(VCC), .p2(Q0_0), .p3(Q0_1), .p4(Q0_3), .p5(Q0_2), .p6(Q0_4), .p7(Q0_5), .p8(Q0_7), .p9(Q0_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE0_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U18 (.p1(VCC), .p2(Q0_15), .p3(Q0_14), .p4(Q0_12), .p5(Q0_13), .p6(Q0_11), .p7(Q0_10), .p8(Q0_8), .p9(Q0_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE0_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U19 (.p1(VCC), .p2(Q1_0), .p3(Q1_1), .p4(Q1_3), .p5(Q1_2), .p6(Q1_4), .p7(Q1_5), .p8(Q1_7), .p9(Q1_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE1_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U20 (.p1(VCC), .p2(Q1_15), .p3(Q1_14), .p4(Q1_12), .p5(Q1_13), .p6(Q1_11), .p7(Q1_10), .p8(Q1_8), .p9(Q1_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE1_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U21 (.p1(VCC), .p2(Q2_0), .p3(Q2_1), .p4(Q2_3), .p5(Q2_2), .p6(Q2_4), .p7(Q2_5), .p8(Q2_7), .p9(Q2_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE2_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U22 (.p1(VCC), .p2(Q2_15), .p3(Q2_14), .p4(Q2_12), .p5(Q2_13), .p6(Q2_11), .p7(Q2_10), .p8(Q2_8), .p9(Q2_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE2_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U23 (.p1(VCC), .p2(Q3_0), .p3(Q3_1), .p4(Q3_3), .p5(Q3_2), .p6(Q3_4), .p7(Q3_5), .p8(Q3_7), .p9(Q3_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE3_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U24 (.p1(VCC), .p2(Q3_15), .p3(Q3_14), .p4(Q3_12), .p5(Q3_13), .p6(Q3_11), .p7(Q3_10), .p8(Q3_8), .p9(Q3_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE3_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U25 (.p1(VCC), .p2(Q4_0), .p3(Q4_1), .p4(Q4_3), .p5(Q4_2), .p6(Q4_4), .p7(Q4_5), .p8(Q4_7), .p9(Q4_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE4_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U26 (.p1(VCC), .p2(Q4_15), .p3(Q4_14), .p4(Q4_12), .p5(Q4_13), .p6(Q4_11), .p7(Q4_10), .p8(Q4_8), .p9(Q4_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE4_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U27 (.p1(VCC), .p2(Q5_0), .p3(Q5_1), .p4(Q5_3), .p5(Q5_2), .p6(Q5_4), .p7(Q5_5), .p8(Q5_7), .p9(Q5_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE5_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U28 (.p1(VCC), .p2(Q5_15), .p3(Q5_14), .p4(Q5_12), .p5(Q5_13), .p6(Q5_11), .p7(Q5_10), .p8(Q5_8), .p9(Q5_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE5_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U29 (.p1(VCC), .p2(Q6_0), .p3(Q6_1), .p4(Q6_3), .p5(Q6_2), .p6(Q6_4), .p7(Q6_5), .p8(Q6_7), .p9(Q6_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE6_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U30 (.p1(VCC), .p2(Q6_15), .p3(Q6_14), .p4(Q6_12), .p5(Q6_13), .p6(Q6_11), .p7(Q6_10), .p8(Q6_8), .p9(Q6_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE6_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U31 (.p1(VCC), .p2(Q7_0), .p3(Q7_1), .p4(Q7_3), .p5(Q7_2), .p6(Q7_4), .p7(Q7_5), .p8(Q7_7), .p9(Q7_6), .p10(GND), .p11(A6), .p12(A7), .p13(A5), .p14(A4), .p15(A2), .p16(A3), .p17(A1), .p18(A0), .p19(AE7_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U32 (.p1(VCC), .p2(Q7_15), .p3(Q7_14), .p4(Q7_12), .p5(Q7_13), .p6(Q7_11), .p7(Q7_10), .p8(Q7_8), .p9(Q7_9), .p10(GND), .p11(A9), .p12(A8), .p13(A10), .p14(A11), .p15(A13), .p16(A12), .p17(A14), .p18(A15), .p19(AE7_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U33 (.p1(VCC), .p2(Q0_6), .p3(Q0_7), .p4(Q0_5), .p5(Q0_4), .p6(Q0_2), .p7(Q0_3), .p8(Q0_1), .p9(Q0_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE0_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U34 (.p1(VCC), .p2(Q0_9), .p3(Q0_8), .p4(Q0_10), .p5(Q0_11), .p6(Q0_13), .p7(Q0_12), .p8(Q0_14), .p9(Q0_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE0_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U35 (.p1(VCC), .p2(Q1_6), .p3(Q1_7), .p4(Q1_5), .p5(Q1_4), .p6(Q1_2), .p7(Q1_3), .p8(Q1_1), .p9(Q1_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE1_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U36 (.p1(VCC), .p2(Q1_9), .p3(Q1_8), .p4(Q1_10), .p5(Q1_11), .p6(Q1_13), .p7(Q1_12), .p8(Q1_14), .p9(Q1_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE1_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U37 (.p1(VCC), .p2(Q2_6), .p3(Q2_7), .p4(Q2_5), .p5(Q2_4), .p6(Q2_2), .p7(Q2_3), .p8(Q2_1), .p9(Q2_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE2_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U38 (.p1(VCC), .p2(Q2_9), .p3(Q2_8), .p4(Q2_10), .p5(Q2_11), .p6(Q2_13), .p7(Q2_12), .p8(Q2_14), .p9(Q2_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE2_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U39 (.p1(VCC), .p2(Q3_6), .p3(Q3_7), .p4(Q3_5), .p5(Q3_4), .p6(Q3_2), .p7(Q3_3), .p8(Q3_1), .p9(Q3_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE3_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U40 (.p1(VCC), .p2(Q3_9), .p3(Q3_8), .p4(Q3_10), .p5(Q3_11), .p6(Q3_13), .p7(Q3_12), .p8(Q3_14), .p9(Q3_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE3_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U41 (.p1(VCC), .p2(Q4_6), .p3(Q4_7), .p4(Q4_5), .p5(Q4_4), .p6(Q4_2), .p7(Q4_3), .p8(Q4_1), .p9(Q4_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE4_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U42 (.p1(VCC), .p2(Q4_9), .p3(Q4_8), .p4(Q4_10), .p5(Q4_11), .p6(Q4_13), .p7(Q4_12), .p8(Q4_14), .p9(Q4_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE4_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U43 (.p1(VCC), .p2(Q5_6), .p3(Q5_7), .p4(Q5_5), .p5(Q5_4), .p6(Q5_2), .p7(Q5_3), .p8(Q5_1), .p9(Q5_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE5_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U44 (.p1(VCC), .p2(Q5_9), .p3(Q5_8), .p4(Q5_10), .p5(Q5_11), .p6(Q5_13), .p7(Q5_12), .p8(Q5_14), .p9(Q5_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE5_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U45 (.p1(VCC), .p2(Q6_6), .p3(Q6_7), .p4(Q6_5), .p5(Q6_4), .p6(Q6_2), .p7(Q6_3), .p8(Q6_1), .p9(Q6_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE6_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U46 (.p1(VCC), .p2(Q6_9), .p3(Q6_8), .p4(Q6_10), .p5(Q6_11), .p6(Q6_13), .p7(Q6_12), .p8(Q6_14), .p9(Q6_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE6_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U47 (.p1(VCC), .p2(Q7_6), .p3(Q7_7), .p4(Q7_5), .p5(Q7_4), .p6(Q7_2), .p7(Q7_3), .p8(Q7_1), .p9(Q7_0), .p10(GND), .p11(B0), .p12(B1), .p13(B3), .p14(B2), .p15(B4), .p16(B5), .p17(B7), .p18(B6), .p19(BE7_n), .p20(VCC));
  ac245 #(.LOAD(`BUS_LOAD_EXTRA)) U48 (.p1(VCC), .p2(Q7_9), .p3(Q7_8), .p4(Q7_10), .p5(Q7_11), .p6(Q7_13), .p7(Q7_12), .p8(Q7_14), .p9(Q7_15), .p10(GND), .p11(B15), .p12(B14), .p13(B12), .p14(B13), .p15(B11), .p16(B10), .p17(B8), .p18(B9), .p19(BE7_n), .p20(VCC));
  ac138 U49 (.p1(WSEL0), .p2(WSEL1), .p3(WSEL2), .p4(HOLD), .p5(GND), .p6(WEN), .p7(WR7_n), .p8(GND), .p9(WR6_n), .p10(WR5_n), .p11(WR4_n), .p12(WR3_n), .p13(WR2_n), .p14(WR1_n), .p15(WR0_n), .p16(VCC));
  ac138 U50 (.p1(ASEL0), .p2(ASEL1), .p3(ASEL2), .p4(GND), .p5(GND), .p6(AEN), .p7(ADEC7_n), .p8(GND), .p9(ADEC6_n), .p10(ADEC5_n), .p11(ADEC4_n), .p12(ADEC3_n), .p13(ADEC2_n), .p14(ADEC1_n), .p15(ADEC0_n), .p16(VCC));
  ac138 U51 (.p1(BSEL0), .p2(BSEL1), .p3(BSEL2), .p4(GND), .p5(GND), .p6(BEN), .p7(BDEC7_n), .p8(GND), .p9(BDEC6_n), .p10(BDEC5_n), .p11(BDEC4_n), .p12(BDEC3_n), .p13(BDEC2_n), .p14(BDEC1_n), .p15(BDEC0_n), .p16(VCC));
  ac377 U52 (.p1(HOLD), .p2(AE0_n), .p3(ADEC0_n), .p4(ADEC1_n), .p5(AE1_n), .p6(AE2_n), .p7(ADEC2_n), .p8(ADEC3_n), .p9(AE3_n), .p10(GND), .p11(CLKA), .p12(AE4_n), .p13(ADEC4_n), .p14(ADEC5_n), .p15(AE5_n), .p16(AE6_n), .p17(ADEC6_n), .p18(ADEC7_n), .p19(AE7_n), .p20(VCC));
  ac377 U53 (.p1(HOLD), .p2(BE0_n), .p3(BDEC0_n), .p4(BDEC1_n), .p5(BE1_n), .p6(BE2_n), .p7(BDEC2_n), .p8(BDEC3_n), .p9(BE3_n), .p10(GND), .p11(CLKB), .p12(BE4_n), .p13(BDEC4_n), .p14(BDEC5_n), .p15(BE5_n), .p16(BE6_n), .p17(BDEC6_n), .p18(BDEC7_n), .p19(BE7_n), .p20(VCC));
endmodule
