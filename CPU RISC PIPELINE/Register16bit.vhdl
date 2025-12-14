library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.Gates.all;

entity Register16bit is
port(Clk, Reset, enable : in std_logic;
data_in : in std_logic_vector(15 downto 0);
data_out : out std_logic_vector(15 downto 0));
end entity;

architecture bhv of Register16bit is

COMPONENT d_ff
PORT(
clock : IN std_logic;
d : IN std_logic;
reset : IN std_logic;
preset : IN std_logic;
enable : IN std_logic;
outp : OUT std_logic);
END COMPONENT d_ff;

signal a,b,c,d: std_logic := '0';

begin

F1: d_ff port map (clock => Clk,d =>data_in(0),reset => Reset,preset => '0',
							enable => enable, outp => data_out(0));
						
F2: d_ff port map (clock => Clk,d =>data_in(1) ,reset =>Reset,preset => '0',
							enable => enable, outp => data_out(1));	
						
F3: d_ff port map (clock => Clk,d =>data_in(2),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(2));

F4: d_ff port map (clock => Clk,d =>data_in(3),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(3));		

F5: d_ff port map (clock => Clk,d =>data_in(4),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(4));	
	
F6: d_ff port map (clock => Clk,d =>data_in(5),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(5));		
						
F7: d_ff port map (clock => Clk,d =>data_in(6),reset => Reset,preset => '0',
							enable => enable, outp => data_out(6));
						
F8: d_ff port map (clock => Clk,d =>data_in(7) ,reset =>Reset,preset => '0',
							enable => enable, outp => data_out(7));	
						
F9: d_ff port map (clock => Clk,d =>data_in(8),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(8));

F10: d_ff port map (clock => Clk,d =>data_in(9),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(9));		

F11: d_ff port map (clock => Clk,d =>data_in(10),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(10));	
	
F12: d_ff port map (clock => Clk,d =>data_in(11),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(11));	
							
F13: d_ff port map (clock => Clk,d =>data_in(12),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(12));							

F14: d_ff port map (clock => Clk,d =>data_in(13),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(13));

F15: d_ff port map (clock => Clk,d =>data_in(14),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(14));

F16: d_ff port map (clock => Clk,d =>data_in(15),reset =>Reset,preset => '0',
							enable => enable, outp => data_out(15));							
														
	
end bhv;