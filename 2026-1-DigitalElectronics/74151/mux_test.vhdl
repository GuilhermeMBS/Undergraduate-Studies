library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux_test is
end mux_test;

architecture behv of mux_test is
    signal D : std_logic_vector(7 downto 0);
    signal selects : std_logic_vector(2 downto 0);
    signal Y, W, G: std_logic;
begin
    uut: entity work.cl74151(mux81)
    port map (
        D => D,
        key => selects,
        G => G,
        Y => Y,
        W => W
    );
process begin
    G <= '1';
    D <= "00000000";
    for i in 0 to 7 loop
        selects <= std_logic_vector(to_unsigned(i, 3));
        D(i) <= '1';
        wait for 100 ns;
        D(i) <= '0';
    end loop;

    G <= '0';
    for i in 0 to 7 loop
        selects <= std_logic_vector(to_unsigned(i, 3));
        D(i) <= '1';
        wait for 100 ns;
        D(i) <= '0';
        wait for 100 ns;
    end loop;
    wait;
end process;
end behv;