library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity or7432_test is
end or7432_test;

architecture behv of or7432_test is
    signal X: std_logic_vector(7 downto 0);
    signal Y: std_logic_vector(3 downto 0);
begin
    uut: entity work.cl7432(or7432)
    port map(
        inputs => X,
        outs => Y
    );
process begin
    for k in 0 to 3 loop
        X <= (others => '0');
        for i in 0 to 3 loop
            X(2*k + 1 downto 2*k) <= std_logic_vector(to_unsigned(i,2));
            wait for 25 ns;
        end loop;
    end loop;
    wait;
end process;
end behv;