library IEEE;
use IEEE.std_logic_1164.all;

entity cl74151 is
    port (
        D: IN std_logic_vector(7 downto 0);
        key: IN std_logic_vector(2 downto 0);
        G: IN std_logic;
        Y, W: OUT std_logic
    );
end cl74151;

architecture mux81 of cl74151 is
    signal tmp: std_logic;
begin
    with key select
        tmp <= D(0) when "000",
                D(1) when "001",
                D(2) when "010",
                D(3) when "011",
                D(4) when "100",
                D(5) when "101",
                D(6) when "110",
                D(7) when others;
    Y <= tmp AND NOT(G);
    W <= NOT(tmp AND NOT(G));
end mux81;