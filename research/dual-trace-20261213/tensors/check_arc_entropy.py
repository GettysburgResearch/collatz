"""Finite exact checks for ARC_ENTROPY.md, Python 3.11."""

from fractions import Fraction
from itertools import product
from math import comb, floor


def arc_label(z, M, q):
    phase = z/M
    theta = Fraction(round(z), M) % 1
    g = floor(q*phase)
    w = q*phase-g
    v = q*theta + round(w-q*theta)
    assert abs(w-v) <= Fraction(q, M)
    return g, v


def check_defects():
    observed = {}
    checks = 0
    for h in range(4, 15):
        M = 3**(10*h)
        q = 3**(8*h)
        for shift, j, s, drift in product(range(5), range(1, h+1),
                                           range(-3, 4), (-1, 0, 1)):
            p = 2**((3**(shift+j)).bit_length()-(3**shift).bit_length())
            Q = 3**j
            x = Fraction((s+11)*M, 3) + Fraction(s, 7)
            y = Fraction(Q*x, p) + Fraction(j*drift, 3)
            a, u = arc_label(x, M, q)
            b, v = arc_label(y, M, q)
            assert min(abs(a), abs(b)) >= 3**(7*h)
            D = p*b-Q*a
            pred = Q*u-p*v
            assert abs(pred-D) < Fraction(1, 2)
            key = (p, Q, u, v)
            assert observed.setdefault(key, D) == D
            checks += 1
    return checks, len(observed)


def check_digits():
    checks = 0
    for h in range(1, 9):
        possible = [set() for _ in range(h+1)]
        for x, y in product(range(1 << h), repeat=2):
            signed = tuple(((x >> i) & 1)-((y >> i) & 1) for i in range(h))
            j = (x ^ y).bit_count()
            possible[j].add(signed)
            assert sum(map(abs, signed)) == j
            assert sum(d << i for i, d in enumerate(signed)) == x-y
            lo = (5*x+2*y) % 8
            hi = (2*x+7*y) % 8
            assert abs(Fraction((8*x+lo)-(8*y+hi), 2**(h+3)) -
                       Fraction(x-y, 2**h)) < Fraction(1, 2**h)
            checks += 1
        assert all(len(v) == comb(h, j)*2**j for j, v in enumerate(possible))
    return checks


if __name__ == "__main__":
    print("defect tests and distinct label keys", check_defects())
    print("pairs of digit blocks", check_digits())
