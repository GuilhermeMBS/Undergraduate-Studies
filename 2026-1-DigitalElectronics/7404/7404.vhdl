library IEEE;
use IEEE.std_logic_1164.all;

entity cl7404 is
    port (
        inputs: IN std_logic_vector(5 downto 0);
        outs: OUT std_logic_vector(5 downto 0)
    );
end cl7404;

architecture inversor of cl7404 is
begin
    outs(0) <= NOT(inputs(0));
    outs(1) <= NOT(inputs(1));
    outs(2) <= NOT(inputs(2));
    outs(3) <= NOT(inputs(3));
    outs(4) <= NOT(inputs(4));
    outs(5) <= NOT(inputs(5));
end inversor;