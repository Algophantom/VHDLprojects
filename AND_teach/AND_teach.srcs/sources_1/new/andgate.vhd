library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity andgate is
    Port ( a,b : in STD_LOGIC_VECTOR(3 downto 0);
           c : out STD_LOGIC_VECTOR(3 downto 0));
end andgate;

architecture Behavioral of andgate is

begin

c <= a and B;

end Behavioral;
