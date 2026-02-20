library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Full_Adder is
    Port ( 
        IN1 : in  STD_LOGIC;
        IN2 : in  STD_LOGIC;
        IN_C : in  STD_LOGIC;
        sum: out STD_LOGIC;
        C_out: out STD_LOGIC );
end Full_Adder;

architecture Dataflow2 of Full_Adder is
begin
    sum <= (IN1 xor IN2) xor IN_C ;
    C_out <= (IN1 and IN_C) or (IN2 and IN_C ) or (IN1 AND IN2);
end Dataflow2;