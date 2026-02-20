module INV_gate
  (input  IN1,
   output OUT1);
  wire n1_o;
  assign OUT1 = n1_o; //(module output)
  /* INV_gate.vhd:11:13  */
  assign n1_o = ~IN1;
endmodule

