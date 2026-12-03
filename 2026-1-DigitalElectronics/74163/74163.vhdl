library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cl74163 is
    port (
        CLK : IN std_logic;
        CLR : IN std_logic;
        LOAD : IN std_logic;
        inputs : IN std_logic_vector(3 downto 0);
        ENs : IN std_logic_vector(1 downto 0);
        outs: OUT std_logic_vector(3 downto 0);
        RC0 : OUT std_logic
    );
end cl74163;

architecture contador74163 of cl74163 is
    signal out_tmp : std_logic_vector(3 downto 0) := "0000";
begin

    process(CLK)
    begin
        if (CLK'event and CLK = '1') then
            if CLR = '0' then
                out_tmp <= "0000";
            elsif LOAD = '0' then
                out_tmp <= inputs;
            elsif ENs = "11" then
                out_tmp <= std_logic_vector(unsigned(out_tmp) + 1);                
            end if;
        end if;
    end process;

    outs <= out_tmp;
    RC0 <= out_tmp(0) AND out_tmp(1) AND out_tmp(2) AND out_tmp(3);
end contador74163;