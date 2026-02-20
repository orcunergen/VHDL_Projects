library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY SRlatch_withoutC_tb IS
END SRlatch_withoutC_tb;

ARCHITECTURE behavior3 OF SRlatch_withoutC_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT SRlatch_withoutC
    PORT(
        IN_S : IN  std_logic;
        IN_R : IN  std_logic;

        OUT_Q : OUT  std_logic;
        OUT_notQ : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN_S : std_logic := '0';
signal IN_R : std_logic := '0';


     --Outputs
signal OUT_Q: std_logic;
signal OUT_notQ : std_logic;

BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: SRlatch_withoutC PORT MAP (
        IN_S => IN_S,
        IN_R => IN_R,
        OUT_Q => OUT_Q,
        OUT_notQ => OUT_notQ
        
        
    );

     -- insert stimulus here
    process
    begin
        

        IN_S <= '0';
        IN_R <= '0';
        wait for 10 ns;
        IN_S <= '0';
        IN_R <= '1';
        wait for 10 ns;
        IN_S <= '1';
        IN_R <= '1';
        wait for 10 ns;
        IN_S <= '1';
        IN_R <= '0';
        wait for 10 ns;
        
        wait;
    end process;

END;
