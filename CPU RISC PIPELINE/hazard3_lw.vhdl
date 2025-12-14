library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity hazard3_lw is
    port (
        p4opcode: in std_logic_vector(3 downto 0);
		  pc_wr,pr1_wr,pr2_wr,pr3_wr: out std_logic
    );
end entity hazard3_lw;

architecture bhv1 of hazard3_lw is

begin
   
    process(p4opcode)
    begin
         
            if p4opcode = "0100" then 
                pc_wr<='0';
					 pr1_wr<='0';
					 pr2_wr<='0';
					 pr3_wr<='0';
					 
            else  
                pc_wr<='1';
					 pr1_wr<='1';
					 pr2_wr<='1';
					 pr3_wr<='1';
            end if;

    end process;
end architecture bhv1;
