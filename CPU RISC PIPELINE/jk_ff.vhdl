
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity jk_ff is
port(j,k,clock,reset,preset,enable:in std_logic;
     outp : out std_logic);
end jk_ff;

architecture bhv of jk_ff is

signal B : std_logic := '0';

begin
clock_proc:process(clock,j,k,reset,preset,enable,B)
begin
if enable = '1' then
	if(clock'event and clock='0') then
		if(reset='1' and preset = '0') then
			B<='0';
		elsif(reset = '0' and preset = '1') then
			B<='1';
		elsif (j = '1' and k = '1') then
			B <= NOT B;
		elsif (j = '1' and k = '0') then
			B <= '1';
		elsif (j = '0' and k = '1') then
			B <= '0';
		elsif (j = '0' and k = '0') then
			B <= B;		
		end if;
	end if;
	outp <= B;
elsif enable = '0' then
	B<=B;
	outp <= B;
end if;	
end process;

end bhv;


