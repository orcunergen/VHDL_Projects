library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY Full_Adder_tb IS
END Full_Adder_tb;

ARCHITECTURE behavior2 OF Full_Adder_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT Full_Adder
    PORT(
        IN1 : IN  std_logic;
        IN2 : IN  std_logic;
        IN_C : IN  std_logic;
        sum : OUT  std_logic;
        C_out : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN1 : std_logic := '0';
signal IN2 : std_logic := '0';
signal IN_C : std_logic := '0';
     --Outputs
signal sum : std_logic;
signal C_out : std_logic;
BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: Full_Adder PORT MAP (
        IN1 => IN1,
        IN2 => IN2,
        IN_C => IN_C,
        sum => sum,
        C_out => C_out
    );

     -- insert stimulus here
    process
    begin
        

        IN1 <= '0';
        IN2 <= '0';
        IN_C <= '0';
        wait for 10 ns;

        IN1 <= '0';
        IN2 <= '0';
        IN_C <= '1';
        wait for 10 ns;

        IN1 <= '0';
        IN2 <= '1';
        IN_C <= '0';
        wait for 10 ns;

        IN1 <= '0';
        IN2 <= '1';
        IN_C <= '1';
        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '0';
        IN_C <= '0';
        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '0';
        IN_C <= '1';
        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '1';
        IN_C <= '0';
        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '1';
        IN_C <= '1';
        wait;
    end process;

END;
