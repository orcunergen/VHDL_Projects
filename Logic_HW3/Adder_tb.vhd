library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY Adder_tb IS
END Adder_tb;

ARCHITECTURE behavior3 OF Adder_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT Adder
    PORT(
        INT1_1 : IN  std_logic;
        INT1_2 : IN  std_logic;
        INT1_3 : IN  std_logic;
        INT1_4 : IN  std_logic;
        INT2_1 : IN  std_logic;
        INT2_2 : IN  std_logic;
        INT2_3 : IN  std_logic;
        INT2_4 : IN  std_logic;
        OUT_1 : OUT  std_logic;
        OUT_2 : OUT  std_logic;
        OUT_3 : OUT  std_logic;
        OUT_4 : OUT  std_logic;
        OUT_5 : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal INT1_1 : std_logic := '0';
signal INT1_2 : std_logic := '0';
signal INT1_3 : std_logic := '0';
signal INT1_4 : std_logic := '0';
signal INT2_1 : std_logic := '0';
signal INT2_2 : std_logic := '0';
signal INT2_3 : std_logic := '0';
signal INT2_4 : std_logic := '0';

     --Outputs
signal OUT_1: std_logic;
signal OUT_2 : std_logic;
signal OUT_3: std_logic;
signal OUT_4 : std_logic;
signal OUT_5 : std_LOGIC;
BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: Adder PORT MAP (
        INT1_1 => INT1_1,
        INT2_1 => INT2_1,
        INT1_2 => INT1_2,
        INT2_2 => INT2_2,
        INT1_3 => INT1_3,
        INT2_3 => INT2_3,
        INT1_4 => INT1_4,
        INT2_4 => INT2_4,
        OUT_1 => OUT_1,
        OUT_2 => OUT_2,
        OUT_3 => OUT_3,
        OUT_4 => OUT_4,
        OUT_5 => OUT_5
        
        
    );

     -- insert stimulus here
    process
    begin
        

        INT1_1 <= '0';
        INT2_1 <= '0';
        INT1_2 <= '1';
        INT2_2 <= '0';
        INT1_3 <= '1';
        INT2_3 <= '0';
        INT1_4 <= '1';
        INT2_4 <= '0';
        
        wait for 10 ns;
        INT1_1 <= '1';
        INT2_1 <= '1';
        INT1_2 <= '0';
        INT2_2 <= '1';
        INT1_3 <= '0';
        INT2_3 <= '0';
        INT1_4 <= '1';
        INT2_4 <= '0';
        
        wait for 10 ns;
        INT1_1 <= '1';
        INT2_1 <= '1';
        INT1_2 <= '1';
        INT2_2 <= '1';
        INT1_3 <= '1';
        INT2_3 <= '1';
        INT1_4 <= '1';
        INT2_4 <= '1';
        
        wait for 10 ns;
        INT1_1 <= '0';
        INT2_1 <= '1';
        INT1_2 <= '0';
        INT2_2 <= '0';
        INT1_3 <= '0';
        INT2_3 <= '0';
        INT1_4 <= '1';
        INT2_4 <= '0';
        
        wait for 10 ns;
        INT1_1 <= '0';
        INT2_1 <= '1';
        INT1_2 <= '0';
        INT2_2 <= '0';
        INT1_3 <= '0';
        INT2_3 <= '0';
        INT1_4 <= '0';
        INT2_4 <= '1';
        
        wait for 10 ns;
        INT1_1 <= '1';
        INT2_1 <= '1';
        INT1_2 <= '1';
        INT2_2 <= '1';
        INT1_3 <= '0';
        INT2_3 <= '1';
        INT1_4 <= '0';
        INT2_4 <= '1';
        
        wait for 10 ns;
        INT1_1 <= '0';
        INT2_1 <= '0';
        INT1_2 <= '0';
        INT2_2 <= '0';
        INT1_3 <= '0';
        INT2_3 <= '0';
        INT1_4 <= '0';
        INT2_4 <= '0';
        
        wait for 10 ns;
        INT1_1 <= '1';
        INT2_1 <= '0';
        INT1_2 <= '0';
        INT2_2 <= '0';
        INT1_3 <= '0';
        INT2_3 <= '0';
        INT1_4 <= '0';
        INT2_4 <= '0';
        
       
        wait;
    end process;

END;
