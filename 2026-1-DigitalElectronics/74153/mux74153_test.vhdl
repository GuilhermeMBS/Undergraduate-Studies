library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux74153_test is
end mux74153_test;

architecture behv of mux74153_test is
    signal C1 : std_logic_vector(3 downto 0);
    signal C2 : std_logic_vector(3 downto 0);
    signal selects : std_logic_vector(1 downto 0);
    signal Y1, Y2, G1, G2: std_logic;
begin
    uut: entity work.cl74153(mux4x2)
    port map (
        C1 => C1,
        C2 => C2,
        keys => selects,
        G1 => G1,
        G2 => G2,
        Y1 => Y1,
        Y2 => Y2
    );
process begin
    G1 <= '1';
    G2 <= '1';
    C1 <= "0000";
    C2 <= "0000";
    for i in 0 to 3 loop
        selects <= std_logic_vector(to_unsigned(i, 2));
        C1(i) <= '1';
        C2(i) <= '1';
        wait for 100 ns;
        C1(i) <= '0';
        C2(i) <= '0';
    end loop;

    G1 <= '0';
    for i in 0 to 3 loop
        selects <= std_logic_vector(to_unsigned(i, 2));
        C1(i) <= '1';
        C2(i) <= '1';
        wait for 100 ns;
        C1(i) <= '0';
        C2(i) <= '0';
        wait for 100 ns;
    end loop;

    G2 <= '0';
    for i in 0 to 3 loop
        selects <= std_logic_vector(to_unsigned(i, 2));
        C1(i) <= '1';
        C2(i) <= '0'; 
        wait for 100 ns;
        C1(i) <= '0';
        C2(i) <= '1';              
        wait for 100 ns;
    end loop;
    wait;
end process;
end behv;