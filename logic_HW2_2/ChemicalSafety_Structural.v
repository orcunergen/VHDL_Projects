module inv_gate
  (input  in1,
   output out1);
  wire n31_o;
  assign out1 = n31_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n31_o = ~in1;
endmodule

module or2_gate
  (input  in1,
   input  in2,
   output out1);
  wire n29_o;
  assign out1 = n29_o; //(module output)
  /* OR2_gate.vhd:12:17  */
  assign n29_o = in1 | in2;
endmodule

module and2_gate
  (input  in1,
   input  in2,
   output out1);
  wire n27_o;
  assign out1 = n27_o; //(module output)
  /* AND2_gate.vhd:12:17  */
  assign n27_o = in1 & in2;
endmodule

module ChemicalSafety_Structural
  (input  IN_T,
   input  IN_P,
   input  IN_L,
   input  IN_M,
   output OUT_A,
   output OUT_V);
  wire s1;
  wire s2;
  wire s3;
  wire s4;
  wire s5;
  wire s6;
  wire u1_n2;
  wire u1_out1;
  wire u2_n5;
  wire u2_out1;
  wire u3_n8;
  wire u3_out1;
  wire u4_n11;
  wire u4_out1;
  wire u5_n14;
  wire u5_out1;
  wire u6_n17;
  wire u6_out1;
  wire u7_n20;
  wire u7_out1;
  wire u8_n23;
  wire u8_out1;
  assign OUT_A = u8_n23; //(module output)
  assign OUT_V = u3_n8; //(module output)
  /* ChemicalSafety_Structural.vhd:29:8  */
  assign s1 = u1_n2; // (signal)
  /* ChemicalSafety_Structural.vhd:29:11  */
  assign s2 = u2_n5; // (signal)
  /* ChemicalSafety_Structural.vhd:29:14  */
  assign s3 = u4_n11; // (signal)
  /* ChemicalSafety_Structural.vhd:29:17  */
  assign s4 = u5_n14; // (signal)
  /* ChemicalSafety_Structural.vhd:29:20  */
  assign s5 = u6_n17; // (signal)
  /* ChemicalSafety_Structural.vhd:29:23  */
  assign s6 = u7_n20; // (signal)
  /* ChemicalSafety_Structural.vhd:31:38  */
  assign u1_n2 = u1_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:31:5  */
  and2_gate u1 (
    .in1(IN_T),
    .in2(IN_L),
    .out1(u1_out1));
  /* ChemicalSafety_Structural.vhd:32:37  */
  assign u2_n5 = u2_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:32:5  */
  or2_gate u2 (
    .in1(IN_M),
    .in2(IN_P),
    .out1(u2_out1));
  /* ChemicalSafety_Structural.vhd:33:33  */
  assign u3_n8 = u3_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:33:5  */
  or2_gate u3 (
    .in1(s1),
    .in2(s2),
    .out1(u3_out1));
  /* ChemicalSafety_Structural.vhd:34:32  */
  assign u4_n11 = u4_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:34:5  */
  inv_gate u4 (
    .in1(IN_M),
    .out1(u4_out1));
  /* ChemicalSafety_Structural.vhd:35:36  */
  assign u5_n14 = u5_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:35:5  */
  and2_gate u5 (
    .in1(IN_L),
    .in2(s3),
    .out1(u5_out1));
  /* ChemicalSafety_Structural.vhd:36:38  */
  assign u6_n17 = u6_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:36:5  */
  and2_gate u6 (
    .in1(IN_T),
    .in2(IN_P),
    .out1(u6_out1));
  /* ChemicalSafety_Structural.vhd:37:34  */
  assign u7_n20 = u7_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:37:5  */
  and2_gate u7 (
    .in1(s3),
    .in2(s5),
    .out1(u7_out1));
  /* ChemicalSafety_Structural.vhd:38:33  */
  assign u8_n23 = u8_out1; // (signal)
  /* ChemicalSafety_Structural.vhd:38:5  */
  or2_gate u8 (
    .in1(s4),
    .in2(s6),
    .out1(u8_out1));
endmodule

