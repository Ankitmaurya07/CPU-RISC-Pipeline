library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux_2x1_16_bit is
port(A :in std_logic_vector(15 downto 0); B:in std_logic_vector(15 downto 0); sel: in std_logic; Y: out std_logic_vector(15 downto 0)); 
end entity mux_2x1_16_bit;

architecture struct of mux_2x1_16_bit is

begin

    process(A, B, sel)
    begin
        if sel = '0' then
            Y <= A;
        else
            Y <= B;
        end if;
    end process;	
end struct;