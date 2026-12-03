library IEEE;
use IEEE.std_logic_1164.all;

entity FFD7474_test is
end FFD7474_test;

architecture behv of FFD7474_test is
    signal D1, D2, CLK1, CLK2 : std_logic;
    signal PRE1, PRE2 : std_logic;
    signal CLR1, CLR2 : std_logic;
    signal Q1, NQ1, Q2, NQ2 : std_logic;

    signal hasFinished : std_logic := '0';
begin
    uut: entity work.cl7474(ff7474)
    port map(
        D1 => D1,
        D2 => D2,
        CLK1 => CLK1,
        CLK2 => CLK2,
        PRE1 => PRE1,
        PRE2 => PRE2,
        CLR1 => CLR1,
        CLR2 => CLR2,
        Q1 => Q1,
        NQ1 => NQ1,
        Q2 => Q2,
        NQ2 => NQ2
    );

clk_process : process begin
    while hasFinished = '0' loop
        CLK1 <= '0';
        CLK2 <= '0';
        wait for 50 ns;
        CLK1 <= '1';
        CLK2 <= '1';
        wait for 50 ns;
    end loop;
    wait;
end process;

process begin
    D1 <= '0';
    D2 <= '0';
    CLR1 <= '1';
    CLR2 <= '1';
    PRE1 <= '0';
    PRE2 <= '0';        
    wait for 75 ns;

    PRE1 <= '1';
    PRE2 <= '1';
    CLR1 <= '0';
    wait for 25 ns;
    
    D1 <= '1';
    D2 <= '0';
    wait for 75 ns;
    hasFinished <= '1';
    wait;                 
end process;
end behv;
