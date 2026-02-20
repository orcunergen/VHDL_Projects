library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity OR_gate is
    Port ( IN1 : in  STD_LOGIC;
           IN2 : in  STD_LOGIC;
           OUT1   : out STD_LOGIC);
end OR_gate;

architecture Behavioral of OR_gate is
begin
    OUT1 <= IN1 or IN2;
end Behavioral;