library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

ENTITY Half_Adder_tb IS
END Half_Adder_tb;

ARCHITECTURE behavior OF Half_Adder_tb IS
    
    -- Component Declaration for the Unit Under Test (UUT)
    
    COMPONENT Half_Adder
    PORT(
        IN1 : IN  std_logic;
        IN2 : IN  std_logic;
        sum : OUT  std_logic;
        carry : OUT std_logic
        
    );
END COMPONENT;


   --Inputs
signal IN1 : std_logic := '0';
signal IN2 : std_logic := '0';

     --Outputs
signal sum : std_logic;
signal carry : std_logic;
BEGIN
    
    -- Instantiate the Unit Under Test (UUT)
    uut: Half_Adder PORT MAP (
        IN1 => IN1,
        IN2 => IN2,
        sum => sum,
        carry => carry
    );

     -- insert stimulus here
    process
    begin
        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '0';

        wait for 10 ns;

        IN1 <= '0';
        IN2 <= '1';

        wait for 10 ns;

        IN1 <= '1';
        IN2 <= '1';
        
        wait for 10 ns;

        IN1 <= '0';
        IN2 <= '0';

        wait;
    end process;

END;
