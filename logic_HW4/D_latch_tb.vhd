library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY D_latch_tb IS
END D_latch_tb;

ARCHITECTURE behavior14 OF D_latch_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT D_latch
    PORT(
        IN_D : IN  std_logic;
        IN_E : IN STD_LOGIC;
        OUT_Q : OUT  std_logic;
        OUT_notQ : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN_E : std_logic := '0';
signal IN_D : std_logic := '0';


     --Outputs
signal OUT_Q: std_logic;
signal OUT_notQ : std_logic;

BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: D_latch PORT MAP (
        IN_D => IN_D,
        IN_E => IN_E,
        OUT_Q => OUT_Q,
        OUT_notQ => OUT_notQ
        
        
    );

     -- insert stimulus here
    process
    begin
        

        IN_D <= '0';
        IN_E <= '0';
        wait for 10 ns;
        IN_D <= '0';
        IN_E <= '1';
        wait for 10 ns;
        IN_D <= '1';
        IN_E <= '0';
        wait for 10 ns;
        IN_D <= '1';
        IN_E <= '1';
        wait for 10 ns;
        
        wait;
    end process;

END;
