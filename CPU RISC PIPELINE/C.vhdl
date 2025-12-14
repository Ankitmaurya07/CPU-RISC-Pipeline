library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity C is
	port (
			clk, C_in, wr: in std_logic;
			C_out: out std_logic);
end entity C;

architecture bhv1 of C is
	signal Cs: std_logic := '0';

	begin
		C_out <= Cs;
		

		edit_process: process(clk)
		begin
			if(falling_edge(clk)) then
				if (wr = '1')then
					Cs <= C_in;
					
				else 
					Cs <= Cs;
				end if;
				
			else 
				Cs <= Cs;
			end if;
			
		end process;
end architecture bhv1;