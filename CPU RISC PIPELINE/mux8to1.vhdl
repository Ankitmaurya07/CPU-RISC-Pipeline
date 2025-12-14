library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux8to1 is
   port(
		S: in std_logic_vector(2 downto 0);
		D1,D2,D3,D4,D5,D6,D7: in std_logic_vector(15 downto 0);
		Y: out std_logic_vector(15 downto 0)
	);
end entity mux8to1;
  
architecture arch of mux8to1 is
begin
	mux_proc : process (S, D1, D2, D3, D4, D5, D6, D7) 
	begin
		
		if S = "001" then
			Y <= D1;
		elsif S = "010" then
			Y <= D2;
		elsif S = "011" then
			Y <= D3;
		elsif S = "100" then
			Y <= D4;
		elsif S = "101" then
			Y <= D5;
		elsif S = "110" then
			Y <= D6;
		elsif S = "111" then
			Y <= D7;
		end if;
	end process mux_proc;
end architecture arch;