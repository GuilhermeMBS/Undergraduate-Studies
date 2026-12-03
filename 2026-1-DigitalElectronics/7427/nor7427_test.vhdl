library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity nor7427_test is
end nor7427_test;

architecture behv of nor7427_test is
    signal X: std_logic_vector(8 downto 0);
    signal Y: std_logic_vector(2 downto 0);
begin
    uut: entity work.cl7427(nor7427)
    port map(
        inputs => X,
        outs => Y
    );
process begin
    for k in 0 to 2 loop
        X <= (others => '0');
        for i in 0 to 7 loop
            X(3*k + 2 downto 3*k) <= std_logic_vector(to_unsigned(i, 3));
            wait for 25 ns;
        end loop;
    end loop;
    wait;
end process;
end behv;