library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SR_latch is
    Port ( IN_real_S : in  STD_LOGIC;
        IN_real_R : in  STD_LOGIC;
        IN_E : in STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end SR_latch;

architecture Structural12 of SR_latch is
    component SRlatch_withoutC
    Port ( IN_S : in  STD_LOGIC;
        IN_R : in  STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end component;
component NAND_gate
port(
    IN1, IN2 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;

signal s1,s2,s3,s4 : std_logic;
begin
    
    U1: NAND_gate port map(IN_real_S,IN_E,s1);
    U2: NAND_gate port map(IN_real_R,IN_E,s2);
    U3: SRlatch_withoutC port map(s1,s2,s3,s4);
    U5: OUT_Q <= s3;
    U6: OUT_notQ <= s4;
end architecture;