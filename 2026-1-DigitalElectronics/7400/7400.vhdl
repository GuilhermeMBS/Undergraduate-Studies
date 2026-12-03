library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cl_tmp is
    port(
        inputs: IN std_logic_vector(7 downto 0);
        outs: OUT std_logic_vector(3 downto 0)
    );
end cl_tmp;

architecture cl7400 of cl_tmp is
    -- Variáveis
begin
    outs(0) <= NOT(inputs(0) AND inputs(1));
    outs(1) <= NOT(inputs(2) AND inputs(3));
    outs(2) <= NOT(inputs(4) AND inputs(5));
    outs(3) <= NOT(inputs(6) AND inputs(7));
end cl7400;