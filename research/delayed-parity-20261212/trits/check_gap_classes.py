"""Signed physical shifts, eligibility and k-gap comparison at exact dates."""

from fractions import Fraction
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("physical-shift check failed")


def step(x, seed):
    e = x % 2
    return e, (3**e*x + e)//2, (3**e*seed + e)/2


def run():
    labels = fusions = terminal = 0
    for U, j in product(range(1, 128, 2), range(8)):
        seed = Fraction(2*j+1, 16)
        u, y = U, seed
        grade = 0
        for t in range(1, 10):
            e, u, y = step(u, y)
            grade += e
            if u % 2 == 0:
                continue
            for i in range(-4, t):
                if i >= 0:
                    h = -U % 2**i
                    eligible = bool((U + h)//2**i % 2)
                    if i:
                        require(eligible == (U >> i & 1 == 0))
                else:
                    k = int(2**(-i)*seed)
                    h = -Fraction(k, 2**(-i))
                    eligible = bool(k % 2)
                x = (U+h)*Fraction(2)**(-i)
                z = (seed+h)*Fraction(2)**(-i)
                require(x.denominator == 1 and 0 <= z < 1)
                x = int(x)
                require(eligible == bool(x % 2))
                q = 0
                for _ in range(t-i):
                    b, x, z = step(x, z)
                    q += b
                require(x-z == (U-seed)*3**q / 2**t)
                labels += 1
                if q == grade:
                    require((x == u) == (y == z))
                    terminal += 1
                    fusions += eligible and x == u
    return labels, terminal, fusions


if __name__ == "__main__":
    print("signed shifts, equal-grade comparisons, eligible fusions", run())
