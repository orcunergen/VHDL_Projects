library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY JK_latch_tb IS
END JK_latch_tb;

ARCHITECTURE behavior16 OF JK_latch_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT JK_latch
    PORT(
        IN_J : IN  std_logic;
        IN_K : IN STD_LOGIC;
        IN_E : IN STD_LOGIC;
        OUT_Q : OUT  std_logic;
        OUT_notQ : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN_J : std_logic := '0';
signal IN_K : std_logic := '0';
signal IN_E : std_logic := '0';


     --Outputs
signal OUT_Q: std_logic;
signal OUT_notQ : std_logic;

BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: JK_latch PORT MAP (
        IN_J => IN_J,
        IN_K => IN_K,
        IN_E => IN_E,
        OUT_Q => OUT_Q,
        OUT_notQ => OUT_notQ
        
        
    );

     -- insert stimulus here
    process
    begin
        

        IN_J <= '1';
        IN_K <= '0';
        IN_E <= '0';
        wait for 10 ns;
        IN_J <= '0';
        IN_K <= '1';
        IN_E <= '1';
        wait for 10 ns;
        IN_J <= '1';
        IN_K <= '0';
        IN_E <= '0';
        wait for 10 ns;
        IN_J <= '0';
        IN_K <= '0';
        IN_E <= '1';
        wait for 10 ns;
        IN_J <= '1';
        IN_K <= '1';
        IN_E <= '0';
        wait for 10 ns;
        IN_J <= '1';
        IN_K <= '0';
        IN_E <= '1';
        wait for 10 ns;
        IN_J <= '0';
        IN_K <= '1';
        IN_E <= '0';
        wait for 10 ns;
        
        wait;
    end process;

END;
