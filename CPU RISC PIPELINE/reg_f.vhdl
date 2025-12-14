library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.Gates.all;

entity reg_f is
port(
A1, A2, A3  : in std_logic_vector(2 DOWNTO 0) ;
R1_IN :in std_logic_vector(15 DOWNTO 0);
D3 : in std_logic_vector(15 DOWNTO 0);
Clk,Reset: in  std_logic;
rf_write1: in std_logic;
rf_write2: in std_logic;
D1, D2 : out std_logic_vector(15 DOWNTO 0);
R1_OUT:out  std_logic_vector(15 DOWNTO 0));
end entity;

architecture bhv of reg_f  is

component Register16bit 
port(Clk, Reset, enable : in std_logic;
data_in : in std_logic_vector(15 downto 0);
data_out : out std_logic_vector(15 downto 0));
end component Register16bit;

component mux8to1
   port(
		S: in std_logic_vector(2 downto 0);
		D1,D2,D3,D4,D5,D6,D7: in std_logic_vector(15 downto 0);
		Y: out std_logic_vector(15 downto 0));
end component mux8to1;

component demux8
   port(S: in std_logic_vector(2 downto 0); 
	outp: out std_logic_vector(7 downto 0));
end component demux8;

signal enable_s: std_logic_vector(7 downto 0):=(others=>'0');
signal O1,O2,O3,O4,O5,O6,O7: std_logic_vector(15 downto 0):=(others=>'0');
signal enable_f: std_logic_vector(7 downto 0):=(others=>'0');




begin

enabler: demux8 port map(S=>A3, outp=>enable_s);

generate_enf: for i in 1 to 7 generate
	and1: AND_2 port map(A=>enable_s(i), B=>rf_write2, Y=>enable_f(i));
end generate;



R1 : Register16bit port map(Clk => Clk,Reset => Reset,enable =>rf_write1 ,data_in =>R1_IN , 
												data_out =>R1_OUT );
												

R2 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(1) ,data_in => D3, 
												data_out => O1);										

R3 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(2) ,data_in => D3, 
												data_out => O2);												
	
R4 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(3) ,data_in => D3, 
												data_out => O3);										
	
R5 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(4) ,data_in => D3, 
												data_out => O4);												
	
R6 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(5) ,data_in => D3, 
												data_out => O5);										
	
R7 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(6) ,data_in => D3, 
												data_out => O6);
	
R8 : Register16bit port map(Clk => Clk,Reset => Reset,enable => enable_f(7) ,data_in => D3, 
												data_out => O7);
												

											

mux1: mux8to1 port map(S=>A1,D1=>O1,D2=>O2,D3=>O3,D4=>O4,D5=>O5,D6=>O6,D7=>O7,Y=>D1);
mux2: mux8to1 port map(S=>A2,D1=>O1,D2=>O2,D3=>O3,D4=>O4,D5=>O5,D6=>O6,D7=>O7,Y=>D2);


end bhv;