library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity decod74138_test is
end decod74138_test;

architecture behv of decod74138_test is
    signal X : std_logic_vector(2 downto 0);
    signal Y: std_logic_vector(7 downto 0);
    signal G1, G2A, G2B: std_logic;
begin
    uut: entity work.cl74138(decod)
    port map (
        inputs => X,
        outs => Y,
        G1 => G1,
        G2A => G2A,
        G2B => G2B
    );
process begin
    G1 <= '0';
    G2A <= '0';
    G2B <= '0';
    for i in 0 to 7 loop
        X <= std_logic_vector(to_unsigned(i, 3));
        wait for 100 ns;
    end loop;
    
    G1 <= '1';
    for i in 0 to 7 loop
        X <= std_logic_vector(to_unsigned(i, 3));
        wait for 100 ns;
    end loop;  

    G2A <= '1';
    for i in 0 to 7 loop
        X <= std_logic_vector(to_unsigned(i, 3));
        wait for 100 ns;
    end loop;  
    wait;
end process;
end behv;