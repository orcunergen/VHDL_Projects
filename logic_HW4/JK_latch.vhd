library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity JK_latch is
    Port ( IN_J : in  STD_LOGIC;
        IN_K : in  STD_LOGIC;
        IN_E : in STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end JK_latch;

architecture Structural16 of JK_latch is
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

signal s1,s2,s3,s4,s5,s6 : std_logic;
begin
    s5 <=(IN_J and IN_E);
    s6 <=(IN_K and IN_E);
    U1: NAND_gate port map(s5,s4,s1);
    U2: NAND_gate port map(s6,s3,s2);
    U3: SRlatch_withoutC port map(s1,s2,s3,s4);
    OUT_Q <= s3;
    OUT_notQ <= s4;
end architecture;