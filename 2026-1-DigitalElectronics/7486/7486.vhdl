library IEEE;
use IEEE.std_logic_1164.all;

entity cl7486 is
    port (
        inputs: IN std_logic_vector(7 downto 0);
        outs: OUT std_logic_vector(3 downto 0)
    );
end cl7486;

architecture xor7486 of cl7486 is
    -- 
begin
    outs(0) <= (inputs(0) XOR inputs(1));
    outs(1) <= (inputs(2) XOR inputs(3));
    outs(2) <= (inputs(4) XOR inputs(5));
    outs(3) <= (inputs(6) XOR inputs(7));
end xor7486;