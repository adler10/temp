library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fulladder_tb is
end fulladder_tb;

architecture sim of fulladder_tb is
    component fulladder is
        port (
            a    : in  std_logic;
            b    : in  std_logic;
            cin  : in  std_logic;
            s    : out std_logic;
            cout : out std_logic
        );
    end component;

    signal a_tb    : std_logic := '0';
    signal b_tb    : std_logic := '0';
    signal cin_tb  : std_logic := '0';
    signal s_tb    : std_logic;
    signal cout_tb : std_logic;
begin
    UUT : fulladder
        port map (
            a    => a_tb,
            b    => b_tb,
            cin  => cin_tb,
            s    => s_tb,
            cout => cout_tb
        );

    stim_proc : process
    begin
        -- a, b, cin -> s, cout
        a_tb <= '0'; b_tb <= '0'; cin_tb <= '0'; wait for 10 ns; -- s=0, cout=0
        a_tb <= '1'; b_tb <= '0'; cin_tb <= '0'; wait for 10 ns; -- s=1, cout=0
        a_tb <= '0'; b_tb <= '1'; cin_tb <= '0'; wait for 10 ns; -- s=1, cout=0
        a_tb <= '1'; b_tb <= '1'; cin_tb <= '0'; wait for 10 ns; -- s=0, cout=1
        a_tb <= '0'; b_tb <= '0'; cin_tb <= '1'; wait for 10 ns; -- s=1, cout=0
        a_tb <= '1'; b_tb <= '0'; cin_tb <= '1'; wait for 10 ns; -- s=0, cout=1
        a_tb <= '0'; b_tb <= '1'; cin_tb <= '1'; wait for 10 ns; -- s=0, cout=1
        a_tb <= '1'; b_tb <= '1'; cin_tb <= '1'; wait for 10 ns; -- s=1, cout=1

        wait;
    end process;
end sim;
