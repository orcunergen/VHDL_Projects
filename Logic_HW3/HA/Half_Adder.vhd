library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Half_Adder is
    Port ( IN1 : in  STD_LOGIC;
        IN2 : in  STD_LOGIC;
        sum: out STD_LOGIC;
        carry: out STD_LOGIC );
end Half_Adder;

architecture Dataflow of Half_Adder is
begin
    sum <= IN1 xor IN2;
    carry <= IN1 AND IN2;
end Dataflow;