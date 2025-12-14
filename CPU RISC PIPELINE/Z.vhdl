library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity Z is
	port (
			clk, Z_in, wr: in std_logic;
			Z_out: out std_logic);
end entity Z;

architecture bhv1 of Z is
	signal Zs: std_logic := '0';

	begin
		Z_out <= Zs;
		

		edit_process: process(clk)
		begin
			if(falling_edge(clk)) then
				if (wr = '1')then
					Zs <= Z_in;
					
				else 
					Zs <= Zs;
				end if;
				
			else 
				Zs <= Zs;
			end if;
			
		end process;
end architecture bhv1;