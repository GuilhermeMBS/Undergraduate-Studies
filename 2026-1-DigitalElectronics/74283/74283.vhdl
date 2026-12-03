library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity cl74283 is
    port (
        A : IN std_logic_vector(3 downto 0);
        B : IN std_logic_vector(3 downto 0);
        C0 : IN std_logic;
        outs : OUT std_logic_vector(4 downto 0)
    );
end cl74283;

architecture sum4bit of cl74283 is
    signal carryOver, sum : std_logic_vector(4 downto 0);
begin
    carryOver(0) <= C0;
    adder : for i in 0 to 3 generate
    begin
        outs(i) <= A(i) XOR B(i) XOR carryOver(i);
        carryOver(i+1) <= (A(i) AND B(i)) OR ((A(i) XOR B(i)) AND carryOver(i));
    end generate;
    outs(4) <= carryOver(4);
end sum4bit;