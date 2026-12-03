library IEEE;
use IEEE.std_logic_1164.all;

entity cl7420 is
    port (
        inputs: IN std_logic_vector(7 downto 0);
        outs: OUT std_logic_vector(1 downto 0)
    );
end cl7420;

architecture nand7420 of cl7420 is
    -- 
begin
    outs(0) <= NOT (inputs(0) AND inputs(1) AND inputs(2) AND inputs(3));
    outs(1) <= NOT (inputs(4) AND inputs(5) AND inputs(6) AND inputs(7));
end nand7420;