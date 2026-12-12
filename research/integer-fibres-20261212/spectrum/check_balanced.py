"""Two independent evaluations of (2) with exact rational arithmetic."""
from fractions import Fraction as F
from math import isqrt, comb
from itertools import combinations


def check(ok):
    if not ok:
        raise AssertionError


def bounds(n):
    h = isqrt(n)
    a = isqrt(h)
    R = F(4, 3)**n
    return R/3**h, R/3**a, R, R*3**h


def word(n):
    m, d = 4**n, 3**n
    inv = pow(d, -1, m)
    p = [3**(n-j-1) for j in range(n)]
    seen = set()
    out = {}
    lo, left, r, hi = bounds(n)
    for indices in combinations(range(2*n), n):
        terms = [v << i for i, v in zip(indices, p)]
        b = sum(terms)
        x = (-b*inv) % m
        y, rem = divmod(d*x+b, m)
        check(x and x not in seen and not rem)
        seen.add(x)
        z, actual = x, []
        for i in range(2*n):
            if z % 2:
                actual.append(i)
                z = (3*z+1)//2
            else:
                z //= 2
        check(tuple(actual) == indices and z == y)
        if y >= 3 and lo <= x <= hi:
            out[x] = (y, F(max(terms), m*y))
    check(len(seen) == comb(2*n, n))
    return out


def orbit(n):
    lo, left, r, hi = bounds(n)
    out = {}
    for x in range(max(1, int(lo)), int(hi)+1):
        if x < lo:
            continue
        u, odd = x, []
        for _ in range(2*n):
            if u & 1:
                odd.append(u)
                u = (3*u+1)//2
            else:
                u //= 2
        if u < 3 or len(odd) != n:
            continue
        best, factor = F(0), F(1)
        for b in reversed(odd):
            best = max(best, 1/((3*b+1)*factor))
            factor *= F(3*b+1, 3*b)
        check(factor*x == r*u)
        out[x] = (u, best)
    return out


def sums(n, entries):
    lo, left, r, hi = bounds(n)
    c = sum((F(1, x) for x in entries if x <= left), F(0))
    e = sum((peak/x for x, (_, peak) in entries.items() if x > r), F(0))
    return c, e


if __name__ == "__main__":
    count = 0
    for n in range(2, 12):
        data = orbit(n)
        check(word(n) == data)
        count += comb(2*n, n)
        print(n, *sums(n, data))
    print("central words", count)
