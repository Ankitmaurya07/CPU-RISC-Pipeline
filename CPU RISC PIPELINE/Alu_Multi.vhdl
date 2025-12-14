library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity Alu_Multi is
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
end Alu_Multi;

architecture struct of Alu_Multi is

signal func_op: std_logic_vector(17 downto 0);


--Addition function A+B+C 


function add_abc(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0);C:in std_logic)
return std_logic_vector is
variable Sum: std_logic_vector(15 downto 0);
variable Carry: std_logic;
variable C_new: std_logic_vector(15 downto 0);
variable Z: std_logic;
begin
	
	C_new:="000000000000000"& C;
	
	Sum:=A + B + C_new;
	
	Carry:=C;
	
	for i in 1 to 16 loop
	Carry:=(A(i-1) and B(i-1)) or (Carry and (A(i-1) xor B(i-1)));
	end loop;
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor Sum(i);
	else
	Z:= Z or ('0' xor Sum(i));
	end if;
	end loop;
	
	return Sum & Carry & not Z;

end add_abc;


--A Nand B


function Not_And_AB(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0))
return std_logic_vector is

variable NotAnd_A_B: std_logic_vector(15 downto 0);
variable Z: std_logic;
variable Carry: std_logic;

begin

	NotAnd_A_B:=A Nand B;
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor NotAnd_A_B(i);
	else
	Z:= Z or ('0' xor NotAnd_A_B(i));
	end if;
	end loop;	
	
	Carry:='0';
	
	
	return NotAnd_A_B & Carry & not Z;

end Not_And_AB;


--A Nand Not B


function Not_And_A_notB(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0))
return std_logic_vector is

variable NotAnd_A_notB: std_logic_vector(15 downto 0);
variable Z: std_logic;
variable Carry: std_logic;

begin

	NotAnd_A_notB:=A Nand (not B);
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor NotAnd_A_notB(i);
	else
	Z:= Z or ('0' xor NotAnd_A_notB(i));
	end if;
	end loop;	
	
	Carry:='0';
	
	
	return NotAnd_A_notB & Carry & not Z;

end Not_And_A_notB;

--A+ not B


function Complement_Add(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0))
return std_logic_vector is

variable cpl_add:std_logic_vector (15 downto 0);
variable Z: std_logic;
variable Carry: std_logic;

begin

	cpl_add:=A+ not B;
	
	Carry:='0';
	for i in 1 to 16 loop
	Carry:=(A(i-1) and not(B(i-1))) or (Carry and (A(i-1) xor not(B(i-1))));
	end loop;
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor cpl_add(i);
	else
	Z:= Z or ('0' xor cpl_add(i));
	end if;
	end loop;
	
return cpl_add & Carry & not Z;	

end Complement_Add;

-- A + not B + C

function Complement_Add_abc(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0);C: in std_logic)
return std_logic_vector is
variable C_new: std_logic_vector(15 downto 0);
variable cpl_add:std_logic_vector (15 downto 0);
variable Z: std_logic;
variable Carry: std_logic;

begin

	C_new:="000000000000000"& C;

	cpl_add:=A+ not B+C_new;
	
	Carry:=C;
	for i in 1 to 16 loop
	Carry:=(A(i-1) and not(B(i-1))) or (Carry and (A(i-1) xor not(B(i-1))));
	end loop;
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor cpl_add(i);
	else
	Z:= Z or ('0' xor cpl_add(i));
	end if;
	end loop;
	
return cpl_add & Carry & not Z;	

end Complement_Add_abc;


--A+B


function add_ab(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0))
return std_logic_vector is

variable add: std_logic_vector (15 downto 0);
variable Z: std_logic;
variable Carry: std_logic;

begin

	add:=A+B;
	
	Carry:='0';
	
	for i in 1 to 16 loop
	Carry:=(A(i-1) and B(i-1)) or (Carry and (A(i-1) xor B(i-1)));
	end loop;
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor add(i);
	else
	Z:= Z or ('0' xor add(i));
	end if;
	end loop;
	
	return add & Carry & not Z;

end add_ab;


--Last 9 bits of A with leading 7 zeroes


function up_0_down_A(A: in std_logic_vector(15 downto 0))
return std_logic_vector is
variable Z: std_logic;
variable Ans: std_logic_vector(15 downto 0);
begin
	
	Ans:="0000000" & A(8) & A(7) & A(6) & A(5) & A(4) & A(3) & A(2) & A(1) & A(0);
	
	for i in 0 to 15 loop
	if i=0 then
	Z:='0' xor Ans(i);
	else
	Z:= Z or ('0' xor Ans(i));
	end if;
	end loop;


return Ans & '0' & not Z;

end up_0_down_A;

begin


alu : process(Op,M5,S2,A,B,C)
begin
	
	if Op="0001" and s2='0' and m5='1' then 
		func_op<=add_abc(A,B,C);
	elsif Op="0001" and s2='0' and m5='0' then
		func_op<=add_ab(A,B);
	elsif Op="0010" and s2='0' then
		func_op<=Not_And_AB(A,B);
	elsif Op="0010" and s2='1' then
		func_op<=Not_And_A_notB(A,B);
	elsif Op="0001" and s2='1' and m5='0' then
		func_op<=Complement_Add(A,B);
	elsif Op="0001" and s2='1' and m5='1' then
		func_op<=Complement_Add_abc(A,B,C);
	elsif Op="0011" then
		func_op<=up_0_down_A(A);
	elsif Op="0100" or Op="0101" then
		func_op<=add_ab(A,B);

	end if;
	
	y<=func_op(17 downto 2);
	C_flag<=func_op(1);
	Z_flag<=func_op(0);
	
end process;

end struct;