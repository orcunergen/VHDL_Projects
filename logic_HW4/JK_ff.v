module srlatch_withoutc
  (input  in_s,
   input  in_r,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire u1_n40;
  wire u1_out1;
  wire u2_n43;
  wire u2_out1;
  wire u3_n46;
  wire u3_out1;
  wire u4_n49;
  wire u4_out1;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SRlatch_withoutC.vhd:23:8  */
  assign s1 = u1_n40; // (signal)
  /* SRlatch_withoutC.vhd:23:11  */
  assign s2 = u2_n43; // (signal)
  /* SRlatch_withoutC.vhd:23:14  */
  assign s3 = u3_n46; // (signal)
  /* SRlatch_withoutC.vhd:23:17  */
  assign s4 = u4_n49; // (signal)
  /* SRlatch_withoutC.vhd:26:32  */
  assign u1_n40 = u1_out1; // (signal)
  /* SRlatch_withoutC.vhd:26:5  */
  inv_gate u1 (
    .in1(in_s),
    .out1(u1_out1));
  /* SRlatch_withoutC.vhd:27:32  */
  assign u2_n43 = u2_out1; // (signal)
  /* SRlatch_withoutC.vhd:27:5  */
  inv_gate u2 (
    .in1(in_r),
    .out1(u2_out1));
  /* SRlatch_withoutC.vhd:28:34  */
  assign u3_n46 = u3_out1; // (signal)
  /* SRlatch_withoutC.vhd:28:5  */
  nand_gate u3 (
    .in1(s1),
    .in2(s4),
    .out1(u3_out1));
  /* SRlatch_withoutC.vhd:29:34  */
  assign u4_n49 = u4_out1; // (signal)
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
  wire n36_o;
  wire n37_o;
  assign out1 = n37_o; //(module output)
  /* NAND_gate.vhd:12:21  */
  assign n36_o = in1 & in2;
  /* NAND_gate.vhd:12:13  */
  assign n37_o = ~n36_o;
endmodule

module jk_latch
  (input  in_j,
   input  in_k,
   input  in_e,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire s5;
  wire s6;
  wire n21_o;
  wire n22_o;
  wire u1_n23;
  wire u1_out1;
  wire u2_n26;
  wire u2_out1;
  wire u3_n29;
  wire u3_n30;
  wire u3_out_q;
  wire u3_out_notq;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* JK_latch.vhd:25:8  */
  assign s1 = u1_n23; // (signal)
  /* JK_latch.vhd:25:11  */
  assign s2 = u2_n26; // (signal)
  /* JK_latch.vhd:25:14  */
  assign s3 = u3_n29; // (signal)
  /* JK_latch.vhd:25:17  */
  assign s4 = u3_n30; // (signal)
  /* JK_latch.vhd:25:20  */
  assign s5 = n21_o; // (signal)
  /* JK_latch.vhd:25:23  */
  assign s6 = n22_o; // (signal)
  /* JK_latch.vhd:27:16  */
  assign n21_o = in_j & in_e;
  /* JK_latch.vhd:28:16  */
  assign n22_o = in_k & in_e;
  /* JK_latch.vhd:29:34  */
  assign u1_n23 = u1_out1; // (signal)
  /* JK_latch.vhd:29:5  */
  nand_gate u1 (
    .in1(s5),
    .in2(s4),
    .out1(u1_out1));
  /* JK_latch.vhd:30:34  */
  assign u2_n26 = u2_out1; // (signal)
  /* JK_latch.vhd:30:5  */
  nand_gate u2 (
    .in1(s6),
    .in2(s3),
    .out1(u2_out1));
  /* JK_latch.vhd:31:41  */
  assign u3_n29 = u3_out_q; // (signal)
  /* JK_latch.vhd:31:44  */
  assign u3_n30 = u3_out_notq; // (signal)
  /* JK_latch.vhd:31:5  */
  srlatch_withoutc u3 (
    .in_s(s1),
    .in_r(s2),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

module inv_gate
  (input  in1,
   output out1);
  wire n18_o;
  assign out1 = n18_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n18_o = ~in1;
endmodule

module JK_ff
  (input  IN_J,
   input  IN_K,
   input  IN_E,
   output OUT_Q,
   output OUT_notQ);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire s5;
  wire u1_n2;
  wire u1_out1;
  wire u2_n5;
  wire u2_n6;
  wire u2_out_q;
  wire u2_out_notq;
  wire u3_n11;
  wire u3_n12;
  wire u3_out_q;
  wire u3_out_notq;
  assign OUT_Q = s4; //(module output)
  assign OUT_notQ = s5; //(module output)
  /* JK_ff.vhd:26:8  */
  assign s1 = u1_n2; // (signal)
  /* JK_ff.vhd:26:11  */
  assign s2 = u2_n5; // (signal)
  /* JK_ff.vhd:26:14  */
  assign s3 = u2_n6; // (signal)
  /* JK_ff.vhd:26:17  */
  assign s4 = u3_n11; // (signal)
  /* JK_ff.vhd:26:20  */
  assign s5 = u3_n12; // (signal)
  /* JK_ff.vhd:29:32  */
  assign u1_n2 = u1_out1; // (signal)
  /* JK_ff.vhd:29:5  */
  inv_gate u1 (
    .in1(IN_E),
    .out1(u1_out1));
  /* JK_ff.vhd:30:42  */
  assign u2_n5 = u2_out_q; // (signal)
  /* JK_ff.vhd:30:45  */
  assign u2_n6 = u2_out_notq; // (signal)
  /* JK_ff.vhd:30:5  */
  jk_latch u2 (
    .in_j(IN_J),
    .in_k(IN_K),
    .in_e(IN_E),
    .out_q(u2_out_q),
    .out_notq(u2_out_notq));
  /* JK_ff.vhd:31:36  */
  assign u3_n11 = u3_out_q; // (signal)
  /* JK_ff.vhd:31:39  */
  assign u3_n12 = u3_out_notq; // (signal)
  /* JK_ff.vhd:31:5  */
  jk_latch u3 (
    .in_j(s2),
    .in_k(s3),
    .in_e(s1),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

