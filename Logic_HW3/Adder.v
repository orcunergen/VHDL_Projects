module full_adder
  (input  in1,
   input  in2,
   input  in_c,
   output sum,
   output c_out);
  wire n35_o;
  wire n36_o;
  wire n37_o;
  wire n38_o;
  wire n39_o;
  wire n40_o;
  wire n41_o;
  assign sum = n36_o; //(module output)
  assign c_out = n41_o; //(module output)
  /* FA\Full_Adder.vhd:15:17  */
  assign n35_o = in1 ^ in2;
  /* FA\Full_Adder.vhd:15:26  */
  assign n36_o = n35_o ^ in_c;
  /* FA\Full_Adder.vhd:16:19  */
  assign n37_o = in1 & in_c;
  /* FA\Full_Adder.vhd:16:37  */
  assign n38_o = in2 & in_c;
  /* FA\Full_Adder.vhd:16:29  */
  assign n39_o = n37_o | n38_o;
  /* FA\Full_Adder.vhd:16:56  */
  assign n40_o = in1 & in2;
  /* FA\Full_Adder.vhd:16:48  */
  assign n41_o = n39_o | n40_o;
endmodule

module half_adder
  (input  in1,
   input  in2,
   output sum,
   output carry);
  wire n31_o;
  wire n32_o;
  assign sum = n31_o; //(module output)
  assign carry = n32_o; //(module output)
  /* HA\Half_Adder.vhd:13:16  */
  assign n31_o = in1 ^ in2;
  /* HA\Half_Adder.vhd:14:18  */
  assign n32_o = in1 & in2;
endmodule

module Adder
  (input  INT1_1,
   input  INT1_2,
   input  INT1_3,
   input  INT1_4,
   input  INT2_1,
   input  INT2_2,
   input  INT2_3,
   input  INT2_4,
   output OUT_1,
   output OUT_2,
   output OUT_3,
   output OUT_4,
   output OUT_5);
  wire s1;
  wire s2;
  wire s3;
  wire u1_n5;
  wire u1_n6;
  wire u1_sum;
  wire u1_carry;
  wire u2_n11;
  wire u2_n12;
  wire u2_sum;
  wire u2_c_out;
  wire u3_n17;
  wire u3_n18;
  wire u3_sum;
  wire u3_c_out;
  wire u4_n23;
  wire u4_n24;
  wire u4_sum;
  wire u4_c_out;
  assign OUT_1 = u1_n5; //(module output)
  assign OUT_2 = u2_n11; //(module output)
  assign OUT_3 = u3_n17; //(module output)
  assign OUT_4 = u4_n23; //(module output)
  assign OUT_5 = u4_n24; //(module output)
  /* Adder.vhd:37:8  */
  assign s1 = u1_n6; // (signal)
  /* Adder.vhd:37:11  */
  assign s2 = u2_n12; // (signal)
  /* Adder.vhd:37:14  */
  assign s3 = u3_n18; // (signal)
  /* Adder.vhd:39:43  */
  assign u1_n5 = u1_sum; // (signal)
  /* Adder.vhd:39:49  */
  assign u1_n6 = u1_carry; // (signal)
  /* Adder.vhd:39:5  */
  half_adder u1 (
    .in1(INT1_1),
    .in2(INT2_1),
    .sum(u1_sum),
    .carry(u1_carry));
  /* Adder.vhd:40:46  */
  assign u2_n11 = u2_sum; // (signal)
  /* Adder.vhd:40:52  */
  assign u2_n12 = u2_c_out; // (signal)
  /* Adder.vhd:40:5  */
  full_adder u2 (
    .in1(INT1_2),
    .in2(INT2_2),
    .in_c(s1),
    .sum(u2_sum),
    .c_out(u2_c_out));
  /* Adder.vhd:41:46  */
  assign u3_n17 = u3_sum; // (signal)
  /* Adder.vhd:41:52  */
  assign u3_n18 = u3_c_out; // (signal)
  /* Adder.vhd:41:5  */
  full_adder u3 (
    .in1(INT1_3),
    .in2(INT2_3),
    .in_c(s2),
    .sum(u3_sum),
    .c_out(u3_c_out));
  /* Adder.vhd:42:46  */
  assign u4_n23 = u4_sum; // (signal)
  /* Adder.vhd:42:52  */
  assign u4_n24 = u4_c_out; // (signal)
  /* Adder.vhd:42:5  */
  full_adder u4 (
    .in1(INT1_4),
    .in2(INT2_4),
    .in_c(s3),
    .sum(u4_sum),
    .c_out(u4_c_out));
endmodule

