library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU is
port( 
     Reset,Clk:in std_logic;
	  aluout: out std_logic_vector(15 downto 0));
end CPU;

architecture bhv of CPU is




-----------------------------------------COMPONENTS--------------------------------------

component x2_shifter is
port(A:in std_logic_vector (15 downto 0);Y:out std_logic_vector (15 downto 0));
end component x2_shifter;

component mux_4x1_1_bit is
port(A :in std_logic; B:in std_logic; C:in std_logic; D:in std_logic; sel: in std_logic_vector(1 downto 0); Y: out std_logic); 
end component mux_4x1_1_bit;

component mux_4x1_3_bit is
port(A :in std_logic_vector(2 downto 0); B:in std_logic_vector(2 downto 0); C:in std_logic_vector(2 downto 0); D:in std_logic_vector(2 downto 0); sel: in std_logic_vector(1 downto 0); Y: out std_logic_vector(2 downto 0)); 
end component mux_4x1_3_bit;

component hazard3_lw is
    port (
        p4opcode: in std_logic_vector(3 downto 0);
		  pc_wr,pr1_wr,pr2_wr,pr3_wr: out std_logic
    );
end component hazard3_lw;

component hazard2 is
    port (
			alu_multi_out,mux_out45,P5D3,D2: in std_logic_vector(15 downto 0);
        p3oprb,p4oprb,p5oprb, p4oprc, p5oprc, p2oprb: in std_logic_vector(2 downto 0);
        p4opcode,p5opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(15 downto 0)
    );
end component hazard2;

component hazard1 is
    port (
			alu_multi_out,mux_out45,P5D3,D1: in std_logic_vector(15 downto 0);
        p3opra,p4opra,p5opra, p4oprc, p5oprc, p2opra: in std_logic_vector(2 downto 0);
        p4opcode,p5opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(15 downto 0)
    );
end component hazard1;

component comparator is
    port (
        d1, d2: in std_logic_vector(15 downto 0);
        opcode: in std_logic_vector(3 downto 0);
        output: out std_logic_vector(2 downto 0)
    );
end component comparator;

component Adder is 
    port(
        A : in std_logic_vector(15 downto 0);
        B : in std_logic_vector(15 downto 0);
        Y : out std_logic_vector(15 downto 0)
    );
end component adder;

component Z is
	port (
			clk, Z_in, wr: in std_logic;
			Z_out: out std_logic);
end component Z;

component C is
	port (
			clk, C_in, wr: in std_logic;
			C_out: out std_logic);
end component C;

component Alu_Multi is
port (
A: in std_logic_vector(15 downto 0);
B: in std_logic_vector(15 downto 0);
Op: in std_logic_vector(3 downto 0);
C: in std_logic;
m5:in std_logic;
s2:in std_logic;
y: out std_logic_vector(15 downto 0);
C_flag:out std_logic;
Z_flag:out std_logic);
end component Alu_Multi;

component comparator_4 is
    port (
            d1,d2,d3,d4: in std_logic_vector(3 downto 0);
            output: out std_logic);
end component comparator_4;

component decoder is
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
end component decoder;

component Controller is 
port(ins: in std_logic_vector(15 downto 0);sel:out std_logic_vector(15 downto 0));
end component Controller;

component SE6 is
   port(ip: in std_logic_vector(5 downto 0);
		  op: out std_logic_vector(15 downto 0));
end component;

component SE9 is
   port(ip: in std_logic_vector(8 downto 0);
			op: out std_logic_vector(15 downto 0));
end component;

component reg_f is
port(
A1, A2, A3  : in std_logic_vector(2 DOWNTO 0) ;
R1_IN :in std_logic_vector(15 DOWNTO 0);
D3 : in std_logic_vector(15 DOWNTO 0);
Clk,Reset: in  std_logic;
rf_write1: in std_logic;
rf_write2: in std_logic;
D1, D2 : out std_logic_vector(15 DOWNTO 0);
R1_OUT:out  std_logic_vector(15 DOWNTO 0));
end component;

component mux_2x1_2_bit is
port(A :in std_logic_vector(1 downto 0); B:in std_logic_vector(1 downto 0); sel: in std_logic; Y: out std_logic_vector(1 downto 0)); 
end component mux_2x1_2_bit;

component mux_2x1_16_bit is
port(A :in std_logic_vector(15 downto 0); B:in std_logic_vector(15 downto 0); sel: in std_logic; Y: out std_logic_vector(15 downto 0)); 
end component mux_2x1_16_bit;

component mux_4x1_16_bit is
port(A :in std_logic_vector(15 downto 0); B:in std_logic_vector(15 downto 0); C:in std_logic_vector(15 downto 0); D:in std_logic_vector(15 downto 0); sel: in std_logic_vector(1 downto 0); Y: out std_logic_vector(15 downto 0)); 
end component mux_4x1_16_bit;

component PR1 is
	port (
			clk, PR1_WR: in std_logic;
			sel_lines, pc, ins: in std_logic_vector(15 downto 0);
			sel_lineso, pco, inso: out std_logic_vector(15 downto 0));
end component PR1;

component PR2 is
	port (
			---------------------------------inputs
			clk, PR2_WR: in std_logic;
--            reset_wr: in std_logic;
            opcode_in: in std_logic_vector(3 downto 0);
            instr_11_9_in : in std_logic_vector(2 downto 0); 
            instr_8_6_in : in std_logic_vector(2 downto 0); 
            instr_5_3_in : in std_logic_vector(2 downto 0); 
            instr_2_0_in : in std_logic_vector(2 downto 0);				
            instr_5_0_in : in std_logic_vector(5 downto 0); 
            instr_8_0_in : in std_logic_vector(8 downto 0); 

            PC_in,sel_lines_in : in std_logic_vector(15 downto 0);
            ins_in : in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
            opcode_out: out std_logic_vector(3 downto 0);
            instr_11_9_out : out std_logic_vector(2 downto 0);
            instr_8_6_out : out std_logic_vector(2 downto 0); 
            instr_5_3_out : out std_logic_vector(2 downto 0); 
				instr_2_0_out : out std_logic_vector(2 downto 0);
            instr_5_0_out : out std_logic_vector(5 downto 0); 
            instr_8_0_out : out std_logic_vector(8 downto 0); 
				
            PC_out,sel_lines_out : out std_logic_vector(15 downto 0);
            ins_out : out std_logic_vector(15 downto 0)

--            RF_WR_out: out std_logic
    );
end component PR2;

component PR3 is
	port (
			---------------------------------inputs
			clk, PR3_WR: in std_logic;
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

            PC_in,sel_lines_in : in std_logic_vector(15 downto 0);
            ins_in : in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
            opcode_out: out std_logic_vector(3 downto 0);
            instr_11_9_out : out std_logic_vector(2 downto 0);
            instr_8_6_out : out std_logic_vector(2 downto 0); 
            instr_5_3_out : out std_logic_vector(2 downto 0); 
				instr_2_0_out : out std_logic_vector(2 downto 0);
            instr_5_0_out : out std_logic_vector(5 downto 0); 
            instr_8_0_out : out std_logic_vector(8 downto 0);
            D1_output_out: out std_logic_vector(15 downto 0);
            D2_output_out: out std_logic_vector(15 downto 0);				
				
            PC_out,sel_lines_out : out std_logic_vector(15 downto 0);
            ins_out : out std_logic_vector(15 downto 0)

--            RF_WR_out: out std_logic
    );
end component PR3;

component PR4 is
	port (
			---------------------------------inputs
			clk, PR4_WR,cin,zin: in std_logic;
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
				
            PC_out,sel_lines_out : out std_logic_vector(15 downto 0);
            ins_out : out std_logic_vector(15 downto 0)

--            RF_WR_out: out std_logic
    );
end component PR4;

component PR5 is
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
end component PR5;

component ins_memory is 
	port(
		 Reset : in std_logic; -- clear.
		 Clk : in std_logic; -- clock.
		 mem_read: in std_logic;
		 mem_write: in std_logic;
		 mem_a   : in std_logic_vector(15 DOWNTO 0);
		 mem_out   : out std_logic_vector(15 downto 0);
		 mem_d : in std_logic_vector(15 DOWNTO 0)); -- output
end component ins_memory;

component data_memory is 
	port(
		 Reset : in std_logic; -- clear.
		 Clk : in std_logic; -- clock.
		 mem_read: in std_logic;
		 mem_write: in std_logic;
		 mem_a   : in std_logic_vector(15 DOWNTO 0);
		 mem_out   : out std_logic_vector(15 downto 0);
		 mem_d : in std_logic_vector(15 DOWNTO 0)); -- output
end component data_memory;

-------------------------------------------------------------------------------------------------------------
SIGNAL a02,p5_d3,d11,d111,d1111,d11111,d22,d222,d2222,d22222,R1_IN1,R1_OUT1 :std_logic_vector(15 downto 0);
signal op1,op2,a0,p4,y11,y33,y44,y22,a01,d_mem_out,alu2_1,ls1,ls2,alu2_2,alu2_out,alu3_out:std_logic_vector(15 downto 0);
signal ins11,sel_lines1,sel_lineso1,pco1,inso1,pco2,inso2,pco3,inso3,pco4,inso4,pco5,inso5:STD_LOGIC_VECTOR(15 DOWNTO 0);
signal sel_lineso2,sel_lineso3,sel_lineso4,sel_lineso5 :std_logic_vector(15 downto 0);
signal opcode1,opcode2,opcode3,opcode4,opcode5:std_logic_vector(3 downto 0);
signal a33,k1,ins11_9_1,ins8_6_1,ins5_3_1,ins2_0_1:std_logic_vector(2 downto 0);
signal ins11_9,ins8_6,ins5_3,ins2_0:std_logic_vector(2 downto 0);
 signal ins11_9_3,ins8_6_3,ins5_3_3,ins2_0_3:std_logic_vector(2 downto 0);
 signal ins11_9_4,ins8_6_4,ins5_3_4,ins2_0_4:std_logic_vector(2 downto 0);
 signal ins11_9_5,ins8_6_5,ins5_3_5,ins2_0_5:std_logic_vector(2 downto 0);
signal rf_write22,c2,c1,c3,z1,z2,z3,data_memory_write,cp5,zp5,mux_in1,t : std_logic;
signal pwr1,pwr2,pwr3,pwr0 :std_logic;
signal ins5_0,ins5_0_1,ins5_0_3,ins5_0_4,ins5_0_5:std_logic_vector(5 downto 0);
signal ins8_0,ins8_0_1,ins8_0_3,ins8_0_4,ins8_0_5:std_logic_vector(8 downto 0);
signal mux_out1,mux_out11:std_logic_vector(1 downto 0);



begin

i1:ins_memory PORT MAP(Reset=>'0',Clk=>Clk  ,mem_read=>'1',mem_write=>'0',mem_a=>R1_OUT1,mem_out=>ins11,mem_d=>"0000000000000000");--r1_out1-r1_out and ins1-ins_memory out-16 bit

i2:controller port map  (ins=>ins11,sel=>sel_lines1);--sel_lines1 controoler out 16 bit

i3:PR1 port map (clk=>Clk, PR1_WR=>pwr1,
			sel_lines=>sel_lines1, pc=>R1_OUT1, ins=>ins11,
			sel_lineso=>sel_lineso1, pco=>pco1, inso=>inso1);--sel_lineso1,pco=>pco1,inso 16 bit

i4:decoder port map( ins_in=>inso1,  opcode_out=>opcode1,
            instr_11_9_out=>ins11_9, --: out std_logic_vector(2 downto 0);
            instr_8_6_out=>ins8_6, --: out std_logic_vector(2 downto 0); 
            instr_5_3_out=>ins5_3,-- out std_logic_vector(2 downto 0); 
				instr_2_0_out=>ins2_0, --: out std_logic_vector(2 downto 0);
            instr_5_0_out =>ins5_0,-- out std_logic_vector(5 downto 0); 
            instr_8_0_out =>ins8_0--: out std_logic_vector(8 downto 0)
				);

i5:PR2 port map (clk=>Clk, PR2_WR=>pwr2,--: in std_logic;
--            reset_wr: in std_logic;
            opcode_in=>opcode1,-- in std_logic_vector(3 downto 0);
            instr_11_9_in=>ins11_9, --:input hai but  out std_logic_vector(2 downto 0);
            instr_8_6_in=>ins8_6, --: out std_logic_vector(2 downto 0); 
            instr_5_3_in=>ins5_3,-- out std_logic_vector(2 downto 0); 
				instr_2_0_in=>ins2_0, --: out std_logic_vector(2 downto 0);
            instr_5_0_in =>ins5_0,-- out std_logic_vector(5 downto 0); 
            instr_8_0_in =>ins8_0,--: out std_logic_vector(8 downto 0) 

            PC_in=>pco1,sel_lines_in=>sel_lineso1,-- : in std_logic_vector(15 downto 0);
            ins_in =>inso1,--: in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
            opcode_out=>opcode2,-- out std_logic_vector(3 downto 0);
            instr_11_9_out =>ins11_9_1,-- out std_logic_vector(2 downto 0);
            instr_8_6_out=>ins8_6_1,-- : out std_logic_vector(2 downto 0); 
            instr_5_3_out=>ins5_3_1,-- : out std_logic_vector(2 downto 0); 
				instr_2_0_out=>ins2_0_1,-- : out std_logic_vector(2 downto 0);
            instr_5_0_out =>ins5_0_1,--: out std_logic_vector(5 downto 0); 
            instr_8_0_out =>ins8_0_1,--: out std_logic_vector(8 downto 0); 
				
            PC_out=>pco2,sel_lines_out =>sel_lineso2,--: out std_logic_vector(15 downto 0);
            ins_out=>inso2-- : out std_logic_vector(15 downto 0)
				);

i6:reg_f port map (A1=>ins11_9_1, A2=>ins8_6_1, A3 =>a33,-- : in std_logic_vector(2 DOWNTO 0) ;
R1_IN =>R1_IN1,--:in std_logic_vector(15 DOWNTO 0);
D3 =>p5_d3,-- in std_logic_vector(15 DOWNTO 0);
Clk=>Clk,Reset=>Reset,--: in  std_logic;
rf_write1=>pwr0,--: in std_logic;
rf_write2=>rf_write22,--: in std_logic;
D1=>d11, D2=>d22,-- : out std_logic_vector(15 DOWNTO 0);
R1_OUT=>R1_OUT1--:out  std_logic_vector(15 DOWNTO 0));
);


i7:PR3 port map (clk=>Clk, PR3_WR=>pwr3,--: in std_logic;
--            reset_wr: in std_logic;
            opcode_in=>opcode2,--: in std_logic_vector(3 downto 0);
            instr_11_9_in=>ins11_9_1,-- : in std_logic_vector(2 downto 0); 
            instr_8_6_in=>ins8_6_1,-- : in std_logic_vector(2 downto 0); 
            instr_5_3_in =>ins5_3_1,-- in std_logic_vector(2 downto 0); 
            instr_2_0_in=>ins2_0_1,--  : in std_logic_vector(2 downto 0);				
            instr_5_0_in=>ins5_0_1,-- : in std_logic_vector(5 downto 0); 
            instr_8_0_in=>ins8_0_1,-- : in std_logic_vector(8 downto 0);
				D1_output_in=>d11,--: in std_logic_vector(15 downto 0);
            D2_output_in=>d22,--: in std_logic_vector(15 downto 0); 

            PC_in=>pco2,sel_lines_in=>sel_lineso2,-- : in std_logic_vector(15 downto 0);
            ins_in=>inso2,-- : in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
            opcode_out=>opcode3,--: out std_logic_vector(3 downto 0);
            instr_11_9_out=>ins11_9_3,-- : out std_logic_vector(2 downto 0);
            instr_8_6_out=>ins8_6_3,-- : out std_logic_vector(2 downto 0); 
            instr_5_3_out=>ins5_3_3,-- : out std_logic_vector(2 downto 0); 
				instr_2_0_out=>ins2_0_3,-- : out std_logic_vector(2 downto 0);
            instr_5_0_out=>ins5_0_3,-- : out std_logic_vector(5 downto 0); 
            instr_8_0_out=>ins8_0_3,-- : out std_logic_vector(8 downto 0);
            D1_output_out=>d111,--: out std_logic_vector(15 downto 0);
            D2_output_out=>d222,--: out std_logic_vector(15 downto 0);				
				
            PC_out=>pco3,sel_lines_out=>sel_lineso3,-- : out std_logic_vector(15 downto 0);
            ins_out =>inso3--: out std_logic_vector(15 downto 0)
             );


i8: hazard1 
    port map (
        alu_multi_out => a0,
        mux_out45 => p4,
        P5D3 => p5_d3,
        D1 => d111,
        p3opra => ins11_9_3,
        p4opra => ins11_9_4,
        p5opra => ins11_9_5,
        p4oprc => ins5_3_4,
        p5oprc => ins5_3_5,
        p2opra => ins11_9_1,
        p4opcode => opcode4,
        p5opcode => opcode5,
        output => y11
    );

i9:hazard2 port map(alu_multi_out=>a0,mux_out45=>p4,P5D3=>p5_d3,D2=>d222,
        p3oprb=>ins8_6_3,p4oprb=>ins8_6_4,p5oprb=>ins8_6_5, p4oprc=>ins5_3_4, p5oprc=>ins5_3_5, p2oprb=>ins8_6_1,
        p4opcode=>opcode4,p5opcode=>opcode5,
        output=>y22
    );

i95:hazard3_lw port map (
        p4opcode=>opcode4,
		  pc_wr=>pwr0,pr1_wr=>pwr1,pr2_wr=>pwr2,pr3_wr=>pwr3
    );


i10:SE6 port map (ip=>ins5_0_3,--: in std_logic_vector(5 downto 0);
		  op=>op1--: out std_logic_vector(15 downto 0));
		  );
		  
i11:SE9 port map (ip=>ins8_0_3,--: in std_logic_vector(5 downto 0);
		  op=>op2--: out std_logic_vector(15 downto 0));
		  );		  
		  

i12:mux_4x1_16_bit port map (A=>y11,--:in std_logic_vector(15 downto 0); 
 B=>op1, C=>pco3,D=>op2,--:in std_logic_vector(15 downto 0);
 sel(0)=>sel_lineso3(1),sel(1)=>sel_lineso3(0), Y=>y33--: out std_logic_vector(15 downto 0)); 
);


i13:mux_4x1_16_bit port map(A=>y22,--:in std_logic_vector(15 downto 0); 
 B=>op1, C=>"1111111111111111",D=>"0000000000000000",--:in std_logic_vector(15 downto 0);
 sel(0)=>sel_lineso3(3),sel(1)=>sel_lineso3(2), Y=>y44--: out std_logic_vector(15 downto 0)); 
);

i14:Alu_Multi port map (
A=>y33,--: in std_logic_vector(15 downto 0);
B=>y44,--: in std_logic_vector(15 downto 0);
Op=>opcode3,--: in std_logic_vector(3 downto 0);
C=>c1,--: in std_logic;
m5=>sel_lineso3(4),--:in std_logic;
s2=>sel_lineso3(2),--:in std_logic;
y=>a0,--: out std_logic_vector(15 downto 0);
C_flag=>c2,--:out std_logic;
Z_flag=>z1--:out std_logic);
);

i15:PR4 port map(clk=>Clk, PR4_WR=>'1',cin=>c2,zin=>z1,--: in std_logic;
--            reset_wr: in std_logic;
            opcode_in=>opcode3,--: in std_logic_vector(3 downto 0);
            instr_11_9_in=>ins11_9_3,-- : in std_logic_vector(2 downto 0); 
            instr_8_6_in=>ins8_6_3,-- : in std_logic_vector(2 downto 0); 
            instr_5_3_in =>ins5_3_3,--: in std_logic_vector(2 downto 0); 
            instr_2_0_in =>ins2_0_3,--: in std_logic_vector(2 downto 0);				
            instr_5_0_in=>ins5_0_3,-- : in std_logic_vector(5 downto 0); 
            instr_8_0_in =>ins8_0_3,--: in std_logic_vector(8 downto 0);
				D1_output_in=>d111,--: in std_logic_vector(15 downto 0);
            D2_output_in=>d222,--: in std_logic_vector(15 downto 0);
				ALU_output_in=>a0,--: in std_logic_vector(15 downto 0);	

            PC_in=>pco3,sel_lines_in=>sel_lineso3,-- : in std_logic_vector(15 downto 0);
            ins_in =>inso3,--: in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
				cout=>c1,zout=>z2,--: out std_logic;
            opcode_out=>opcode4,--: out std_logic_vector(3 downto 0);
            instr_11_9_out=>ins11_9_4,-- : out std_logic_vector(2 downto 0);
            instr_8_6_out=>ins8_6_4,-- : out std_logic_vector(2 downto 0); 
            instr_5_3_out=>ins5_3_4,-- : out std_logic_vector(2 downto 0); 
				instr_2_0_out=>ins2_0_4,-- : out std_logic_vector(2 downto 0);
            instr_5_0_out=>ins5_0_4,-- : out std_logic_vector(5 downto 0); 
            instr_8_0_out=>ins8_0_4,-- : out std_logic_vector(8 downto 0);
            D1_output_out=>d1111,--: out std_logic_vector(15 downto 0);
            D2_output_out=>d2222,--: out std_logic_vector(15 downto 0);
            ALU_output_out=>a01,--: out std_logic_vector(15 downto 0);				
				
            PC_out=>pco4,sel_lines_out=>sel_lineso4,-- : out std_logic_vector(15 downto 0);
            ins_out=>inso4-- : out std_logic_vector(15 downto 0)
            );
				
data_memory_write<= (not opcode4(3)) and opcode4(2) and (not opcode4(1)) and opcode4(0);--signal of 1 bit 				
				
i16:data_memory port map(Reset=>Reset,-- : in std_logic; -- clear.
		 Clk=>Clk,-- : in std_logic; -- clock.
		 mem_read=>'1',--: in std_logic;
		 mem_write=>data_memory_write,--: in std_logic;
		 mem_a=>a01,--   : in std_logic_vector(15 DOWNTO 0);
		 mem_out=>d_mem_out,--   : out std_logic_vector(15 downto 0);
		 mem_d =>d1111--: in std_logic_vector(15 DOWNTO 0));				
       );

i17:mux_2x1_16_bit port map(A=>d_mem_out,-- :in std_logic_vector(15 downto 0); 
B=>a01,--:in std_logic_vector(15 downto 0);
 sel=>sel_lineso4(11),--: in std_logic; 
 Y=>p4--: out std_logic_vector(15 downto 0)); 
);


i18:PR5 port map (
			---------------------------------inputs
			clk=>Clk, PR5_WR=>'1',cin=>c1,zin=>z2,--: in std_logic;
--            reset_wr: in std_logic;
            opcode_in=>opcode4,--: in std_logic_vector(3 downto 0);
            instr_11_9_in=>ins11_9_4,-- : in std_logic_vector(2 downto 0); 
            instr_8_6_in =>ins8_6_4,--: in std_logic_vector(2 downto 0); 
            instr_5_3_in=>ins5_3_4,-- : in std_logic_vector(2 downto 0); 
            instr_2_0_in=>ins2_0_4,-- : in std_logic_vector(2 downto 0);				
            instr_5_0_in=>ins5_0_4,-- : in std_logic_vector(5 downto 0); 
            instr_8_0_in=>ins8_0_4,-- : in std_logic_vector(8 downto 0);
				D1_output_in=>d1111,-- in std_logic_vector(15 downto 0);
            D2_output_in=>d2222,--: in std_logic_vector(15 downto 0);
				ALU_output_in=>a01,--,--: in std_logic_vector(15 downto 0);
				mux_output_in=>p4,--: in std_logic_vector(15 downto 0);	

            PC_in=>pco4,sel_lines_in=>sel_lineso4,-- : in std_logic_vector(15 downto 0);
            ins_in =>inso4,--: in std_logic_vector(15 downto 0);

--            RF_WR_in: in std_logic;
            ---------------------------------outputs
				cout=>c3,zout=>z3,--: out std_logic;
            opcode_out=>opcode5,--: out std_logic_vector(3 downto 0);
            instr_11_9_out=>ins11_9_5,-- : out std_logic_vector(2 downto 0);
            instr_8_6_out =>ins8_6_5,--: out std_logic_vector(2 downto 0); 
            instr_5_3_out=>ins5_3_5,-- : out std_logic_vector(2 downto 0); 
				instr_2_0_out=>ins2_0_5,-- : out std_logic_vector(2 downto 0);
            instr_5_0_out =>ins5_0_5,--: out std_logic_vector(5 downto 0); 
            instr_8_0_out =>ins8_0_5,--: out std_logic_vector(8 downto 0);
            D1_output_out=>d11111,--: out std_logic_vector(15 downto 0);
            D2_output_out=>d22222,-- out std_logic_vector(15 downto 0);
            ALU_output_out=>a02,-- out std_logic_vector(15 downto 0);
				mux_output_out=>p5_d3,-- out std_logic_vector(15 downto 0);	
				
            PC_out=>pco5,sel_lines_out=>sel_lineso5,-- : out std_logic_vector(15 downto 0);
            ins_out=>inso5-- : out std_logic_vector(15 downto 0)
            );
				
i19:C port map  ( clk=>Clk, C_in=>c3, wr=>'1',--: in std_logic;
			C_out=>cp5--: out std_logic);			
       );
		 
		 
i20 :Z port map (clk=>Clk, Z_in=>z3, wr=>'1',--: in std_logic;
			Z_out=>zp5--: out std_logic);		 
		 );
		 
		 
i21:mux_4x1_3_bit port map (A=>ins8_6_5,-- :in std_logic_vector(2 downto 0);
 B=>ins11_9_5,--:in std_logic_vector(2 downto 0); 
 C=>ins2_0_5,--:in std_logic_vector(2 downto 0); 
D=>ins2_0_5,--:in std_logic_vector(2 downto 0);
sel(0)=>sel_lineso5(13),sel(1)=>sel_lineso5(12),--: in std_logic_vector(1 downto 0);
 Y=>a33--: out std_logic_vector(2 downto 0)); 		 
);



i22:mux_4x1_1_bit port map (A=>'1',-- :in std_logic; 
B=>zp5,--:in std_logic;
 C=>cp5,--:in std_logic;
 D=>'0',--:in std_logic; 
 sel(0)=>sel_lineso5(15),sel(1)=>sel_lineso5(14),--: in std_logic_vector(1 downto 0); 
 Y=>rf_write22--: out std_logic); 		 
);

i23: comparator port map (
        d1=>d111, d2=>d222,--: in std_logic_vector(15 downto 0);
        opcode=>opcode3,--: in std_logic_vector(3 downto 0);
        output=>k1--: out std_logic_vector(2 downto 0)
    );
		 
i24:mux_2x1_16_bit port map(A=>pco3,-- :in std_logic_vector(15 downto 0); 
B=>d111,--:in std_logic_vector(15 downto 0);
 sel=>k1(2),--: in std_logic; 
 Y=>alu2_1--: out std_logic_vector(15 downto 0)); 		 
);

i25:mux_2x1_16_bit port map (A=>op1,-- :in std_logic_vector(15 downto 0); 
B=>op2,--:in std_logic_vector(15 downto 0);
 sel=>k1(1),--: in std_logic; 
 Y=>ls1--: out std_logic_vector(15 downto 0)); 		 
);		 
		 

i26:x2_shifter port map(A=>ls1,--:in std_logic_vector (15 downto 0);
Y=>ls2--:out std_logic_vector (15 downto 0));
);



i27:mux_2x1_16_bit port map (A=>ls2,-- :in std_logic_vector(15 downto 0); 
B=>"1111111111111111",--:in std_logic_vector(15 downto 0);
 sel=>k1(0),--: in std_logic; 
 Y=>alu2_2--: out std_logic_vector(15 downto 0)); 		 
);		 		 
		 
i28:Adder port map (
        A=>alu2_1,-- : in std_logic_vector(15 downto 0);
        B=>alu2_2,-- : in std_logic_vector(15 downto 0);
        Y=>alu2_out-- : out std_logic_vector(15 downto 0)
    );
	 



mux_in1<= not (opcode4(0) xor opcode4(1));--1 bit signal

i29:mux_2x1_2_bit port map (A=>"10",-- :in std_logic_vector(1 downto 0); 
B=>"11",--:in std_logic_vector(1 downto 0); 
sel=>mux_in1,-- in std_logic;
 Y=>mux_out1--: out std_logic_vector(1 downto 0)); 
);		 
		 
		 
i30:comparator_4 port map (d1=>opcode2,d2=>opcode3,d3=>opcode4,d4=>opcode5,--: in std_logic_vector(3 downto 0);
            output=>t--: out std_logic);
);		 
		 
i31:mux_2x1_2_bit  port map (A=>sel_lines1(10 downto 9),-- :in std_logic_vector(1 downto 0); 
B=>mux_out1,--:in std_logic_vector(1 downto 0); 
sel=>t,-- in std_logic;
 Y=>mux_out11--: out std_logic_vector(1 downto 0)); 
);


i32:Adder port map (
        A=>"1111111111111111",-- : in std_logic_vector(15 downto 0);
        B=>R1_OUT1,-- : in std_logic_vector(15 downto 0);
        Y=>alu3_out-- : out std_logic_vector(15 downto 0)
    );		 
		 
i33:mux_4x1_16_bit  port map(A=>alu3_out ,--:in std_logic_vector(15 downto 0);
 B=>R1_OUT1,--:in std_logic_vector(15 downto 0); 
 C=>D222,--:in std_logic_vector(15 downto 0); 
D=>alu2_out,--:in std_logic_vector(15 downto 0); 
sel=>mux_out11,--,sel: in std_logic_vector(1 downto 0); 
Y=>R1_IN1--: out std_logic_vector(15 downto 0)); 		 
);		 
		 
aluout<=ins11;		 
		 
		 
		 

end bhv;