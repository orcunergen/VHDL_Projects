library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SRlatch_withoutC is
    Port ( IN_S : in  STD_LOGIC;
        IN_R : in  STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end SRlatch_withoutC;

architecture Structural of SRlatch_withoutC is
    component INV_gate
    port(
        IN1 : in STD_LOGIC;
        OUT1 : out STD_LOGIC );
end component;
component NAND_gate
port(
    IN1, IN2 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;

signal s1,s2,s3,s4 : std_logic;
begin
    
    U1: INV_gate port map(IN_S,s1);
    U2: INV_gate port map(IN_R,s2);
    U3: NAND_gate port map(s1,s4,s3);
    U4: NAND_gate port map(s2,s3,s4);
    U5: OUT_Q <= s3;
    U6: OUT_notQ <= s4;
end architecture;