library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity OR2_gate is
    Port ( IN1 : in  STD_LOGIC;
           IN2 : in  STD_LOGIC;
           OUT1   : out STD_LOGIC);
end OR2_gate;

architecture Behavioral2 of OR2_gate is
begin
    OUT1 <= IN1 or IN2;
end Behavioral2;