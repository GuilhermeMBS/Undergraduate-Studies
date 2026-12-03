library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity nor7402_test is
end nor7402_test;

architecture behv of nor7402_test is
    signal X: std_logic_vector(7 downto 0);
    signal Y: std_logic_vector(3 downto 0);
begin
    uut: entity work.cl_tmp(cl7402)
    port map(
        inputs => X,
        outs => Y
    );
process begin
    for i in 0 to 255 loop
        X <= std_logic_vector(to_unsigned(i, 8));
        wait for 25 ns;
    end loop;
    wait;
end process;
end behv;
