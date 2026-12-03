library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity decod7442_test is
end decod7442_test;

architecture behv of decod7442_test is
    signal X : std_logic_vector(3 downto 0);
    signal Y: std_logic_vector(9 downto 0);
begin
    uut: entity work.cl7442(decod)
    port map (
        inputs => X,
        outs => Y
    );
process begin
    for i in 0 to 15 loop
        X <= std_logic_vector(to_unsigned(i, 4));
        wait for 100 ns;
    end loop;    
    wait;
end process;
end behv;