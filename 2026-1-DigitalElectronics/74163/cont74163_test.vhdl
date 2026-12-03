library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cont74163_test is
end cont74163_test;

architecture behv of cont74163_test is
    signal CLK : std_logic;
    signal CLR : std_logic;
    signal LOAD : std_logic;
    signal inputs : std_logic_vector(3 downto 0);
    signal ENs : std_logic_vector(1 downto 0);
    signal outs: std_logic_vector(3 downto 0);
    signal RC0 : std_logic;

    signal has_finished : std_logic := '0';
begin
    uut: entity work.cl74163(contador74163)
    port map(
        CLK => CLK,
        CLR => CLR,
        LOAD => LOAD,
        inputs => inputs,
        ENs => ENs,
        outs => outs,
        RC0 => RC0
    );

clk_process : process begin
    while has_finished = '0' loop
        CLK <= '0'; 
        wait for 20 ns;
        CLK <= '1'; -- Borda de subida
        wait for 20 ns;
    end loop;
    wait;
end process clk_process;

process begin
    CLR <= '1';
    LOAD <= '1';
    ENS <= "11";
    for i in 0 to 15 loop
        inputs <= std_logic_vector(to_unsigned(i, 4));
        wait for 25 ns;
    end loop;

    ENs <= "00";
    CLR <= '0';
    wait for 25 ns;
    
    CLR <= '1';
    inputs <= "1001";
    LOAD <= '0';
    wait for 45 ns;

    LOAD <= '1';
    ENS <= "11";
    wait for 245 ns;

    ClR <= '0';
    wait for 15 ns;

    CLR <= '1';
    has_finished <= '1';
    wait;                 
end process;
end behv;
