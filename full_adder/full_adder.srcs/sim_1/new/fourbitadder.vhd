library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity fourbitadder_tb is
end fourbitadder_tb;

architecture Behavioral of fourbitadder_tb is
signal a_tb, b_tb, outp_tb : std_logic_vector(3 downto 0);
signal cin_tb, cout_tb: std_logic;

component fourbitadder 
        port ( a,b : in STD_LOGIC_VECTOR (3 downto 0);
            cin : in std_logic;
           outp : out STD_LOGIC_VECTOR (3 downto 0);
           cout : out std_logic);
end component;

                
begin
uut: fourbitadder port map(a=>a_tb,b=>b_tb,cin=>cin_tb,outp=>outp_tb,cout=>cout_tb);
    process
        begin
        
        a_tb <= "0011"; b_tb<="1111";cin_tb<='1';
        wait for 10 ns;
        a_tb <= "1011"; b_tb<="1001";cin_tb<='1';
        wait for 10 ns;
        a_tb <= "0111"; b_tb<="0011";cin_tb<='0';
        wait for 10 ns;
        a_tb <= "0101"; b_tb<="0001";cin_tb<='1';
        wait for 10 ns;
      wait;
    end process;

end Behavioral;
