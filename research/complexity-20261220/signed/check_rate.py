"""Check killed walk probabilities by two exact finite expansions."""
from collections import Counter
from fractions import Fraction as F
from math import comb


def mass(t, j):
    if not (0 <= j <= t):
        return F(0)
    return F(comb(t, j), 2**t)


def check(i, r, t):
    def R(u, j):
        return mass(t-u, t//2-j)/mass(t, t//2)
    live = Counter({r: 1})
    result = R(i, r)
    for u in range(i, t):
        new = Counter()
        for v, count in live.items():
            for bit in (0, 1):
                w = v+bit
                assert R(u+1, w) == R(u, v)*(1+F((1-2*bit)*(2*v-u), t-u))
                if 2*(u+1) <= 5*w <= 3*(u+1):
                    new[w] += count
                else:
                    result -= F(count, 2**(u+1-i))*R(u+1, w)
        live = new
    assert result == F(live[t//2], 2**(t-i))/mass(t, t//2)


if __name__ == "__main__":
    tests = 0
    for t in (24, 40, 64, 100):
        for i in range(20, t+1, 7):
            for r in {(2*i+4)//5, i//2, 3*i//5}:
                check(i, r, t)
                tests += 1
    print("Killed binomial comparisons", tests)
