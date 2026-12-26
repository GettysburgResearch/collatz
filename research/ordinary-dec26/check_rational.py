"""Finite checks of the order-two identity, XOR and covariance in Rational.md."""
from fractions import Fraction
from itertools import product
from math import prod


def check(k):
    bits = list(product([0, 1], repeat=k))
    for flip in (0, 1):
        rows = []
        for u in bits:
            w = flip ^ (sum(u) & 1)
            rows.append([u[0]-a for a in (*u[1:], w)])
        if k >= 2:
            assert all(sum(r[j] for r in rows) == 0 for j in range(k))
            for j in range(k):
                for h in range(k):
                    assert sum(r[j]*r[h] for r in rows)*4 == (1+(j==h))*len(rows)
            for p in (Fraction(1, 3), Fraction(3, 5)):
                d = sum(r[-1]*prod(p if x else 1-p for x in u)
                        for r,u in zip(rows,bits))
                assert d*(2*p-1)>0


def half_torsion():
    n = 0
    for j, a in product(range(-10,11), range(-51,52,2)):
        diff = (Fraction(3)**j*a-1)/2
        # Any odd 3-unit multiple of 1/2 agrees modulo Z[1/3].
        assert (diff*3**max(0,-j)).denominator == 1
        n += 1
    return n


if __name__ == '__main__':
    for k in range(1,10):
        check(k)
    print("XOR cases through k=9 and",half_torsion(),"order-two identities")
