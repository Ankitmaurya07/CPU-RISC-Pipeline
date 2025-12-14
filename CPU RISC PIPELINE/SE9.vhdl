library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity SE9 is
   port(ip: in std_logic_vector(8 downto 0);
			op: out std_logic_vector(15 downto 0));
end entity;

architecture arch of SE9 is

begin
	op(8 downto 0) <= ip(8 downto 0);
	
Loop1: for i in 9 to 15 generate
     op(i) <= '0';
end generate Loop1;
	
	
end arch;