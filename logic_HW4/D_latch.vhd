library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity D_latch is
    Port ( IN_D : in  STD_LOGIC;
        IN_E : in  STD_LOGIC;  
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end D_latch;

architecture Structural13 of D_latch is
    component SR_latch
    Port ( IN_real_S : in  STD_LOGIC;
        IN_real_R : in  STD_LOGIC;
        IN_E : in STD_LOGIC;
        OUT_Q : out  STD_LOGIC;
        OUT_notQ : out STD_LOGIC);
end component;
component INV_gate
port(
    IN1 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;

signal s1,s2,s3 : std_logic;
begin
    
    U1: INV_gate port map(IN_D,s1);
    U2: SR_latch port map(IN_D,s1,IN_E,s2,s3);
    U5: OUT_Q <= s2;
    U6: OUT_notQ <= s3;
end architecture;