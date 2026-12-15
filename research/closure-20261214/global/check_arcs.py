"""Rational grid certificate for ARCS.md. No floating-point bounds."""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import isqrt

N = 7
SCALE = 10**9
GRID = 100
DENOM = 3 * GRID * 2**N


def atan_bounds(q):
    s = sum(Fraction((-1)**i, (2*i+1)*q**(2*i+1)) for i in range(16))
    return s, s + Fraction(1, 33*q**33)


def certify_pi():
    # Machin identity, by the tangent addition formula.
    a, b = atan_bounds(5)
    c, d = atan_bounds(239)
    assert Fraction(3141592653589, 10**12) < 16*a - 4*d
    assert 16*b - 4*c < Fraction(3141592653590, 10**12)


@lru_cache(None)
def cosine(j):
    # Return cos(2 pi j/DENOM) times SCALE with absolute error < 3.
    if j > DENOM // 2:
        return cosine(DENOM - j)
    if j > DENOM // 4:
        return -cosine(DENOM // 2 - j)
    x = Fraction(3141592653589 * 2*j, 10**12 * DENOM)
    term = total = Fraction(1)
    for i in range(1, 11):
        term *= -x*x / ((2*i-1)*(2*i))
        total += term
    assert abs(term*x*x/(21*22)) < Fraction(1, 10**12)
    # Remainder and replacing pi each cost below 1/SCALE.
    return int(total * SCALE)


def words():
    for w in product((0, 1), repeat=N):
        k = d = 0
        for i, b in enumerate(w):
            d += b * (1 << (N-1-i)) * 3**k
            k += b
        yield k, d, d * pow(2**N, -1, 3) % 3, 2**(N-k)


def mask(j, trit):
    # Unnormalized real argument j/GRID, trit argument trit/3.
    sums = [[0, 0] for _ in range(N + 1)]
    for k, d, z, mass in words():
        phase = (3*j*d + GRID*2**N*trit*z) % DENOM
        sums[k][0] += mass*cosine(phase)
        sums[k][1] += mass*cosine((DENOM//4 - phase) % DENOM)
    num = sum(isqrt(x*x + y*y) + 1 for x, y in sums)
    return Fraction(num, 3**N*SCALE) + Fraction(6, SCALE)


def main():
    certify_pi()
    assert sum(n*d for k, d, z, n in words()) <= 3**N * 2**N
    trit = max(mask(j, 1) for j in range(-GRID, GRID+1))
    real = max(mask(j, 0) for j in range(GRID//2, GRID+1))
    assert max(trit, real) < Fraction(3, 5)
    # Lipschitz constant at most 2*pi times the finite real mean, below 7.
    assert max(trit, real) + Fraction(7, 2*GRID) < Fraction(64, 100)
    print("Seven-bit grid bounds below 3/5. Continuous bounds below 16/25.")


if __name__ == "__main__":
    main()

