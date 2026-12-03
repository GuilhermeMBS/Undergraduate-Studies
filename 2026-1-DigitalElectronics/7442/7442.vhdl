library IEEE;
use IEEE.std_logic_1164.all;

entity cl7442 is
    port (
        inputs: IN std_logic_vector(3 downto 0);
        outs: OUT std_logic_vector(9 downto 0)
    );
end cl7442;

architecture decod of cl7442 is
begin
    outs(0) <= '0' when inputs = "0000" else '1';
    outs(1) <= '0' when inputs = "0001" else '1';
    outs(2) <= '0' when inputs = "0010" else '1';
    outs(3) <= '0' when inputs = "0011" else '1';
    outs(4) <= '0' when inputs = "0100" else '1';
    outs(5) <= '0' when inputs = "0101" else '1';
    outs(6) <= '0' when inputs = "0110" else '1';
    outs(7) <= '0' when inputs = "0111" else '1';
    outs(8) <= '0' when inputs = "1000" else '1';
    outs(9) <= '0' when inputs = "1001" else '1';
    -- outs(0) <= (inputs(0) OR inputs(1) OR inputs(2) OR inputs(3));
    -- outs(1) <= (NOT(inputs(0)) OR inputs(1) OR inputs(2) OR inputs(3));
    -- outs(2) <= (inputs(0) OR NOT(inputs(1)) OR inputs(2) OR inputs(3));
    -- outs(3) <= (NOT(inputs(0)) OR NOT(inputs(1)) OR inputs(2) OR inputs(3));
    -- outs(4) <= (inputs(0) OR inputs(1) OR NOT(inputs(2)) OR inputs(3));   
    -- outs(5) <= (NOT(inputs(0)) OR inputs(1) OR NOT(inputs(2)) OR inputs(3));
    -- outs(6) <= (inputs(0) OR NOT(inputs(1)) OR NOT(inputs(2)) OR inputs(3));
    -- outs(7) <= (NOT(inputs(0)) OR NOT(inputs(1)) OR NOT(inputs(2)) OR inputs(3));
    -- outs(8) <= (inputs(0) OR inputs(1) OR inputs(2) OR NOT(inputs(3)));
    -- outs(9) <= (NOT(inputs(0)) OR inputs(1) OR inputs(2) OR NOT(inputs(3)));
end decod;