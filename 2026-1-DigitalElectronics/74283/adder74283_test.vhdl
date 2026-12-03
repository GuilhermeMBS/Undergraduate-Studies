library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity adder74283_test is
end adder74283_test;

architecture behv of adder74283_test is
    signal A : std_logic_vector(3 downto 0);
    signal B : std_logic_vector(3 downto 0);
    signal C0 : std_logic;
    signal outs : std_logic_vector(4 downto 0);
begin
    uut: entity work.cl74283(sum4bit)
    port map (
        A => A,
        B => B,
        C0 => C0,
        outs => outs
    );
process begin   
    for i in 0 to 1 loop
        if i = 0 then
            C0 <= '0';
        else 
            C0 <= '1';
        end if;
        for j in 0 to 15 loop
            A <= std_logic_vector(to_unsigned(j, 4));
            for k in 0 to 15 loop
                B <= std_logic_vector(to_unsigned(k, 4));
                wait for 100 ns;
            end loop;
        end loop;
    end loop;
    wait;
end process;
end behv;