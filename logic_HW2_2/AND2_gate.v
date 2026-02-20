module AND2_gate
  (input  IN1,
   input  IN2,
   output OUT1);
  wire n1_o;
  assign OUT1 = n1_o; //(module output)
  /* AND2_gate.vhd:12:17  */
  assign n1_o = IN1 & IN2;
endmodule

