library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity xor7486_test is
end xor7486_test;

architecture behv of xor7486_test is
    signal X: std_logic_vector(7 downto 0);
    signal Y: std_logic_vector(3 downto 0);
begin
    uut: entity work.cl7486(xor7486)
    port map (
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