library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_4bit is
    port (
        summand_a : in  std_logic_vector(3 downto 0);
        summand_b : in  std_logic_vector(3 downto 0);
        sum       : out std_logic_vector(3 downto 0);
        carry     : out std_logic
    );
end adder_4bit;

architecture structural of adder_4bit is
    -- Einbinden der Untermodule aus Aufgabe 3 und 5
    component halfadder is
        port (
            a : in  std_logic;
            b : in  std_logic;
            s : out std_logic;
            c : out std_logic
        );
    end component;

    component fulladder is
        port (
            a    : in  std_logic;
            b    : in  std_logic;
            cin  : in  std_logic;
            s    : out std_logic;
            cout : out std_logic
        );
    end component;

    -- Interne Carry-Leitungen zwischen den 4 Addierstufen
    signal c_internal : std_logic_vector(3 downto 0);
begin
    -- Bit 0: Halbaddierer (kein cin vorhanden)
    HA_BIT0 : halfadder
        port map (
            a => summand_a(0),
            b => summand_b(0),
            s => sum(0),
            c => c_internal(0)
        );

    -- Bits 1 bis 3: Kaskade aus Volladdierern per for...generate
    FA_GEN : for i in 1 to 3 generate
        FA_X : fulladder
            port map (
                a    => summand_a(i),
                b    => summand_b(i),
                cin  => c_internal(i - 1),
                s    => sum(i),
                cout => c_internal(i)
            );
    end generate;

    -- Übertrag der höchsten Stufe auf den Gesamt-Carry-Ausgang legen
    carry <= c_internal(3);
end structural;
