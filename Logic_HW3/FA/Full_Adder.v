module Full_Adder
  (input  IN1,
   input  IN2,
   input  IN_C,
   output sum,
   output C_out);
  wire n2_o;
  wire n3_o;
  wire n4_o;
  wire n5_o;
  wire n6_o;
  wire n7_o;
  wire n8_o;
  assign sum = n3_o; //(module output)
  assign C_out = n8_o; //(module output)
  /* FA\Full_Adder.vhd:14:17  */
  assign n2_o = IN1 ^ IN2;
  /* FA\Full_Adder.vhd:14:26  */
  assign n3_o = n2_o ^ IN_C;
  /* FA\Full_Adder.vhd:15:19  */
  assign n4_o = IN1 & IN_C;
  /* FA\Full_Adder.vhd:15:37  */
  assign n5_o = IN2 & IN_C;
  /* FA\Full_Adder.vhd:15:29  */
  assign n6_o = n4_o | n5_o;
  /* FA\Full_Adder.vhd:15:56  */
  assign n7_o = IN1 & IN2;
  /* FA\Full_Adder.vhd:15:48  */
  assign n8_o = n6_o | n7_o;
endmodule

