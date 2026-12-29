"""Exhaust the finite bit permutation on every angular cell for short runs."""
from collections import Counter
from fractions import Fraction


def test():
    ncell = bits = windows = 0
    for length in range(1, 8):
        powers = [3**j for j in range(length)]
        cuts = sorted({Fraction(1), Fraction(2)} |
                      {Fraction(2**p.bit_length(), p) for p in powers})
        for lo, hi in zip(cuts, cuts[1:]):
            z = (lo+hi)/2
            r = [(int(z*p)).bit_length()-1 for p in powers]
            assert all(1 <= b-a <= 2 for a, b in zip(r, r[1:]))
            ncell += 1
            width = r[-1]+1
            for denom, tail in [(1, 0), (3, 1), (5, 4), (19, 7)]:
                counts = Counter()
                for word in range(2**width):
                    val = word*denom+tail
                    pattern = sum((((p*val)//(denom << u)) & 1) << j
                                  for j, (p, u) in enumerate(zip(powers, r)))
                    counts[pattern] += 1
                    bits += length
                assert len(counts) == 2**length
                assert set(counts.values()) == {2**(width-length)}
                windows += 1
    print(ncell, "angular cells,", windows, "conditional laws,", bits, "bit readings")


def subsets():
    # Distinct bit positions with different odd multipliers and a tail.
    n = 0
    for width in range(2, 9):
        for mask in range(1, 2**width):
            positions = [j for j in range(width) if mask >> j & 1]
            st = Counter()
            for x in range(2**width):
                # Equivalent to taking floor(3^j*(x+4/7)/2^s) modulo 2.
                st[tuple((pow(3, width-i)*(7*x+4)//(7 << s)) & 1
                         for i, s in enumerate(positions))] += 1
            assert len(st) == 1 << len(positions)
            assert set(st.values()) == {2**(width-len(positions))}
            n += 1
    print(n, "mixed masks checked")


if __name__ == '__main__':
    test()
    subsets()
