"""Elementary rational controls on the rotation, the cuts and the short lists."""
from fractions import Fraction as F
from math import gcd

from lists import G, U


def logarithm(r, n=48):
    # log((r+1)/(r-1))
    lo = sum(F(2, i*r**i) for i in range(1, 2*n, 2))
    return lo, lo + F(2, r**(2*n+1))*F(r*r, r*r-1)


def test():
    x, y = logarithm(3)
    u, v = logarithm(5)
    assert x > F(1, 3)*2
    assert G < 1+u/y < 1+v/x < U
    a, q = 630138897, 397573379
    assert gcd(a, q) == 1 and q > 10**8 + 14
    error = max(abs(F(a, q)-g) for g in (G, U))
    assert F(1, q) - (10**8+14)*error > F(1, 10**20)
    assert F(10**8+14, 1 << 2049) < F(1, 10**20)
    assert 0 < 2*G-3 and 2*U-3 < F(169926, 10**6)
    assert 2*(2*U-3) + U + F(1, 1 << 2049) < 2
    assert 3*(2*G-3) > 2-G
    print("Logarithm enclosure, separation, and group lengths passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    test()
