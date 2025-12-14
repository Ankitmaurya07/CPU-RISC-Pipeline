library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity PR1 is
	port (
			clk, PR1_WR: in std_logic;
			sel_lines, pc, ins: in std_logic_vector(15 downto 0);
			sel_lineso, pco, inso: out std_logic_vector(15 downto 0));
end entity PR1;

architecture bhv1 of PR1 is
	signal sel_liness, pcs,inss: std_logic_vector(15 downto 0) := "0000000000000000";

	begin
		sel_lineso <= sel_liness;
		pco <= pcs;
		inso <= inss;
		

		edit_process: process(clk)
		begin
			if(falling_edge(clk)) then
				if (PR1_WR = '1')then
					sel_liness <= sel_lines;
					pcs <= pc;
					inss <= ins;
					
				else 
					sel_liness <= sel_liness;
					pcs <= pcs;
					inss <= inss;
				end if;
				
			else 
				sel_liness <= sel_liness;
				pcs <= pcs;
				inss <= inss;
			end if;
			
		end process;
end architecture bhv1;