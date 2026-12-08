library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_4bit_tb is
end adder_4bit_tb;

architecture sim of adder_4bit_tb is
    component adder_4bit is
        port (
            summand_a : in  std_logic_vector(3 downto 0);
            summand_b : in  std_logic_vector(3 downto 0);
            sum       : out std_logic_vector(3 downto 0);
            carry     : out std_logic
        );
    end component;

    signal a_tb     : std_logic_vector(3 downto 0) := (others => '0');
    signal b_tb     : std_logic_vector(3 downto 0) := (others => '0');
    signal sum_tb   : std_logic_vector(3 downto 0);
    signal carry_tb : std_logic;
begin
    UUT : adder_4bit
        port map (
            summand_a => a_tb,
            summand_b => b_tb,
            sum       => sum_tb,
            carry     => carry_tb
        );

    stim_proc : process
    begin
        -- Corner Case 1: 0 + 0 = 0 (sum = 0000, carry = 0)
        a_tb <= "0000";
        b_tb <= "0000";
        wait for 10 ns;

        -- Corner Case 2: 15 + 0 = 15 (sum = 1111, carry = 0)
        a_tb <= "1111";
        b_tb <= "0000";
        wait for 10 ns;

        -- Corner Case 3: 15 + 1 = 16 (sum = 0000, carry = 1)
        a_tb <= "1111";
        b_tb <= "0001";
        wait for 10 ns;

        -- Corner Case 4: 15 + 15 = 30 (sum = 1110, carry = 1)
        a_tb <= "1111";
        b_tb <= "1111";
        wait for 10 ns;

        wait;
    end process;
end sim;
