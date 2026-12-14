"""Finite checks of BLOCKS.md. No external atom estimate is used."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, isqrt


def shortcut(x):
    return (3*x+1)//2 if x & 1 else x//2


def base(bound):
    worst = 0
    for x in range(2, bound+1):
        y, n = shortcut(x), 1
        while y >= x:
            y = shortcut(y)
            n += 1
            assert n <= 176
        worst = max(worst, n)
    # Test 2**ell for the smallest ell with 2**ell > 3**p.
    lo = hi = z = 1
    for p in range(1, 2967):
        lo *= 3
        hi *= 3*bound+1
        z *= bound
        if hi > z << lo.bit_length():
            assert p == 2966
            assert 5*2*p > 28*5*200
            return worst, p, lo.bit_length()
    raise AssertionError("expected the first unexcluded period")


def blocks(g, m, include_one=False):
    # Test values in two clocks. With the last test relaxed, count every
    # endpoint to make sure the positive cases are represented too.
    short, gaps = set(), set()
    for x in range(1, 1 << m, 2):
        y, q = x, 0
        for _ in range(2*g):
            q += y & 1
            y = shortcut(y)
        if q == g and y & 1 and (include_one or shortcut(y) & 1):
            short.add((x, y))
        z, t = x, 0
        for _ in range(g):
            v = 3*z+1
            a = (v & -v).bit_length()-1
            t += a
            z = v >> a
        if t == 2*g and (include_one or z % 4 == 3):
            gaps.add((x, z))
    assert short == gaps
    return len(short)


def fixed_atoms(k, s):
    # Enumerate reversed compositions at a prescribed clock. Decode them
    # at the least positive odd endpoint on each trit class.
    n = 3**k
    cnt = [0]*n
    for cuts in combinations(range(1, s), k-1):
        t = cuts+(s,)
        c = sum(3**i << (s-a) for i, a in enumerate(t))
        r = c*pow(2, -s, n) % n
        cnt[r] += 1
        assert r % 3
        y = r if r % 2 else r+n
        x = y
        for a, b in zip(t, (0,)+cuts):
            x, rem = divmod((x << (a-b))-1, 3)
            assert rem == 0 and x >= 1 and x & 1
        assert n*x+c == y << s
    assert sum(cnt) == comb(s-1, k-1)
    return F(n*min(cnt[z] for z in range(n) if z % 3), sum(cnt))


def sides():
    for v in range(1, 128, 2):
        if v % 3 == 0:
            continue
        a = ((3*v+1) & -(3*v+1)).bit_length()-1
        w = (3*v+1) >> a
        assert F(w)-F(3*v, 2**a) == F(1, 2**a)
        s = F(0)
        for d in range(1, 37):
            z = v*4**d+(4**d-1)//3
            assert 3*z+1 == (w << (a+2*d)) and (z-v-d) % 3 == 0
            if z % 3:
                s += F(3, 4**d)
            if d % 3 == 0:
                assert s >= F(5, 21)*(1-F(1, 4**d))


if __name__ == "__main__":
    print("maximum base stopping time and first unexcluded (p,l)", base(10**6))
    sides()
    for k in range(1, 9):
        for s in range(2*k-isqrt(k), 2*k+isqrt(k)+1):
            fixed_atoms(k, s)
    print("side identities and fixed atoms through k=8 checked")
    total = relaxed = 0
    for g in range(3, 33):
        m = 2*g-(3**g).bit_length()
        for j in (m, max(1, m-1), m+2):
            total += blocks(g, j)
            relaxed += blocks(g, j, True)
    print("count across small grids, with overlaps", total, "relaxed", relaxed)
