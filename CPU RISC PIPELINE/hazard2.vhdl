library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity hazard2 is
    port (
			alu_multi_out,mux_out45,P5D3,D2: in std_logic_vector(15 downto 0);
        p3oprb,p4oprb,p5oprb, p4oprc, p5oprc, p2oprb: in std_logic_vector(2 downto 0);
        p4opcode,p5opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(15 downto 0)
    );
end entity hazard2;

architecture bhv1 of hazard2 is

begin
   
    process(p3oprb, p4oprc, p5oprc, p2oprb, p4opcode,p5opcode,p4oprb,p5oprb)
    begin
         
            if p3oprb = p4oprc  and (p4opcode="0001" or p4opcode="0010") then 
                output <= alu_multi_out;
				elsif p4opcode="0000" and p3oprb=p4oprb then 
                output <= alu_multi_out; 
					 
				elsif p3oprb = p5oprc and (p5opcode="0001" or p5opcode="0010") then 
                output <= mux_out45;
				elsif p5opcode="0000" and p3oprb=p5oprb then 
                output <= mux_out45;		
					 
				elsif p2oprb = p5oprc and (p5opcode="0001" or p5opcode="0010") then 
                output <= P5D3;	 
				elsif p5opcode="0000" and p2oprb=p5oprb then 
                output <= P5D3;	
					 
            else  
                output <= D2;
            end if;

    end process;
end architecture bhv1;
