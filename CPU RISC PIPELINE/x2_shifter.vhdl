library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity x2_shifter is
port(A:in std_logic_vector (15 downto 0);Y:out std_logic_vector (15 downto 0));
end entity x2_shifter;

architecture struct of x2_shifter is
begin
	
	process(A)
	begin
	Y(0)<='0';
	
	for i in 0 to 14 loop
		Y(i+1)<=A(i);
	end loop;
	end process;

end struct;