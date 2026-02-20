library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity INV_gate is
    Port ( IN1 : in  STD_LOGIC;         
           OUT1   : out STD_LOGIC);
end INV_gate;

architecture Behavioral4 of INV_gate is
begin
    OUT1 <= not IN1;
end Behavioral4;