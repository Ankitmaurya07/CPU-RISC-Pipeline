library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity demux8 is
   port(S: in std_logic_vector(2 downto 0); 
	outp: out std_logic_vector(7 downto 0));
end entity demux8;
  
architecture arch of demux8 is
begin
	mux_proc : process (S) 
	begin
		if S = "000" then
			outp <= "00000001";
		elsif S = "001" then
			outp <= "00000010";
		elsif S = "010" then
			outp <= "00000100";
		elsif S = "011" then
			outp <= "00001000";
		elsif S = "100" then
			outp <= "00010000";
		elsif S = "101" then
			outp <= "00100000";
		elsif S = "110" then
			outp <= "01000000";
		elsif S = "111" then
			outp <= "10000000";
		end if;
	end process mux_proc;
end architecture arch;