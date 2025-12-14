library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity PR5 is
	port (
			---------------------------------inputs
			clk, PR5_WR,cin,zin: in std_logic;
--            reset_wr: in std_logic;
            opcode_in: in std_logic_vector(3 downto 0);
            instr_11_9_in : in std_logic_vector(2 downto 0); 
            instr_8_6_in : in std_logic_vector(2 downto 0); 
            instr_5_3_in : in std_logic_vector(2 downto 0); 
            instr_2_0_in : in std_logic_vector(2 downto 0);				
            instr_5_0_in : in std_logic_vector(5 downto 0); 
            instr_8_0_in : in std_logic_vector(8 downto 0);
				D1_output_in: in std_logic_vector(15 downto 0);
            D2_output_in: in std_logic_vector(15 downto 0);
				ALU_output_in: in std_logic_vector(15 downto 0);
				mux_output_in: in std_logic_vector(15 downto 0);	

            PC_in,sel_lines_in : in std_logic_vector(15 downto 0);
            ins_in : in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
				cout,zout: out std_logic;
            opcode_out: out std_logic_vector(3 downto 0);
            instr_11_9_out : out std_logic_vector(2 downto 0);
            instr_8_6_out : out std_logic_vector(2 downto 0); 
            instr_5_3_out : out std_logic_vector(2 downto 0); 
				instr_2_0_out : out std_logic_vector(2 downto 0);
            instr_5_0_out : out std_logic_vector(5 downto 0); 
            instr_8_0_out : out std_logic_vector(8 downto 0);
            D1_output_out: out std_logic_vector(15 downto 0);
            D2_output_out: out std_logic_vector(15 downto 0);
            ALU_output_out: out std_logic_vector(15 downto 0);
				mux_output_out: out std_logic_vector(15 downto 0);	
				
            PC_out,sel_lines_out : out std_logic_vector(15 downto 0);
            ins_out : out std_logic_vector(15 downto 0)

--            RF_WR_out: out std_logic
    );
end entity PR5;

architecture bhv5 of PR5 is
	 signal cs,zs: std_logic;
	 signal opcode_s, instr_3_0_s: std_logic_vector(3 downto 0) := "0000";
	 signal instr_5_0_s: std_logic_vector(5 downto 0) := "000000";
    signal instr_11_9_s, instr_8_6_s, instr_5_3_s, instr_2_0_s : std_logic_vector(2 downto 0) := "000";
    signal instr_8_0_s: std_logic_vector(8 downto 0) := "000000000";
    signal PC_s, ins_s, sel_lines_s,D1_output_s, D2_output_s,ALU_output_s,mux_output_s: std_logic_vector(15 downto 0) := "0000000000000000";

--    signal RF_WR_S: std_logic := '0';
begin

    opcode_out <= opcode_s;
    instr_11_9_out <= instr_11_9_s;
    instr_8_6_out <= instr_8_6_s;
    instr_5_3_out <= instr_5_3_s;
	 instr_2_0_out <= instr_2_0_s;
    instr_5_0_out <= instr_5_0_s;
    instr_8_0_out <= instr_8_0_s;
    D1_output_out <= D1_output_s;
    D2_output_out <= D2_output_s;	 
	 sel_lines_out <= sel_lines_s;
    PC_out <= PC_s;
    ins_out <= ins_s;
	 ALU_output_out <= ALU_output_s;
	 mux_output_out <= mux_output_s;
	 cout <= cs;
	 zout <= zs;	 

    edit_process: process(clk, PR5_WR) is
    begin
        if(falling_edge(clk) and PR5_WR = '1') then
            opcode_s <= opcode_in;
            instr_11_9_s <= instr_11_9_in;
            instr_8_6_s <= instr_8_6_in;
            instr_5_3_s <= instr_5_3_in;
            instr_5_0_s <= instr_5_0_in;
				instr_2_0_s <= instr_2_0_in;
            instr_8_0_s <= instr_8_0_in;
				sel_lines_s <= sel_lines_in;
            D1_output_s <= D1_output_in;
            D2_output_s <= D2_output_in;
				ALU_output_s <= ALU_output_in;
				mux_output_s <= mux_output_in;	

            PC_s <= PC_in;
            ins_s <= ins_in;
	         cs <= cin;
	         zs <= zin;				
   
		end if;
--		if (falling_edge(clk) and reset_wr = '1') then
--            MA_st_s(2) <= '0'; --DATA_MEM_WR
--            RF_WR_s <= '0';
--        end if; 
    end process edit_process;
end architecture bhv5;