-- SMApproxLib 16x16, composed from four of the library's own 8x8 multipliers.
--
-- The library builds an n x n multiplier from four (n/2) x (n/2) blocks and a
-- recombination adder.  Its published adder (adder_acc.vhd) is parameterised
-- by a generic but its carry-chain generate and output slice are written for
-- an eight-bit accumulation, so it elaborates only at N=8.  We therefore keep
-- the library's structure and its 8x8 blocks -- each of which is four 4x4
-- mult_accurate leaves plus that adder -- and recombine the four partial
-- products with a carry-chain adder the tool infers, which is if anything
-- favourable to the baseline.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sm_mult_16 is
  Port ( a    : in  STD_LOGIC_VECTOR (15 downto 0);
         b    : in  STD_LOGIC_VECTOR (15 downto 0);
         prod : out STD_LOGIC_VECTOR (31 downto 0));
end sm_mult_16;

architecture Behavioral of sm_mult_16 is
  signal p1, p2, p3, p4 : STD_LOGIC_VECTOR (15 downto 0);
begin
  i1 : entity work.sm_mult_8
    port map (a => a(7 downto 0),  b => b(7 downto 0),  prod => p1);
  i2 : entity work.sm_mult_8
    port map (a => a(15 downto 8), b => b(7 downto 0),  prod => p2);
  i3 : entity work.sm_mult_8
    port map (a => a(7 downto 0),  b => b(15 downto 8), prod => p3);
  i4 : entity work.sm_mult_8
    port map (a => a(15 downto 8), b => b(15 downto 8), prod => p4);

  prod <= std_logic_vector(
            resize(unsigned(p1), 32)
          + shift_left(resize(unsigned(p2), 32), 8)
          + shift_left(resize(unsigned(p3), 32), 8)
          + shift_left(resize(unsigned(p4), 32), 16));
end Behavioral;
