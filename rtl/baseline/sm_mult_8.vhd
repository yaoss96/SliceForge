-- auto-generated SMApproxLib accurate 8x8 wrapper

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

entity sm_mult_8 is
  Port ( a : in  STD_LOGIC_VECTOR (7 downto 0);
         b : in  STD_LOGIC_VECTOR (7 downto 0);
         prod : out STD_LOGIC_VECTOR (15 downto 0));
end sm_mult_8;

architecture Behavioral of sm_mult_8 is
  signal p1, p2, p3, p4 : STD_LOGIC_VECTOR (7 downto 0);
begin
  i1 : entity work.mult_accurate port map (a => a(3 downto 0),  b => b(3 downto 0),  prod => p1);
  i2 : entity work.mult_accurate port map (a => a(7 downto 4), b => b(3 downto 0),  prod => p2);
  i3 : entity work.mult_accurate port map (a => a(3 downto 0),  b => b(7 downto 4), prod => p3);
  i4 : entity work.mult_accurate port map (a => a(7 downto 4), b => b(7 downto 4), prod => p4);
  ia : entity work.adder generic map (N => 8)
       port map (prod1 => p1, prod2 => p2, prod3 => p3, prod4 => p4, PROD => prod);
end Behavioral;
