"""Exact tests of the band threshold and two marginal count constraints."""

from itertools import product
from math import comb, isqrt


def require(ok):
    if not ok:
        raise AssertionError("transition control failed")


def threshold(n, ceiling, seeds):
    M = min(ceiling, isqrt(4**n // 3**n))
    h = 0
    while M * 3**(h+1) <= 2**n:
        h += 1
    mass = 0
    for d in range(1, n+5):
        old = mass
        mass += comb(n, h-d+1) if d <= h+1 else 0
        if (seeds * mass)**2 * d >= 4**n:
            require((seeds * old)**2 * (d-1) < 4**n)
            return h, d, mass
    raise AssertionError("no critical grade width")


def roots():
    count = 0
    for n in (10, 19, 30, 55, 100, 151, 350, 1000):
        for exponent in range(0, n//4+1, max(1, n//100)):
            previous = n+1
            for m in (1, 3, 8, 20, n**2):
                h, d, mass = threshold(n, 2**exponent, m)
                require(d <= previous)
                previous = d
                if d > 1:
                    require((m*mass)**2 * d <= 36*4**n)
                count += 1
    return count


def convolution():
    count = 0
    for s, l in product(range(2, 22), range(1, 12)):
        n = s+l
        for m in (1, 2, 5):
            h, d, mass = threshold(n, 2, m)
            terms = [comb(s, r)*comb(l, k)
                     for r, k in product(range(s+1), range(l+1))
                     if h-d < r+k <= h]
            require(sum(terms) == mass)
            count += 1
    return count


if __name__ == "__main__":
    print("transition", roots(), "thresholds", convolution(), "band convolutions")
