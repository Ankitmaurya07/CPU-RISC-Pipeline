library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux_4x1_1_bit is
port(A :in std_logic; B:in std_logic; C:in std_logic; D:in std_logic; sel: in std_logic_vector(1 downto 0); Y: out std_logic); 
end entity mux_4x1_1_bit;

architecture struct of mux_4x1_1_bit is

begin

    process(A,B,C,D,sel)
    begin
        if sel = "00" then
            Y <= A;
        elsif sel ="01" then
            Y <= B;
		  elsif sel="10" then
				Y<=C;
			elsif sel="11" then
				Y<=D;
        end if;
    end process;	
end struct;