library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity JK_ff is
    Port ( IN_J : in  STD_LOGIC;
        IN_K : in  STD_LOGIC;
        IN_E : in  STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end JK_ff;

architecture Structural17 of JK_ff is
    component JK_latch
    Port ( IN_J : in  STD_LOGIC;
        IN_K : in  STD_LOGIC;
        IN_E : in STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end component;
component INV_gate
port(
    IN1 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;

signal s1,s2,s3,s4,s5: STD_LOGIC;
begin
    
    U1: INV_gate port map(IN_E,s1);
    U2: JK_latch port map(IN_J,IN_K,IN_E,s2,s3);
    U3: JK_latch port map(s2,s3,s1,s4,s5);
    OUT_Q <= s4;
    OUT_notQ <= s5;
end architecture;