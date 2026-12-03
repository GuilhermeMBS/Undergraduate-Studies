library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity nand7420_test is
end nand7420_test;

architecture behv of nand7420_test is
    signal X : std_logic_vector(7 downto 0) := "00000000";
    signal Y : std_logic_vector(1 downto 0);
begin
    uut: entity work.cl7420(nand7420)
    port map (
        inputs => X,
        outs => Y
    );
process begin
    for k in 0 to 1 loop
        X <= (others => '0');
        for i in 0 to 15 loop
            X(4*k + 3 downto 4*k) <= std_logic_vector(to_unsigned(i, 4));
            wait for 25 ns;
        end loop;
    end loop;
    wait;
end process;
end behv;