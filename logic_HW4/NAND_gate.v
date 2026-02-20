module NAND_gate
  (input  IN1,
   input  IN2,
   output OUT1);
  wire n1_o;
  wire n2_o;
  assign OUT1 = n2_o; //(module output)
  /* NAND_gate.vhd:12:21  */
  assign n1_o = IN1 & IN2;
  /* NAND_gate.vhd:12:13  */
  assign n2_o = ~n1_o;
endmodule

