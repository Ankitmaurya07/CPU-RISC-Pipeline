library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Adder is 
    port(
        A : in std_logic_vector(15 downto 0);
        B : in std_logic_vector(15 downto 0);
        Y : out std_logic_vector(15 downto 0)
    );
end entity adder;

architecture struct of Adder is
    function add_ab(A: in std_logic_vector(15 downto 0); B: in std_logic_vector(15 downto 0)) return std_logic_vector is
        variable sum : unsigned(15 downto 0);
    begin
        sum := unsigned(A) + unsigned(B); -- Perform addition using unsigned type
        return std_logic_vector(sum);     -- Convert result back to std_logic_vector
    end add_ab;

begin
    process(A, B)
    begin
        Y <= add_ab(A, B);  -- Call the function to perform addition
    end process;
end struct;