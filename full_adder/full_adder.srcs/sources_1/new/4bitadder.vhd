
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity fourbitadder is
    Port ( a,b : in STD_LOGIC_VECTOR (3 downto 0);
            cin : in std_logic;
           outp : out STD_LOGIC_VECTOR (3 downto 0);
           cout : out std_logic);
end fourbitadder;

architecture Behavioral of fourbitadder is
component fulladder 
    port(   a,b,cin : in STD_LOGIC;
           outp,cout : out STD_LOGIC);
end component;

signal c: std_logic_vector(4 downto 0);

begin
    c(0) <= cin;
    FA0: fulladder port map(a=>a(0),b=>b(0),cin=>c(0),outp=>outp(0),cout=>c(1));
    FA1: fulladder port map(a=>a(1),b=>b(1),cin=>c(1),outp=>outp(1),cout=>c(2));
    FA2: fulladder port map(a=>a(2),b=>b(2),cin=>c(2),outp=>outp(2),cout=>c(3));
    FA3: fulladder port map(a=>a(3),b=>b(3),cin=>c(3),outp=>outp(3),cout=>c(4));
    
    cout <= c(4);

end Behavioral;
