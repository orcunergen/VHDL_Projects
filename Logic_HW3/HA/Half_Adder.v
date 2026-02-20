module Half_Adder
  (input  IN1,
   input  IN2,
   output sum,
   output carry);
  wire n2_o;
  wire n3_o;
  assign sum = n2_o; //(module output)
  assign carry = n3_o; //(module output)
  /* Half_Adder.vhd:13:16  */
  assign n2_o = IN1 ^ IN2;
  /* Half_Adder.vhd:14:18  */
  assign n3_o = IN1 & IN2;
endmodule

