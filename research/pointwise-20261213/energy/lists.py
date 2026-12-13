"""Compute the short lattice lists needed at a chosen bit height.

Python 3.10+, gmpy2 2.3.2. All tests are integer tests. The accelerated
quotient guesses are expendable. Only a checked small residual is used.
"""
from fractions import Fraction as F
from math import ceil
from gmpy2 import mpz

G = F(1584962500721156181453738943947, 10**30)
U = G + F(1, 10**30)


def height(z):
    n = ceil((z+14)/(3*G))
    def f(j):
        a = int(j*n*G)
        assert int(j*n*U) == a
        return a
    return n, f(4)-z-2, [f(j) for j in (4, 3, 2, 1)]


def descend(x, y, stop):
    """Partial Euclidean descent to about stop bits, returning its matrix."""
    width = x.bit_length() - stop
    if width <= 512:
        a, b, c, d = mpz(1), mpz(0), mpz(0), mpz(1)
        while y.bit_length() > stop:
            q, r = divmod(x, y)
            a, b, c, d = a*int(q) + b, a, c*int(q) + d, c
            x, y = y, r
        return a, b, c, d
    mid = stop + width // 2
    if y.bit_length() <= mid:
        q, r = divmod(x, y)
        a, b, c, d = descend(y, r, stop)
        return q*a + c, q*b + d, a, b
    cut = max(0, mid - (width - width // 2) - 96)
    a, b, c, d = descend(x >> cut, y >> cut, mid - cut)
    u, v = abs(d*x - b*y), abs(a*y - c*x)
    assert u > v > 0 and u.bit_length() < x.bit_length()
    e, f, h, j = descend(u, v, stop)
    return a*e + b*h, a*f + b*j, c*e + d*h, c*f + d*j


def middle(n, h, i, u):
    v = n * (i+1)
    mod = mpz(1) << u
    r = pow(mpz(3), v, mod)
    q, b, a, d = descend(mod, r, h)
    assert abs(q*d-b*a) == 1
    assert 0 < q <= 1 << (u-h)
    assert abs(q*r - mod*a) <= 1 << h
    return u-h+1-q.bit_length()


def receipt(z):
    n, h, uu = height(z)
    return z, middle(n, h, 1, uu[1]), middle(n, h, 2, uu[2])


if __name__ == "__main__":
    import sys
    if not __debug__:
        raise SystemExit("Run without -O")
    for arg in sys.argv[1:]:
        print(*receipt(int(arg)), flush=True)
