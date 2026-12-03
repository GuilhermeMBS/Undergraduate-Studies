library IEEE;
use IEEE.std_logic_1164.all;

entity cl7427 is
    port (
        inputs: IN std_logic_vector(8 downto 0);
        outs: OUT std_logic_vector(2 downto 0)
    );
end cl7427;

architecture nor7427 of cl7427 is
    -- 
begin
    outs(0) <= NOT (inputs(0) OR inputs(1) OR inputs(2));
    outs(1) <= NOT (inputs(3) OR inputs(4) OR inputs(5));
    outs(2) <= NOT (inputs(6) OR inputs(7) OR inputs(8));
end nor7427;