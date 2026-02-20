library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity NAND_gate is
    Port ( IN1 : in  STD_LOGIC;
        IN2 : in  STD_LOGIC;
        OUT1   : out STD_LOGIC);
end NAND_gate;

architecture Behavioral of NAND_gate is
begin
    OUT1 <= not(IN1 and IN2);
end Behavioral;