library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_level is
    port (
        btn0   : in  std_logic;
        btn1   : in  std_logic;
        switch : in  std_logic_vector(3 downto 0);
        led    : out std_logic_vector(4 downto 0)
    );
end top_level;

architecture structural of top_level is
    -- Include latch_4bit as a component
    component latch_4bit is
        port (
            data_in  : in  std_logic_vector(3 downto 0);
            gate     : in  std_logic;
            data_out : out std_logic_vector(3 downto 0)
        );
    end component;

    -- Include adder_4bit as a component
    component adder_4bit is
        port (
            summand_a : in  std_logic_vector(3 downto 0);
            summand_b : in  std_logic_vector(3 downto 0);
            sum       : out std_logic_vector(3 downto 0);
            carry     : out std_logic
        );
    end component;

    -- Signals for connection of the latches with the adder net
    signal summand_a_latched : std_logic_vector(3 downto 0);
    signal summand_b_latched : std_logic_vector(3 downto 0);
begin
    -- latch_4bit Instanz fuer Summand a
    SUMMAND_A_LATCH_INSTANCE : latch_4bit
        port map (
            data_in  => switch,
            gate     => btn1,
            data_out => summand_a_latched
        );

    -- latch_4bit Instanz fuer Summand b
    SUMMAND_B_LATCH_INSTANCE : latch_4bit
        port map (
            data_in  => switch,
            gate     => btn0,
            data_out => summand_b_latched
        );

    -- adder_4bit Instanz
    ADDER_INSTANCE : adder_4bit
        port map (
            summand_a => summand_a_latched,
            summand_b => summand_b_latched,
            sum       => led(3 downto 0),
            carry     => led(4)
        );
end structural;
