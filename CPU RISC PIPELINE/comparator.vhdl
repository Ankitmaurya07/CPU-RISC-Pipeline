library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparator is
    port (
        d1, d2: in std_logic_vector(15 downto 0);
        opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(2 downto 0)
    );
end entity comparator;

architecture bhv1 of comparator is
    signal a_unsigned, b_unsigned: unsigned(15 downto 0);
    signal outp: std_logic_vector(1 downto 0);
begin
    a_unsigned <= unsigned(d1);
    b_unsigned <= unsigned(d2);
    
    -- Comparison logic for d1 and d2
	 process(a_unsigned,b_unsigned)
	 begin
    if a_unsigned = b_unsigned then 
        outp <= "00";
    elsif a_unsigned < b_unsigned then 
        outp <= "01";
	 elsif a_unsigned>b_unsigned then 
	 outp<="11";
    end if;
	 end process;
    
    -- Output logic based on opcode
    process(opcode, outp)
    begin
        case opcode is
            when "1000" =>
                if outp = "00" then 
                    output <= "000";
                else 
                    output <= "001";
                end if;
            when "1001" =>
                if outp = "01" then 
                    output <= "000";
						else 
                    output <= "001";
                end if;
					 
				when "1010" =>
                if outp = "00" or outp ="01" then 
                    output <= "000";
					else 
                    output <= "001";
                end if;
					 
					when "1100"=>
					output<="000";
					
					when "1111"=>
					output<="110";
					
            when others =>
                output <= (others => '0'); -- Handle other cases if necessary
        end case;
		  
    end process;
end architecture bhv1;
