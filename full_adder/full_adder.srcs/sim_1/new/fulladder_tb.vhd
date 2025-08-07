library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity fulladder_tb is

end fulladder_tb;

architecture Behavioral of fulladder_tb is
signal a_tb, b_tb, cin_tb,outp_tb,cout_tb : std_logic;
component fulladder 
    port ( a,b,cin : in STD_LOGIC;
           outp,cout : out STD_LOGIC);
end component;

begin
    uut: fulladder port map(a => a_tb,b => b_tb,cin => cin_tb, outp => outp_tb, cout => cout_tb);
    process
        begin
        a_tb <= '0'; b_tb <= '0'; cin_tb <= '0'; wait for 10 ns;
        a_tb <= '1'; b_tb <= '0'; cin_tb <= '0'; wait for 10 ns;
        a_tb <= '0'; b_tb <= '1'; cin_tb <= '0'; wait for 10 ns;
        a_tb <= '1'; b_tb <= '1'; cin_tb <= '0'; wait for 10 ns;
        a_tb <= '1'; b_tb <= '1'; cin_tb <= '1'; wait for 10 ns;

        wait;
    end process;

end Behavioral;
