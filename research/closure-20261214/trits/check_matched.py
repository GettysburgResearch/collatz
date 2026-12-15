"""Finite exact tests of the matching and tie arithmetic.

This script checks no asymptotic estimate or statement about ordinary escape.
"""
from __future__ import annotations

from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from random import Random

from check_observations import paths, require, T


@lru_cache(None)
def affine(w: tuple[int, ...]) -> tuple[Fraction, Fraction]:
    if not w:
        return Fraction(1), Fraction(0)
    a, b = affine(w[:-1])
    return a * 3**w[-1] / 2, b + a * w[-1] / 2


def ord2(x: int) -> int:
    require(x != 0)
    return (x & -x).bit_length() - 1


def residue(x: Fraction, m: int) -> int:
    return x.numerator * pow(x.denominator, -1, m) % m


def strict(w: tuple[int, ...]) -> bool:
    return all(22*i > 35*sum(w[:i]) for i in range(1, len(w)+1))


def is_unit(x: Fraction) -> bool:
    return residue(x, 3) != 0


def pairs() -> None:
    words = []
    for n in range(9):
        for w in product(range(2), repeat=n):
            if strict(w):
                a, b = affine(w)
                if is_unit(a + b):
                    words.append(w)
    cases = 0
    count_by_cut = Counter()
    for w, z in product(words, repeat=2):
        a, b = affine(w)
        d, f = affine(z)
        R = a/d
        C = b-R*f
        u, v = len(z)-len(w), sum(w)-sum(z)
        require(R == Fraction(2)**u * Fraction(3)**v)
        l = max(0, -u, ord2(C.denominator))
        r = l+u
        require(0 <= l <= len(w) and 0 <= r <= len(z))
        require(w[l:] == z[r:])
        if l*r:
            require(w[l-1] != z[r-1])
        a1, b1 = affine(w[:l])
        d1, f1 = affine(z[:r])
        require(a1 == R*d1 and b1 == R*f1 + C)
        x = (a+b-b1)/a1
        require(x == (d+f-f1)/d1 and is_unit(x))
        count_by_cut[len(w)-l] += 1
        cases += 1
    require(len(count_by_cut) == 9)
    print(f"{cases} strict prefix pairs split at the minimal dyadic cut")


def lifted_example() -> None:
    a, b = affine((0, 0, 1))
    d, f = affine((0, 1, 0))
    require(a == d == Fraction(3, 8) and b-f == Fraction(-1, 8))
    for y, z, p in [(Fraction(8), Fraction(65, 8), 21),
                    (Fraction(1, 2), Fraction(5, 8), 1)]:
        require(is_unit(y) and is_unit(z))
        require((y-b)/a == (z-f)/d == p)
    cases = 0
    for R, C in [(Fraction(1), Fraction(-1, 8)),
                 (Fraction(4, 3), Fraction(1, 3)),
                 (Fraction(9, 16), Fraction(5, 8))]:
        u = ord2(R.numerator)-ord2(R.denominator)
        cut = max(0, -u, ord2(C.denominator))
        for z in range(1, 22):
            y = R*z+C
            if y.denominator % 3 == 0 or not (is_unit(y) and is_unit(Fraction(z))):
                continue
            y0 = residue(y, 3**15)
            for w in paths(y0, 12, True):
                prev = None
                for i in range(cut, 13):
                    x = (y-w.beta[i]) * 2**i / 3**w.q[i]
                    require(x.denominator == 1)
                    require((w.x[i]-x) % (2**(i-cut)*3**(15-w.q[i])) == 0)
                    if prev is not None:
                        require(T(int(x)) == prev)
                    prev = x
                    cases += 1
    print(f"{cases} comparisons at adjusted integral states")


def holds() -> None:
    # Equal effective grades, nonzero discrepancy of denominator p.
    # The first term in (5) of RATIONAL has high 2-adic valuation.
    rng = Random(243)
    cases = 0
    for _ in range(1500):
        p = rng.choice([5, 7, 11, 13])
        C = Fraction(rng.randrange(1, p), p)
        Yj = rng.randrange(1, 10000)
        u, v = rng.randrange(-4, 5), rng.randrange(-4, 5)
        R = Fraction(2)**u * Fraction(3)**v
        if (C + R*Yj).denominator % 3 == 0:
            continue
        Yi = residue(C+R*Yj, 3**128) + 3**128
        delta = Yi-R*Yj-C
        l, g = rng.randrange(80, 160), rng.randrange(20, 61)
        b = Fraction(2**l, 3**g)*delta
        err = round(b) - b + rng.randrange(-100, 101)
        D = b+err
        require(err.denominator == p and D.denominator == 1)
        require(ord2(D.numerator) == ord2(err.numerator))
        x = rng.randrange(1000, 100000)
        z = x+int(D)
        h = 0
        while x % 2 == z % 2:
            h += 1
            x, z = T(x), T(z)
        require(h == ord2(err.numerator))
        cases += 1
    print(f"{cases} exact tie waits with an odd denominator outside three")


if __name__ == "__main__":
    pairs()
    lifted_example()
    holds()
