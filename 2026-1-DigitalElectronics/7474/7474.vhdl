library IEEE;
use IEEE.std_logic_1164.all;

entity cl7474 is
    port (
        D1, D2, CLK1, CLK2 : IN std_logic;
        PRE1, PRE2 : IN std_logic;
        CLR1, CLR2 : IN std_logic;
        Q1, NQ1, Q2, NQ2 : OUT std_logic
    );
end cl7474;

architecture ff7474 of cl7474 is
begin
    process(CLK1, PRE1, CLR1)
    begin
        if CLR1 = '0' then
            Q1 <= '0';
            NQ1 <= '1';
        elsif PRE1 = '0' then
            Q1 <= '1';
            NQ1 <= '0';
        elsif (CLK1'event and CLK1 = '1') then
            Q1 <= D1;
            NQ1 <= NOT(D1);
        end if;
    end process;

    process(CLK2, PRE2, CLR2)
    begin
        if CLR2 = '0' then
            Q2 <= '0';
            NQ2 <= '1';
        elsif PRE2 = '0' then
            Q2 <= '1';
            NQ2 <= '0';
        elsif (CLK2'event and CLK2 = '1') then
            Q2 <= D1;
            NQ2 <= NOT(D1);
        end if;
    end process;
end ff7474;
