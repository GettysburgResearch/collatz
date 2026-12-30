"""Small exact tests for the arithmetic of Angular.md and Band.md."""
from collections import Counter
from fractions import Fraction as F
from math import comb


def binom(t, a):
    return F(comb(t, a), 2**t) if 0 <= a <= t else F(0)


def diff(t, a, i):
    return sum((-1)**(i-j) * comb(i,j) * binom(t,a-j) for j in range(i+1))


def run():
    for r in range(1, 6):
        for k in range(r+1, r+6):
            for i in range(r+1):
                for t in range(21):
                    rhs = sum(F(comb(u-1,k-r-1), 2**u) * diff(t-u,r,i)
                              for u in range(k-r,t+1))
                    assert rhs == diff(t,k,i)
    count = 0
    for m in range(1, 6):
        for k in range(1, 5):
            D = 3**m
            table = Counter()
            for p in range(1, 3**k * D + 1):
                if p % 3 == 0:
                    continue
                v, j, t = p, k, 0
                while j or not v % 2:
                    if v % 2:
                        j -= 1
                        v += 3**(m+j)
                    v //= 2
                    t += 1
                assert v % 2 and v % 3
                assert pow(2, t, D) * v % D == p % D
                table[pow(2, t, D) * v % D] += 1
                count += 1
            assert set(table.values()) == {3**k}
            assert len(table) == 2 * D // 3
    for m in range(2, 7):
        B = m // 2
        D, L = 3**B, 3**(m-B)
        for s in range(1, 14):
            for z in range(1, D * L):
                if not z % 3:
                    continue
                d, v = divmod(z, L)
                a, vp = divmod((1 << s) * v, L)
                assert (2**s * z) % (D*L) == vp + L*((2**s*d+a) % D)
    print(count, "unit paths, all time convolutions and block permutations pass")


if __name__ == "__main__":
    run()
