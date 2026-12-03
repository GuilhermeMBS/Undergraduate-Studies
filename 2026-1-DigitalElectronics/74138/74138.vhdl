library IEEE;
use IEEE.std_logic_1164.all;

entity cl74138 is
    port (
        inputs: IN std_logic_vector(2 downto 0);
        outs: OUT std_logic_vector(7 downto 0);
        G1, G2A, G2B: IN std_logic
    );
end cl74138;

architecture decod of cl74138 is
    signal isValid: std_logic;
begin
    isValid <= (G1 and NOT(G2A) and NOT(G2B));
    outs(0) <= '0' when inputs = "000" and isValid = '1' else '1';
    outs(1) <= '0' when inputs = "001" and isValid = '1' else '1';
    outs(2) <= '0' when inputs = "010" and isValid = '1' else '1';
    outs(3) <= '0' when inputs = "011" and isValid = '1' else '1';
    outs(4) <= '0' when inputs = "100" and isValid = '1' else '1';
    outs(5) <= '0' when inputs = "101" and isValid = '1' else '1';
    outs(6) <= '0' when inputs = "110" and isValid = '1' else '1';
    outs(7) <= '0' when inputs = "111" and isValid = '1' else '1';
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