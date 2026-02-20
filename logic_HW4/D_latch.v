module srlatch_withoutc
  (input  in_s,
   input  in_r,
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
  wire u3_out1;
  wire u4_n41;
  wire u4_out1;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SRlatch_withoutC.vhd:23:8  */
  assign s1 = u1_n32; // (signal)
  /* SRlatch_withoutC.vhd:23:11  */
  assign s2 = u2_n35; // (signal)
  /* SRlatch_withoutC.vhd:23:14  */
  assign s3 = u3_n38; // (signal)
  /* SRlatch_withoutC.vhd:23:17  */
  assign s4 = u4_n41; // (signal)
  /* SRlatch_withoutC.vhd:26:32  */
  assign u1_n32 = u1_out1; // (signal)
  /* SRlatch_withoutC.vhd:26:5  */
  inv_gate u1 (
    .in1(in_s),
    .out1(u1_out1));
  /* SRlatch_withoutC.vhd:27:32  */
  assign u2_n35 = u2_out1; // (signal)
  /* SRlatch_withoutC.vhd:27:5  */
  inv_gate u2 (
    .in1(in_r),
    .out1(u2_out1));
  /* SRlatch_withoutC.vhd:28:34  */
  assign u3_n38 = u3_out1; // (signal)
  /* SRlatch_withoutC.vhd:28:5  */
  nand_gate u3 (
    .in1(s1),
    .in2(s4),
    .out1(u3_out1));
  /* SRlatch_withoutC.vhd:29:34  */
  assign u4_n41 = u4_out1; // (signal)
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
  wire n28_o;
  wire n29_o;
  assign out1 = n29_o; //(module output)
  /* NAND_gate.vhd:12:21  */
  assign n28_o = in1 & in2;
  /* NAND_gate.vhd:12:13  */
  assign n29_o = ~n28_o;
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
  wire u1_n15;
  wire u1_out1;
  wire u2_n18;
  wire u2_out1;
  wire u3_n21;
  wire u3_n22;
  wire u3_out_q;
  wire u3_out_notq;
  assign out_q = s3; //(module output)
  assign out_notq = s4; //(module output)
  /* SR_latch.vhd:25:8  */
  assign s1 = u1_n15; // (signal)
  /* SR_latch.vhd:25:11  */
  assign s2 = u2_n18; // (signal)
  /* SR_latch.vhd:25:14  */
  assign s3 = u3_n21; // (signal)
  /* SR_latch.vhd:25:17  */
  assign s4 = u3_n22; // (signal)
  /* SR_latch.vhd:28:43  */
  assign u1_n15 = u1_out1; // (signal)
  /* SR_latch.vhd:28:5  */
  nand_gate u1 (
    .in1(in_real_s),
    .in2(in_e),
    .out1(u1_out1));
  /* SR_latch.vhd:29:43  */
  assign u2_n18 = u2_out1; // (signal)
  /* SR_latch.vhd:29:5  */
  nand_gate u2 (
    .in1(in_real_r),
    .in2(in_e),
    .out1(u2_out1));
  /* SR_latch.vhd:30:41  */
  assign u3_n21 = u3_out_q; // (signal)
  /* SR_latch.vhd:30:44  */
  assign u3_n22 = u3_out_notq; // (signal)
  /* SR_latch.vhd:30:5  */
  srlatch_withoutc u3 (
    .in_s(s1),
    .in_r(s2),
    .out_q(u3_out_q),
    .out_notq(u3_out_notq));
endmodule

module inv_gate
  (input  in1,
   output out1);
  wire n12_o;
  assign out1 = n12_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n12_o = ~in1;
endmodule

module D_latch
  (input  IN_D,
   input  IN_E,
   output OUT_Q,
   output OUT_notQ);
  wire s1;
  wire s2;
  wire s3;
  wire u1_n2;
  wire u1_out1;
  wire u2_n5;
  wire u2_n6;
  wire u2_out_q;
  wire u2_out_notq;
  assign OUT_Q = s2; //(module output)
  assign OUT_notQ = s3; //(module output)
  /* D_latch.vhd:25:8  */
  assign s1 = u1_n2; // (signal)
  /* D_latch.vhd:25:11  */
  assign s2 = u2_n5; // (signal)
  /* D_latch.vhd:25:14  */
  assign s3 = u2_n6; // (signal)
  /* D_latch.vhd:28:32  */
  assign u1_n2 = u1_out1; // (signal)
  /* D_latch.vhd:28:5  */
  inv_gate u1 (
    .in1(IN_D),
    .out1(u1_out1));
  /* D_latch.vhd:29:40  */
  assign u2_n5 = u2_out_q; // (signal)
  /* D_latch.vhd:29:43  */
  assign u2_n6 = u2_out_notq; // (signal)
  /* D_latch.vhd:29:5  */
  sr_latch u2 (
    .in_real_s(IN_D),
    .in_real_r(s1),
    .in_e(IN_E),
    .out_q(u2_out_q),
    .out_notq(u2_out_notq));
endmodule

