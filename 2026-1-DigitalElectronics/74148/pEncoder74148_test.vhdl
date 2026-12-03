library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity pEncoder74148_test is
end pEncoder74148_test;

architecture behv of pEncoder74148_test is
    signal X : std_logic_vector(7 downto 0);
    signal Y: std_logic_vector(2 downto 0);
    signal EI, GS, EO: std_logic;
begin
    uut: entity work.cl74148(pEncod)
    port map (
        inputs => X,
        outs => Y,
        EN => EI,
        GS => GS,
        EO => EO
    );
process begin
    EI <= '1';
    X <= "11111111";
    wait for 100 ns;
    
    EI <= '0';
    wait for 100 ns;

    for i in 0 to 7 loop
        X(i) <= '0';
        wait for 100 ns;
    end loop;  
    wait;
end process;
end behv;