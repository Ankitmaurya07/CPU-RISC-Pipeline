library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity Testbench is 
end entity Testbench;
 
architecture TB_BEHAVIOR of Testbench is 

component CPU is
   port(Reset,Clk:in std_logic;
	aluout: out std_logic_vector(15 downto 0));
end component; 

signal Clk1,Reset1: std_logic;
signal aluout: std_logic_vector(15 downto 0);

begin

process
begin
Clk1 <= '1'; 
wait for 10 ns; 
Clk1 <= '0';
wait for 10 ns; 
end process;

--reset1 <= '0';

reset1<='0','1' after 400 ns;

add: CPU port map (Reset=>Reset1,Clk=>Clk1,aluout=>aluout);
end TB_BEHAVIOR;