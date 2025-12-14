library std;
use std.standard.all;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.mat_pak.all;

entity data_memory is 
	port(
		 Reset : in std_logic; -- clear.
		 Clk : in std_logic; -- clock.
		 mem_read: in std_logic;
		 mem_write: in std_logic;
		 mem_a   : in std_logic_vector(15 DOWNTO 0);
		 mem_out   : out std_logic_vector(15 downto 0);
		 mem_d : in std_logic_vector(15 DOWNTO 0)); -- output
end data_memory;

architecture arch of data_memory is 

signal mem_data: matrix(0 to 15, 7 downto 0) :=("10010010","11111111","00010010","01001100",
                                                "11110010","10000010","00010100","01000001",
																"00010010","10000000","00000000","00000000",
                                                "00010010","10000000","00000000","00000001");
-- memory is byte addressable
begin 
m_read:process(Clk,mem_read,Reset,mem_a,mem_write)
begin
if(to_integer(unsigned(mem_a))<=15) then
	if (mem_read ='1') then
		for i in 0 to 7 loop
		mem_out(i)<= mem_data(to_integer(unsigned(mem_a))+1,i);
		end loop;
		for i in 8 to 15 loop
		mem_out(i)<= mem_data(to_integer(unsigned(mem_a)),i-8);
		end loop;

	elsif (Clk='0' and Clk' event) then
	
		if (Reset = '1') then
			mem_out <= "0000000000000000"; 	
		elsif (mem_write = '1') then
			mem_out<="0000000000000000";
			for i in 0 to 7 loop
			mem_data(to_integer(unsigned(mem_a))+1,i) <= mem_d(i);
			end loop;
			for i in 8 to 15 loop
			mem_data(to_integer(unsigned(mem_a)),i-8) <= mem_d(i);
			end loop;
  
		end if;
	end if;
else
	NULL;
end if;
end process;
end arch;


-----------------------------------------------------------


