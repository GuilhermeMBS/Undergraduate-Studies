library IEEE;
use IEEE.std_logic_1164.all;

entity contDec74192 is
end contDec74192;

architecture behv of contDec74192 is
    signal CLK_up, CLK_down : std_logic;
    signal LOAD, CLR : std_logic;
    signal inputs : std_logic_vector(3 downto 0);
    signal outs : std_logic_vector(3 downto 0);
    signal UP_out, Down_out : std_logic;
    
    signal has_finished : std_logic := '0';
    signal up : std_logic := '0';
    signal down : std_logic := '0';
begin

    uut: entity work.cl74192(contador74192)
    port map(
        CLK_up => CLK_up,
        CLK_down => CLK_down,
        LOAD => LOAD,
        CLR => CLR,
        inputs => inputs,
        outs => outs,
        UP_out => UP_out,
        Down_out => Down_out
    );
clk_up_proc : process begin
    while has_finished = '0' loop
        if up = '1' then
            CLK_up <= '0'; 
            wait for 20 ns;
            CLK_up <= '1';
            wait for 20 ns;
        else 
            CLK_up <= '1';
            wait for 40 ns;
        end if;
    end loop;
    wait;
end process clk_up_proc;

clk_down_proc : process begin
    while has_finished = '0' loop
        if down = '1' then
            CLK_down <= '0'; 
            wait for 20 ns;
            CLK_down <= '1';
            wait for 20 ns;
        else 
            CLK_down <= '1';
            wait for 40 ns;
        end if;
    end loop;
    wait;
end process clk_down_proc;

process begin
    CLR <= '0';
    LOAD <= '1';
    inputs <= "0000";
    wait for 20 ns;

    LOAD <= '0';
    inputs <= "0110";
    wait for 10 ns;

    LOAD <= '1';
    up <= '1';
    wait for 50 ns;

    wait for 80 ns;

    up <= '0';
    down <= '1';
    wait for 100 ns;

    down <= '0';
    CLR <= '1';
    wait for 10 ns;

    CLR <= '0';
    wait for 10 ns;

    has_finished <= '1';
    wait;
end process;
end behv;
