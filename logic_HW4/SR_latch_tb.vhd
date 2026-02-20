library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY SR_latch_tb IS
END SR_latch_tb;

ARCHITECTURE behavior13 OF SR_latch_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT SR_latch
    PORT(
        IN_real_S : IN  std_logic;
        IN_real_R : IN  std_logic;

        OUT_Q : OUT  std_logic;
        OUT_notQ : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN_real_S : std_logic := '0';
signal IN_real_R : std_logic := '0';


     --Outputs
signal OUT_Q: std_logic;
signal OUT_notQ : std_logic;

BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: SR_latch PORT MAP (
        IN_real_S => IN_real_S,
        IN_real_R => IN_real_R,
        OUT_Q => OUT_Q,
        OUT_notQ => OUT_notQ
        
        
    );

     -- insert stimulus here
    process
    begin
        

        IN_real_S <= '0';
        IN_real_R <= '0';
        wait for 10 ns;
        IN_real_S <= '0';
        IN_real_R <= '1';
        wait for 10 ns;
        IN_real_S <= '1';
        IN_real_R <= '1';
        wait for 10 ns;
        IN_real_S <= '1';
        IN_real_R <= '0';
        wait for 10 ns;
        
        wait;
    end process;

END;
