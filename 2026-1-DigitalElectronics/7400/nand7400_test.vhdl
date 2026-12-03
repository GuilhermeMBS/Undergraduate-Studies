library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity nand7400_test is
end nand7400_test;

architecture behv of nand7400_test is
    signal X: std_logic_vector(7 downto 0);
    signal Y: std_logic_vector(3 downto 0);
begin
    uut: entity work.cl_tmp(cl7400)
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
