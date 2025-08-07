library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity fulladder is
    Port ( a,b,cin : in STD_LOGIC;
           outp,cout : out STD_LOGIC);
end fulladder;

architecture Behavioral of fulladder is


begin
outp<=a xor b xor cin;
cout<= ((a and b) or (cin and(a xor b)));

end Behavioral;
