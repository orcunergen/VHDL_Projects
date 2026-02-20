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

module inv_gate
  (input  in1,
   output out1);
  wire n15_o;
  assign out1 = n15_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n15_o = ~in1;
endmodule

module SRlatch_withoutC
  (input  IN_S,
   input  IN_R,
   output OUT_Q,
   output OUT_notQ);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire u1_n2;
  wire u1_out1;
  wire u2_n5;
  wire u2_out1;
  wire u3_n8;
  wire u3_out1;
  wire u4_n11;
  wire u4_out1;
  assign OUT_Q = s3; //(module output)
  assign OUT_notQ = s4; //(module output)
  /* SRlatch_withoutC.vhd:23:8  */
  assign s1 = u1_n2; // (signal)
  /* SRlatch_withoutC.vhd:23:11  */
  assign s2 = u2_n5; // (signal)
  /* SRlatch_withoutC.vhd:23:14  */
  assign s3 = u3_n8; // (signal)
  /* SRlatch_withoutC.vhd:23:17  */
  assign s4 = u4_n11; // (signal)
  /* SRlatch_withoutC.vhd:26:32  */
  assign u1_n2 = u1_out1; // (signal)
  /* SRlatch_withoutC.vhd:26:5  */
  inv_gate u1 (
    .in1(IN_S),
    .out1(u1_out1));
  /* SRlatch_withoutC.vhd:27:32  */
  assign u2_n5 = u2_out1; // (signal)
  /* SRlatch_withoutC.vhd:27:5  */
  inv_gate u2 (
    .in1(IN_R),
    .out1(u2_out1));
  /* SRlatch_withoutC.vhd:28:34  */
  assign u3_n8 = u3_out1; // (signal)
  /* SRlatch_withoutC.vhd:28:5  */
  nand_gate u3 (
    .in1(s1),
    .in2(s4),
    .out1(u3_out1));
  /* SRlatch_withoutC.vhd:29:34  */
  assign u4_n11 = u4_out1; // (signal)
  /* SRlatch_withoutC.vhd:29:5  */
  nand_gate u4 (
    .in1(s2),
    .in2(s3),
    .out1(u4_out1));
endmodule

