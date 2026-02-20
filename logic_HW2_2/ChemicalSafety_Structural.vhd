library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ChemicalSafety_Structural is
    Port ( IN_T : in  STD_LOGIC;
        IN_P : in  STD_LOGIC;
        IN_L : in  STD_LOGIC;
        IN_M : in  STD_LOGIC;
        OUT_A : out  STD_LOGIC;
        OUT_V   : out STD_LOGIC);
end ChemicalSafety_Structural;

architecture Structural of ChemicalSafety_Structural is
    component INV_gate
    port(
        IN1 : in STD_LOGIC;
        OUT1 : out STD_LOGIC );
end component;
component AND2_gate
port(
    IN1, IN2 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;
component OR2_gate
port(
    IN1 , IN2 : in STD_LOGIC;
    OUT1 : out STD_LOGIC );
end component;
signal s1,s2,s3,s4,s5,s6 : std_logic;
begin
    U1: AND2_gate port map(IN_T,IN_L,s1);
    U2: OR2_gate port map(IN_M,IN_P,s2);
    U3: OR2_gate port map(s1,s2,OUT_V);
    U4: INV_gate port map(IN_M,s3);
    U5: AND2_gate port map(IN_L,s3,s4);
    U6: AND2_gate port map(IN_T,IN_P,s5);
    U7: AND2_gate port map(s3,s5,s6);
    U8: OR2_gate port map(s4,s6,OUT_A);
end architecture;