library IEEE;
use IEEE.std_logic_1164.all;

entity JK74112_test is
end JK74112_test;

architecture behv of JK74112_test is
    signal CLKs : std_logic_vector(1 downto 0);
    signal Js : std_logic_vector(1 downto 0);
    signal Ks : std_logic_vector(1 downto 0);
    signal PREs : std_logic_vector(1 downto 0);
    signal CLRs : std_logic_vector(1 downto 0);
    signal Q1, NQ1, Q2, NQ2 : std_logic;

    signal hasFinished : std_logic := '0';
begin
    uut: entity work.cl74112(JK74112)
    port map(
        CLKs => CLKs,
        Js => Js,
        Ks => Ks,
        PREs => PREs,
        CLRs => CLRs,
        Q1 => Q1,
        NQ1 => NQ1,
        Q2 => Q2,
        NQ2 => NQ2
    );

clk_process : process begin
    while hasFinished = '0' loop
        CLKs <= "00";
        wait for 20 ns;
        CLKs <= "11";
        wait for 20 ns;
    end loop;
    wait;
end process;

process begin
    Js <= "00";
    Ks <= "00";
    CLRs <= "11";
    PREs <= "00";      
    wait for 30 ns;

    CLRs <= "01";
    PREs <= "11";
    wait for 5 ns;

    CLRS <= "10";
    wait for 5 ns;

    Js <= "01";
    CLRS <= "11";
    wait for 25 ns;

    Js <= "10";
    Ks <= "01";
    wait for 25 ns;

    KS <= "11";
    wait for 40 ns;

    hasFinished <= '1';
    wait;                 
end process;
end behv;
