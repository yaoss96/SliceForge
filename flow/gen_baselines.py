"""Emit top-level VHDL wrappers for the SMApproxLib accurate multiplier family.

SMApproxLib ships a 4x4 accurate leaf (mult_accurate.vhd) and a generic
four-quadrant recombination adder (adder_acc.vhd).  The published generator
scripts enumerate all 256 accurate/approximate mixes; we only need the fully
accurate instance, and we need it for 8, 16 and 32 bit, so we regenerate the
recursive wrapper here.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
SM = os.path.join(ROOT, 'SMApproxLib[30]', 'Main', 'VHDL codes')


def emit_level(W, fh):
    """W x W multiplier from four (W/2)x(W/2) blocks + generic adder."""
    H = W // 2
    sub = 'mult_accurate' if H == 4 else 'sm_mult_%d' % H
    fh.write("""
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

entity sm_mult_%(W)d is
  Port ( a : in  STD_LOGIC_VECTOR (%(Wm1)d downto 0);
         b : in  STD_LOGIC_VECTOR (%(Wm1)d downto 0);
         prod : out STD_LOGIC_VECTOR (%(Pm1)d downto 0));
end sm_mult_%(W)d;

architecture Behavioral of sm_mult_%(W)d is
  signal p1, p2, p3, p4 : STD_LOGIC_VECTOR (%(Wm1)d downto 0);
begin
  i1 : entity work.%(SUB)s port map (a => a(%(Hm1)d downto 0),  b => b(%(Hm1)d downto 0),  prod => p1);
  i2 : entity work.%(SUB)s port map (a => a(%(Wm1)d downto %(H)d), b => b(%(Hm1)d downto 0),  prod => p2);
  i3 : entity work.%(SUB)s port map (a => a(%(Hm1)d downto 0),  b => b(%(Wm1)d downto %(H)d), prod => p3);
  i4 : entity work.%(SUB)s port map (a => a(%(Wm1)d downto %(H)d), b => b(%(Wm1)d downto %(H)d), prod => p4);
  ia : entity work.adder generic map (N => %(W)d)
       port map (prod1 => p1, prod2 => p2, prod3 => p3, prod4 => p4, PROD => prod);
end Behavioral;
""" % dict(W=W, Wm1=W - 1, Pm1=2 * W - 1, H=H, Hm1=H - 1, SUB=sub))


def generate(widths, outdir):
    os.makedirs(outdir, exist_ok=True)
    files = {}
    for W in widths:
        path = os.path.join(outdir, 'sm_mult_%d.vhd' % W)
        with open(path, 'w') as fh:
            fh.write('-- auto-generated SMApproxLib accurate %dx%d wrapper\n' % (W, W))
            chain = []
            w = W
            while w > 4:
                chain.append(w)
                w //= 2
            for w in reversed(chain):
                emit_level(w, fh)
        files[W] = path
    return files


def sm_leaf_sources():
    return [os.path.join(SM, 'mult_accurate.vhd'),
            os.path.join(SM, 'adder_acc.vhd')]


if __name__ == '__main__':
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'sliceforge', 'rtl', 'baseline')
    print(generate([8, 16, 32], out))
