module srlatch_withoutc
  (input  in_s,
   input  in_r,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire u1_n49;
  wire u1_out1;
  wire u2_n52;
  wire u2_out1;
  wire u3_n55;
  wire u3_out1;
  wire u4_n58;
  wire u4_out1;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SRlatch_withoutC.vhd:23:8  */
  assign s1 = u1_n49; // (signal)
  /* SRlatch_withoutC.vhd:23:11  */
  assign s2 = u2_n52; // (signal)
  /* SRlatch_withoutC.vhd:23:14  */
  assign s3 = u3_n55; // (signal)
  /* SRlatch_withoutC.vhd:23:17  */
  assign s4 = u4_n58; // (signal)
  /* SRlatch_withoutC.vhd:26:32  */
  assign u1_n49 = u1_out1; // (signal)
  /* SRlatch_withoutC.vhd:26:5  */
  inv_gate u1 (
    .in1(in_s),
    .out1(u1_out1));
  /* SRlatch_withoutC.vhd:27:32  */
  assign u2_n52 = u2_out1; // (signal)
  /* SRlatch_withoutC.vhd:27:5  */
  inv_gate u2 (
    .in1(in_r),
    .out1(u2_out1));
  /* SRlatch_withoutC.vhd:28:34  */
  assign u3_n55 = u3_out1; // (signal)
  /* SRlatch_withoutC.vhd:28:5  */
  nand_gate u3 (
    .in1(s1),
    .in2(s4),
    .out1(u3_out1));
  /* SRlatch_withoutC.vhd:29:34  */
  assign u4_n58 = u4_out1; // (signal)
  /* SRlatch_withoutC.vhd:29:5  */
  nand_gate u4 (
    .in1(s2),
    .in2(s3),
    .out1(u4_out1));
endmodule

module nand_gate
  (input  in1,
   input  in2,
   output out1);
  wire n45_o;
  wire n46_o;
  assign out1 = n46_o; //(module output)
  /* NAND_gate.vhd:12:21  */
  assign n45_o = in1 & in2;
  /* NAND_gate.vhd:12:13  */
  assign n46_o = ~n45_o;
endmodule

module sr_latch
  (input  in_real_s,
   input  in_real_r,
   input  in_e,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire u1_n32;
  wire u1_out1;
  wire u2_n35;
  wire u2_out1;
  wire u3_n38;
  wire u3_n39;
  wire u3_out_q;
  wire u3_out_notq;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SR_latch.vhd:25:8  */
  assign s1 = u1_n32; // (signal)
  /* SR_latch.vhd:25:11  */
  assign s2 = u2_n35; // (signal)
  /* SR_latch.vhd:25:14  */
  assign s3 = u3_n38; // (signal)
  /* SR_latch.vhd:25:17  */
  assign s4 = u3_n39; // (signal)
  /* SR_latch.vhd:28:43  */
  assign u1_n32 = u1_out1; // (signal)
  /* SR_latch.vhd:28:5  */
  nand_gate u1 (
    .in1(in_real_s),
    .in2(in_e),
    .out1(u1_out1));
  /* SR_latch.vhd:29:43  */
  assign u2_n35 = u2_out1; // (signal)
  /* SR_latch.vhd:29:5  */
  nand_gate u2 (
    .in1(in_real_r),
    .in2(in_e),
    .out1(u2_out1));
  /* SR_latch.vhd:30:41  */
  assign u3_n38 = u3_out_q; // (signal)
  /* SR_latch.vhd:30:44  */
  assign u3_n39 = u3_out_notq; // (signal)
  /* SR_latch.vhd:30:5  */
  srlatch_withoutc u3 (
    .in_s(s1),
    .in_r(s2),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

module d_latch
  (input  in_d,
   input  in_e,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire u1_n21;
  wire u1_out1;
  wire u2_n24;
  wire u2_n25;
  wire u2_out_q;
  wire u2_out_notq;
  assign out_q = s2; //(module output)
  assign out_notq = s3; //(module output)
  /* D_latch.vhd:25:8  */
  assign s1 = u1_n21; // (signal)
  /* D_latch.vhd:25:11  */
  assign s2 = u2_n24; // (signal)
  /* D_latch.vhd:25:14  */
  assign s3 = u2_n25; // (signal)
  /* D_latch.vhd:28:32  */
  assign u1_n21 = u1_out1; // (signal)
  /* D_latch.vhd:28:5  */
  inv_gate u1 (
    .in1(in_d),
    .out1(u1_out1));
  /* D_latch.vhd:29:40  */
  assign u2_n24 = u2_out_q; // (signal)
  /* D_latch.vhd:29:43  */
  assign u2_n25 = u2_out_notq; // (signal)
  /* D_latch.vhd:29:5  */
  sr_latch u2 (
    .in_real_s(in_d),
    .in_real_r(s1),
    .in_e(in_e),
    .out_q(u2_out_q),
    .out_notq(u2_out_notq));
endmodule

module inv_gate
  (input  in1,
   output out1);
  wire n18_o;
  assign out1 = n18_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n18_o = ~in1;
endmodule

module D_ff
  (input  IN_D,
   input  IN_E,
   output OUT_Q,
   output OUT_notQ);
  wire s1;
  wire s2;
  wire s4;
  wire s5;
  wire u1_n2;
  wire u1_out1;
  wire u2_n5;
  wire u2_out_q;
  wire u2_out_notq;
  wire u3_n11;
  wire u3_n12;
  wire u3_out_q;
  wire u3_out_notq;
  assign OUT_Q = s4; //(module output)
  assign OUT_notQ = s5; //(module output)
  /* D_ff.vhd:24:8  */
  assign s1 = u1_n2; // (signal)
  /* D_ff.vhd:24:11  */
  assign s2 = u2_n5; // (signal)
  /* D_ff.vhd:24:17  */
  assign s4 = u3_n11; // (signal)
  /* D_ff.vhd:24:20  */
  assign s5 = u3_n12; // (signal)
  /* D_ff.vhd:27:32  */
  assign u1_n2 = u1_out1; // (signal)
  /* D_ff.vhd:27:5  */
  inv_gate u1 (
    .in1(IN_E),
    .out1(u1_out1));
  /* D_ff.vhd:28:36  */
  assign u2_n5 = u2_out_q; // (signal)
  /* D_ff.vhd:28:5  */
  d_latch u2 (
    .in_d(IN_D),
    .in_e(IN_E),
    .out_q(u2_out_q),
    .out_notq());
  /* D_ff.vhd:29:32  */
  assign u3_n11 = u3_out_q; // (signal)
  /* D_ff.vhd:29:35  */
  assign u3_n12 = u3_out_notq; // (signal)
  /* D_ff.vhd:29:5  */
  d_latch u3 (
    .in_d(s2),
    .in_e(s1),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

