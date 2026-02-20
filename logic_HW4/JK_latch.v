module inv_gate
  (input  in1,
   output out1);
  wire n34_o;
  assign out1 = n34_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n34_o = ~in1;
endmodule

module srlatch_withoutc
  (input  in_s,
   input  in_r,
   output out_q,
   output out_notq);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire u1_n21;
  wire u1_out1;
  wire u2_n24;
  wire u2_out1;
  wire u3_n27;
  wire u3_out1;
  wire u4_n30;
  wire u4_out1;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SRlatch_withoutC.vhd:23:8  */
  assign s1 = u1_n21; // (signal)
  /* SRlatch_withoutC.vhd:23:11  */
  assign s2 = u2_n24; // (signal)
  /* SRlatch_withoutC.vhd:23:14  */
  assign s3 = u3_n27; // (signal)
  /* SRlatch_withoutC.vhd:23:17  */
  assign s4 = u4_n30; // (signal)
  /* SRlatch_withoutC.vhd:26:32  */
  assign u1_n21 = u1_out1; // (signal)
  /* SRlatch_withoutC.vhd:26:5  */
  inv_gate u1 (
    .in1(in_s),
    .out1(u1_out1));
  /* SRlatch_withoutC.vhd:27:32  */
  assign u2_n24 = u2_out1; // (signal)
  /* SRlatch_withoutC.vhd:27:5  */
  inv_gate u2 (
    .in1(in_r),
    .out1(u2_out1));
  /* SRlatch_withoutC.vhd:28:34  */
  assign u3_n27 = u3_out1; // (signal)
  /* SRlatch_withoutC.vhd:28:5  */
  nand_gate u3 (
    .in1(s1),
    .in2(s4),
    .out1(u3_out1));
  /* SRlatch_withoutC.vhd:29:34  */
  assign u4_n30 = u4_out1; // (signal)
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
  wire n17_o;
  wire n18_o;
  assign out1 = n18_o; //(module output)
  /* NAND_gate.vhd:12:21  */
  assign n17_o = in1 & in2;
  /* NAND_gate.vhd:12:13  */
  assign n18_o = ~n17_o;
endmodule

module JK_latch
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
  wire s6;
  wire n2_o;
  wire n3_o;
  wire u1_n4;
  wire u1_out1;
  wire u2_n7;
  wire u2_out1;
  wire u3_n10;
  wire u3_n11;
  wire u3_out_q;
  wire u3_out_notq;
  assign OUT_Q = s3; //(module output)
  assign OUT_notQ = s4; //(module output)
  /* JK_latch.vhd:25:8  */
  assign s1 = u1_n4; // (signal)
  /* JK_latch.vhd:25:11  */
  assign s2 = u2_n7; // (signal)
  /* JK_latch.vhd:25:14  */
  assign s3 = u3_n10; // (signal)
  /* JK_latch.vhd:25:17  */
  assign s4 = u3_n11; // (signal)
  /* JK_latch.vhd:25:20  */
  assign s5 = n2_o; // (signal)
  /* JK_latch.vhd:25:23  */
  assign s6 = n3_o; // (signal)
  /* JK_latch.vhd:27:16  */
  assign n2_o = IN_J & IN_E;
  /* JK_latch.vhd:28:16  */
  assign n3_o = IN_K & IN_E;
  /* JK_latch.vhd:29:34  */
  assign u1_n4 = u1_out1; // (signal)
  /* JK_latch.vhd:29:5  */
  nand_gate u1 (
    .in1(s5),
    .in2(s4),
    .out1(u1_out1));
  /* JK_latch.vhd:30:34  */
  assign u2_n7 = u2_out1; // (signal)
  /* JK_latch.vhd:30:5  */
  nand_gate u2 (
    .in1(s6),
    .in2(s3),
    .out1(u2_out1));
  /* JK_latch.vhd:31:41  */
  assign u3_n10 = u3_out_q; // (signal)
  /* JK_latch.vhd:31:44  */
  assign u3_n11 = u3_out_notq; // (signal)
  /* JK_latch.vhd:31:5  */
  srlatch_withoutc u3 (
    .in_s(s1),
    .in_r(s2),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

