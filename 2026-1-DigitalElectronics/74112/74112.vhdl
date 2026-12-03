library IEEE;
use IEEE.std_logic_1164.all;

entity cl74112 is
    port (
        CLKs : IN std_logic_vector(1 downto 0);
        Js : IN std_logic_vector(1 downto 0);
        Ks : IN std_logic_vector(1 downto 0);
        PREs : IN std_logic_vector(1 downto 0);
        CLRs : IN std_logic_vector(1 downto 0);
        Q1, NQ1, Q2, NQ2 : OUT std_logic
    );
end cl74112;

architecture JK74112 of cl74112 is
    signal q1_init : std_logic := '0';
    signal q2_init : std_logic := '0';
begin
    process(CLKs(0), PREs(0), CLRs(0))
    begin
        if PREs(0) = '0' then
            q1_init <= '1';
        elsif CLRs(0) = '0' then
            q1_init <= '0';
        elsif (CLKs(0)'event and CLKs(0) = '0') then
            if Js(0) = '1' AND Ks(0) = '0' then
                q1_init <= '1';
            elsif Js(0) = '0' AND Ks(0) = '1' then
                q1_init <= '0';
            elsif Js(0) = '1' AND Ks(0) = '1' then
                q1_init <= NOT(q1_init);
            end if;
        end if;
    end process;

    process(CLKs(1), PREs(1), CLRs(1))
    begin
        if PREs(1) = '0' then
            q2_init <= '1';
        elsif CLRs(1) = '0' then
            q2_init <= '0';
        elsif (CLKs(1)'event and CLKs(1) = '0') then
            if Js(1) = '1' AND Ks(1) = '0' then
                q2_init <= '1';
            elsif Js(1) = '0' AND Ks(1) = '1' then
                q2_init <= '0';
            elsif Js(1) = '1' AND Ks(1) = '1' then
                q2_init <= NOT(q2_init);
            end if;
        end if;
    end process;

    Q1 <= q1_init;
    NQ1 <= NOT(q1_init);
    Q2 <= q2_init;
    NQ2 <= NOT(q2_init);
end JK74112;
