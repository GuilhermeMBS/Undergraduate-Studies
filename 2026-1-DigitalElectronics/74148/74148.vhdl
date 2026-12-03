library IEEE;
use IEEE.std_logic_1164.all;

entity cl74148 is
    port (
        inputs: IN std_logic_vector(7 downto 0);
        outs: OUT std_logic_vector(2 downto 0);
        EO, GS: OUT std_logic;
        EN: IN std_logic
    );
end cl74148;

architecture pEncod of cl74148 is
begin
    outs <= "000" when inputs(7) = '0' AND EN = '0' else
            "001" when inputs(6) = '0' AND EN = '0' else
            "010" when inputs(5) = '0' AND EN = '0' else
            "011" when inputs(4) = '0' AND EN = '0' else
            "100" when inputs(3) = '0' AND EN = '0' else
            "101" when inputs(2) = '0' AND EN = '0' else
            "110" when inputs(1) = '0' AND EN = '0' else
            "111";
    EO <=   '0' when inputs = "11111111" AND EN = '0' else
            '1';
    GS <=   '1' when EN = '1' OR inputs = "11111111" else
            '0';
end pEncod;