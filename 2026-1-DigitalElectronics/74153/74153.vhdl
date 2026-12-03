library IEEE;
use IEEE.std_logic_1164.all;

entity cl74153 is
    port (
        C1 : IN std_logic_vector(3 downto 0);
        C2 : IN std_logic_vector(3 downto 0);
        keys: IN std_logic_vector(1 downto 0);
        G1, G2: IN std_logic;
        Y1 : OUT std_logic;
        Y2 : OUT std_logic
    );
end cl74153;

architecture mux4x2 of cl74153 is
    signal tmp1, tmp2: std_logic;
begin
    with keys select
        tmp1 <= C1(0) when "00",
               C1(1) when "01",
               C1(2) when "10",
               C1(3) when others;
    Y1 <= tmp1 AND NOT(G1);

    with keys select
        tmp2 <= C2(0) when "00",
               C2(1) when "01",
               C2(2) when "10",
               C2(3) when others;
    Y2 <= tmp2 and NOT(G2);
end mux4x2;