library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity hazard1 is
    port (
			alu_multi_out,mux_out45,P5D3,D1: in std_logic_vector(15 downto 0);
        p3opra,p4opra,p5opra, p4oprc, p5oprc, p2opra: in std_logic_vector(2 downto 0);
        p4opcode,p5opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(15 downto 0)
    );
end entity hazard1;

architecture bhv1 of hazard1 is

begin
   
    process(p3opra, p4oprc, p5oprc, p2opra, p4opcode,p5opcode,p4opra,p5opra)
    begin
         
            if p3opra = p4oprc  and (p4opcode="0001" or p4opcode="0010") then 
                output <= alu_multi_out;
				elsif p4opcode="0011" and p3opra=p4opra then 
                output <= alu_multi_out; 
					 
				elsif p3opra = p5oprc and (p5opcode="0001" or p5opcode="0010") then 
                output <= mux_out45;
				elsif p5opcode="0011" and p3opra=p5opra then 
                output <= mux_out45;
					 
				elsif p4opcode="0100" then 
                output <= mux_out45;	
					 
				elsif p2opra = p5oprc and (p5opcode="0001" or p5opcode="0010") then 
                output <= P5D3;	 
				elsif p5opcode="0011" and p2opra=p5opra then 
                output <= P5D3;	
					 
            else  
                output <= D1;
            end if;

    end process;
end architecture bhv1;
