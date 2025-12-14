library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.Gates.all;

entity comparator_4 is
    port (
            d1,d2,d3,d4: in std_logic_vector(3 downto 0);
            output: out std_logic);
end entity comparator_4;

architecture bhv1 of comparator_4 is
    signal output1: std_logic_vector(3 downto 0) := "0000";
begin
    
    process(d1, d2, d3, d4)
    begin
        for i in 0 to 3 loop 
            if ((not(d1(i) xor d2(i))) and (not(d1(i) xor d3(i))) and (not(d1(i) xor d4(i)))) = '1' then 
                output1(i) <= '0';
            else 
                output1(i) <= '1';
            end if;
        end loop;

        output <= output1(0) and output1(1) and output1(2) and output1(3);
    end process;

end architecture bhv1;
