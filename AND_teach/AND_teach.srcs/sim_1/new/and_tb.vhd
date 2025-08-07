library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity and_tb is

end and_tb;

architecture Behavioral of and_tb is
signal a_tb, b_tb, c_tb: STD_LOGIC_VECTOR(3 downto 0);

component andgate 
    port (
        a : in STD_LOGIC_VECTOR(3 downto 0);
        b : in STD_LOGIC_VECTOR(3 downto 0);
        c : out STD_LOGIC_VECTOR(3 downto 0)
       );
end component;
      
begin

uut: andgate port map(a => a_tb, b=> b_tb, c =>c_tb);
    process
        begin
            a_tb<="1101"; b_tb<="1000";
            wait for 10 ns;
            
            a_tb<="1000";b_tb<="0000";
            wait for 10 ns;
         
         wait;
        
    end process;
end Behavioral;
