"""Finite exact checks of the peak-coordinate constructions in PEAKTEST.md."""
from fractions import Fraction as R
from itertools import combinations, product


def S(x):
    n = 3*x+1
    return n//(n & -n)


def peak(x):
    while x != 1 and S(x) < x:
        x = S(x)
    if x == 1:
        return 1
    while x < S(x):
        x = S(x)
    assert x % 12 == 5
    return x


def verify_moves(s):
    y = peak(12*s+5)
    if s % 8 == 7:
        assert y == 12*((9*s+1)//8)+5
    if s % 32 == 13:
        assert y == 12*((27*s+1)//32)+5
    u = S(12*s+5)
    if u > 1:
        j = next(j for j in range(7, 13) if (u << j) % 9 == 7)
        x = ((u << j)-1)//3
        assert x % 12 == 5 and S(x) == u and peak(x) == y


def sample(t, n, up):
    for bits in product((0, 1), repeat=(n+15)//16):
        x = t
        for i in range(n):
            coin = bits[i//16] if i % 16 == 0 else 0
            if up:
                y = x-(x-7) % 8-128*coin
                x = (9*y+1)//8
                assert y % 8 == 7 and 8*x == 9*y+1
            else:
                y = x+(pow(32, -1, 27)-x) % 27+432*coin
                x = (32*y-1)//27
                assert x % 32 == 13 and 32*y == 27*x+1
        yield x, bits


a, b = R(9, 8), R(32, 27)
for s in range(10000):
    verify_moves(s)
count = 0
for up, c, step, bound in ((True, a, 144, 7), (False, b, 512, 26)):
    n = 130
    gap = step-bound*c/(c-1)-step/(c**16-1)
    assert gap > 0
    limits = [gap*c**(n-16*j-1) for j in range((n+15)//16)]
    for (x, u), (y, v) in combinations(sample(10**6, n, up), 2):
        k = next(i for i in range(len(u)) if u[i] != v[i])
        assert abs(x-y) >= limits[k]
        count += 1
print("checked 10000 peak inputs and", count, "pairs of paths")
