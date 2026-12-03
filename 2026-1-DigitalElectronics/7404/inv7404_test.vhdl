library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity inv7404_test is
end inv7404_test;

architecture behv of inv7404_test is
    signal X: std_logic_vector(5 downto 0);
    signal Y: std_logic_vector(5 downto 0);
begin
    uut: entity work.cl7404(inversor)
    port map(
        inputs => X,
        outs => Y
    );
process begin
    X <= "000000";
    for i in 0 to 5 loop
        X(i) <= '1';
        wait for 50 ns;
        X(i) <= '0';
        wait for 50 ns;
    end loop;
    wait;
end process;
end behv;