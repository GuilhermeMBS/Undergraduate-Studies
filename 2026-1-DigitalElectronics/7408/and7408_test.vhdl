library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity and7408_test is
end and7408_test;

architecture behv of and7408_test is
    signal X: std_logic_vector(7 downto 0) := "00000000";
    signal Y: std_logic_vector(3 downto 0);
begin
    uut: entity work.cl7408(and7408)
    port map(
        inputs => X,
        outs => Y
    );
process begin
    for k in 0 to 3 loop
        for j in 0 to 1 loop
            if j = 0 then 
                X(2*k) <= '0';
            else 
                X(2*k) <= '1';
            end if;
            for i in 0 to 1 loop
                if i = 0 then 
                X(2*k + 1) <= '0';
            else 
                X(2*k + 1) <= '1';
            end if;
                wait for 25 ns;
            end loop;
        end loop;
    end loop;
    wait;
end process;
end behv;