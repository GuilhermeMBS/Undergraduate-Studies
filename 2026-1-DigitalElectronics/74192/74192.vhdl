library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cl74192 is
    port (
        CLK_up : IN std_logic;
        CLK_down : IN std_logic;
        LOAD : IN std_logic;
        CLR : IN std_logic;
        inputs: IN std_logic_vector(3 downto 0);
        outs: OUT std_logic_vector(3 downto 0);
        UP_out, Down_out : OUT std_logic
    );
end cl74192;

architecture contador74192 of cl74192 is
    signal out_tmp : std_logic_vector(3 downto 0) := "0000";
    signal CO : std_logic := '1';
    signal DO : std_logic := '1';
begin
    process(CLK_down, CLK_up, CLR, LOAD) 
    begin
        if CLR = '1' then
            out_tmp <= "0000";
        elsif LOAD = '0' then
            if unsigned(inputs) <= 9 then
                out_tmp <= inputs;
            else 
                out_tmp <= "0000";
            end if;
        elsif (CLK_up'event and CLK_up = '1') then
            if out_tmp >= "1001" then
                out_tmp <= "0000";
                CO <= '1';
            else
                out_tmp <= std_logic_vector(unsigned(out_tmp) + 1);
            end if;
        elsif (CLK_up'event and CLK_up = '0') then
            CO <= NOT(out_tmp(0) AND out_tmp(3));
        elsif (CLK_down'event and CLK_down = '1') then
            if out_tmp = "0000" then
                out_tmp <= "1001";
                DO <= '1';
            else
                out_tmp <= std_logic_vector(unsigned(out_tmp) - 1);
            end if;
        elsif (CLK_down'event and CLK_down = '0') then
            DO <= out_tmp(0) OR out_tmp(1) OR out_tmp(2) OR out_tmp(3);
        end if;
    end process;

    outs <= out_tmp;
    UP_out <= CO;
    Down_out <= DO;
end contador74192;
