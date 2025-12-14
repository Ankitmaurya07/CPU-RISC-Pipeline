
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.Gates.all;
entity d_ff is
port(d,clock,reset,preset,enable:in std_logic;
     outp : out std_logic);
end d_ff;

architecture bhv of d_ff is

COMPONENT jk_ff
PORT(
clock : IN std_logic;
j : IN std_logic;
k : IN std_logic;
reset : IN std_logic;
preset : IN std_logic;
enable : IN std_logic;
outp : OUT std_logic);
END COMPONENT jk_ff;

signal I : std_logic;

begin
F0: INVERTER port map (A=>d,Y=>I);
F1: jk_ff port map (clock => clock,j =>d,k =>I,reset =>reset,preset => preset,
							enable => enable,outp => outp);

end bhv;