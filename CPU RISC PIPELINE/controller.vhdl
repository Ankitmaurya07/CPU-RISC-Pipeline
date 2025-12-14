library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Controller is 
port(ins: in std_logic_vector(15 downto 0);sel:out std_logic_vector(15 downto 0));
end entity Controller;

architecture struct of Controller is

signal ada:std_logic_vector(15 downto 0):="0010100000000000";
signal adc:std_logic_vector(15 downto 0):="0110100000000000";
signal adz:std_logic_vector(15 downto 0):="1010100000000000";
signal awc:std_logic_vector(15 downto 0):="0010100000010000";
signal aca:std_logic_vector(15 downto 0):="0010100000000000";
signal acc:std_logic_vector(15 downto 0):="0110100000000000";
signal acz:std_logic_vector(15 downto 0):="1010100000000000";
signal acw:std_logic_vector(15 downto 0):="0010100000010000";
signal adi:std_logic_vector(15 downto 0):="0000100000001000";
signal ndu:std_logic_vector(15 downto 0):="0010100000000000";
signal ndc:std_logic_vector(15 downto 0):="0110100000000000";
signal ndz:std_logic_vector(15 downto 0):="1010100000000000";
signal ncu:std_logic_vector(15 downto 0):="0010100000000000";
signal ncc:std_logic_vector(15 downto 0):="0110100000000000";
signal ncz:std_logic_vector(15 downto 0):="1010100000000000";
signal lli:std_logic_vector(15 downto 0):="0001100000001111";
signal lw:std_logic_vector(15 downto 0):= "0001000000000010";
signal sw:std_logic_vector(15 downto 0):= "1111100000000010";
signal beq:std_logic_vector(15 downto 0):="1111110000000000";
signal blt:std_logic_vector(15 downto 0):="1111110000000000";
signal ble:std_logic_vector(15 downto 0):="1111110000000000";
signal jal:std_logic_vector(15 downto 0):="0001110000000101";
signal jlr:std_logic_vector(15 downto 0):="0001110000000101";
signal jri:std_logic_vector(15 downto 0):="1100010000000000";


begin	
	process(ins)
	begin
	if ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='0' and ins(1)='0' and ins(0)='0' then
		sel<=ada;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='0' and ins(1)='1' and ins(0)='0' then 
		sel<=adc;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='0' and ins(1)='0' and ins(0)='1' then 
		sel<=adz;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='0' and ins(1)='1' and ins(0)='1' then 
		sel<=awc;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='1' and ins(1)='0' and ins(0)='0' then 
		sel<=aca;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='1' and ins(1)='1' and ins(0)='0' then 
		sel<=acc;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='1' and ins(1)='0' and ins(0)='1' then 
		sel<=acz;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='1' and ins(2)='1' and ins(1)='1' and ins(0)='1' then 
		sel<=acw;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='0' and ins(12)='0' then 
		sel<=adi;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='0' and ins(1)='0' and ins(0)='0' then 
		sel<=ndu;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='0' and ins(1)='1' and ins(0)='0' then 
		sel<=ndc;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='0' and ins(1)='0' and ins(0)='1' then 
		sel<=ndz;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='1' and ins(1)='0' and ins(0)='0' then 
		sel<=ncu;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='1' and ins(1)='1' and ins(0)='0' then 
		sel<=ncc;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='0' and ins(2)='1' and ins(1)='0' and ins(0)='1' then 
		sel<=ncz;
	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='1' then 
		sel<=lli;
	elsif ins(15)='0' and ins(14)='1' and ins(13)='0' and ins(12)='0' then 
		sel<=lw;
--	elsif ins(15)='0' and ins(14)='0' and ins(13)='1' and ins(12)='1' then 
--		sel<=lli;
	elsif ins(15)='0' and ins(14)='1' and ins(13)='0' and ins(12)='1' then 
		sel<=sw;
	elsif ins(15)='1' and ins(14)='0' and ins(13)='0' and ins(12)='0' then 
		sel<=beq;
	elsif ins(15)='1' and ins(14)='0' and ins(13)='0' and ins(12)='1' then 
		sel<=blt;
	elsif ins(15)='1' and ins(14)='0' and ins(13)='1' and ins(12)='0' then 
		sel<=ble;
	elsif ins(15)='1' and ins(14)='1' and ins(13)='0' and ins(12)='0' then 
		sel<=jal;
	elsif ins(15)='1' and ins(14)='1' and ins(13)='0' and ins(12)='1' then 
		sel<=jlr;
	elsif ins(15)='1' and ins(14)='1' and ins(13)='1' and ins(12)='1' then 
		sel<=jri;
	end if;
	end process;
end struct;