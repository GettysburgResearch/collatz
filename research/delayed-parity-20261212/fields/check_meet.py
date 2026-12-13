"""Exact controls for the fixed-odd-index meeting calculation."""
from collections import Counter
from fractions import Fraction as F
from math import comb

from check_fields import step


def b_approx(maxf, cutoff):
    # Counts of length-t words by odd count and terminal trits.
    hist = [[1]]
    sums = [F(0)] * (maxf+1)
    for t in range(cutoff+1):
        for f, row in enumerate(hist):
            assert len(row) == 3**f and sum(row) == comb(t, f)
            sums[f] += F(sum(a*a for a in row), 2**(t+1))
        if t == cutoff:
            break
        nxt = [[0] * (3**f) for f in range(min(maxf, t+1)+1)]
        for f, row in enumerate(hist):
            for y, a in enumerate(row):
                even = (y if not y % 2 else y + 3**f)//2
                nxt[f][even] += a
                if f < maxf:
                    num = 3*y + 1
                    odd = (num if not num % 2 else num + 3**(f+1))//2
                    nxt[f+1][odd] += a
        hist = nxt
    ratio = F((cutoff+2)**2, 2*(cutoff+2-maxf)**2)
    assert ratio < 1
    tails = [F(comb(cutoff+1, f)**2, 2**(cutoff+2))/(1-ratio)
             for f in range(maxf+1)]
    return sums, tails


def fixed_meets():
    sums, tails = b_approx(6, 105)
    for f, exact in enumerate((F(1), F(5, 3))):
        assert sums[f] <= exact <= sums[f]+tails[f]
    assert all(v < F(1, 2**32) for v in tails)
    lower = sum(v / 2**(f+1) for f, v in enumerate(sums))
    # Display only a truncated lower bound, with downward rounding.
    print("K is at least", F(int(lower * 10**6), 10**6))
    return sums


def direct(sums):
    n = 2**14
    visits = [Counter() for _ in range(4)]
    for x in range(n, 2*n):
        z, t = x, 0
        for f, row in enumerate(visits):
            while not z % 2:
                z //= 2
                t += 1
            row[z] += 1
            assert t <= 14 + 2*f + 1
            z = step(z)
            t += 1
    for f, row in enumerate(visits):
        actual = F(sum(c*c for c in row.values()), n)
        assert abs(actual-sums[f]) < F(1, 5)
    return len(visits)


if __name__ == "__main__":
    print("Finite octave comparisons", direct(fixed_meets()))
