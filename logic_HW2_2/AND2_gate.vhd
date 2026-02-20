library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AND2_gate is
    Port ( IN1 : in  STD_LOGIC;
           IN2 : in  STD_LOGIC;
           OUT1   : out STD_LOGIC);
end AND2_gate;

architecture Behavioral3 of AND2_gate is
begin
    OUT1 <= IN1 and IN2;
end Behavioral3;
