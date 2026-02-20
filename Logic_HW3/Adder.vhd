library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Adder is
    Port ( INT1_1 : in  STD_LOGIC;
        INT1_2 : in  STD_LOGIC;
        INT1_3 : in  STD_LOGIC;
        INT1_4 : in  STD_LOGIC;
        INT2_1 : in  STD_LOGIC;
        INT2_2 : in STD_LOGIC;
        INT2_3 : in  STD_LOGIC;
        INT2_4 : in  STD_LOGIC;
        OUT_1 : out STD_LOGIC;
        OUT_2 : out STD_LOGIC;
        OUT_3 : out STD_LOGIC;
        OUT_4 : out STD_LOGIC;
        OUT_5 : out STD_LOGIC);
end Adder;

architecture Structural of Adder is
    component Half_Adder
    Port (
        IN1 : in  STD_LOGIC;
        IN2 : in  STD_LOGIC;
        sum: out STD_LOGIC;
        carry: out STD_LOGIC );
end component;

component Full_Adder
Port (
    IN1 : in STD_LOGIC;
    IN2 : in  STD_LOGIC;
    IN_C : in  STD_LOGIC;
    sum: out STD_LOGIC;
    C_out: out STD_LOGIC );
end component;
signal s1,s2,s3 : std_logic;
begin
    U1: Half_Adder port map(INT1_1,INT2_1,OUT_1,s1);
    U2: Full_Adder port map(INT1_2,INT2_2,s1,OUT_2,s2);
    U3: Full_Adder port map(INT1_3,INT2_3,s2,OUT_3,s3);
    U4: Full_Adder port map(INT1_4,INT2_4,s3,OUT_4,OUT_5);
 
end architecture;