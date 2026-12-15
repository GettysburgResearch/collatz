"""Finite parity, grid shift, and clock identities used by MOVING."""

from fractions import Fraction as Rat
from functools import cache
from math import comb


def odd(n):
    return n // (n & -n)


def landing(a, d):
    n = odd(a)
    for i in reversed(range(d)):
        n = odd(n + 3**i)
    return n


@cache
def marked(u, a, j):
    """Strict entrance at an odd target, with a finite parity-word cap."""
    x = landing(a, j)
    score = peak = 0
    if x == u:
        return 1
    for _ in range(30):
        e = x & 1
        x = (3**e * x + e) // 2
        score += 22 - 35 * e
        if x == u and score > peak:
            return 1
        peak = max(peak, score)
    return 0


def check(u):
    # A stand-in constant below the physical-width boundary suffices
    # because the unrolling and displacement formulas are identities.
    floor_mass = Rat(1, u * u)

    @cache
    def B(j, x):
        if x < 0 or 2**x < 3**j:
            return floor_mass
        return Rat(sum(marked(u, n, j) for n in range(1, 2**x + 1)), 2**x)

    @cache
    def E(j, x):
        return B(j, x) - (B(j, x - 1) + B(j - 1, x - 1)) / 2

    for d in range(1, 7):
        third = 3 ** (d - 1)
        for x in range(14):
            if 2**x >= 2 * 3**d:
                half = 2 ** (x - 1)
                shift = third // 2
                boundary = sum(
                    marked(u, half + n, d - 1) - marked(u, n, d - 1)
                    for n in range(1, shift + 1)
                )
                assert E(d, x) == Rat(boundary, 2**x)

            total = floor_mass
            for n in range(d, x + 1):
                mass = Rat(comb(n - 1, d - 1), 2**n)
                total += mass * (B(0, x - n) - floor_mass)
            for j in range(1, d + 1):
                for n in range(d - j, x + 1):
                    total += Rat(comb(n, d - j), 2**n) * E(j, x - n)
            assert total == B(d, x)


if __name__ == "__main__":
    for u in (3, 5, 7, 11):
        check(u)
        marked.cache_clear()
    print("Exact boundary and fair-clock checks passed")

