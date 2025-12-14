library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity decoder is
	port (
			---------------------------------inputs
            ins_in : in std_logic_vector(15 downto 0);

            opcode_out: out std_logic_vector(3 downto 0);
            instr_11_9_out : out std_logic_vector(2 downto 0);
            instr_8_6_out : out std_logic_vector(2 downto 0); 
            instr_5_3_out : out std_logic_vector(2 downto 0); 
				instr_2_0_out : out std_logic_vector(2 downto 0);
            instr_5_0_out : out std_logic_vector(5 downto 0); 
            instr_8_0_out : out std_logic_vector(8 downto 0));
end entity decoder;

architecture bhv2 of decoder is

begin

instr_11_9_out<=ins_in(11) & ins_in(10) & ins_in(9);
instr_8_6_out<=ins_in(8) & ins_in(7) & ins_in(6);
instr_5_3_out<=ins_in(5) & ins_in(4) & ins_in(3);
instr_2_0_out<=ins_in(2) & ins_in(1) & ins_in(0);
opcode_out<=ins_in(15) & ins_in(14) & ins_in(13) & ins_in(12);

instr_5_0_out<=ins_in(5) & ins_in(4) & ins_in(3) & ins_in(2) & ins_in(1) & ins_in(0);
instr_8_0_out<=ins_in(8) & ins_in(7) & ins_in(6) & ins_in(5) & ins_in(4) & ins_in(3) & ins_in(2) & ins_in(1) & ins_in(0);

end bhv2;