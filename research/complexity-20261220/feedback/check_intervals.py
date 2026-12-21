"""Exact scalar inequalities and finite signed-digit checks for INTERVALS."""
from fractions import Fraction as F


def upper_cube_root(v):
    # Rational upper bound on a nonnegative cube root.
    lo, hi = 0, 10**9
    while F(hi, 10**9)**3 < v:
        hi *= 2
    while hi > lo+1:
        mid = (hi+lo)//2
        if F(mid, 10**9)**3 >= v:
            hi = mid
        else:
            lo = mid
    return F(hi, 10**9)


def scalars():
    assert 3**50 > 2**79
    z = sum(upper_cube_root(F(1, j**10)) for j in range(2, 11))
    z += F(3, 7)*upper_cube_root(F(1, 10**7))
    assert z < F(15, 100)
    assert (1+z)*upper_cube_root(F(1, 2**10)) < 1
    a = F(14, 10)*F(15, 79)*upper_cube_root(F(10, 7)**10)
    a += upper_cube_root(F(1, 2**10))
    assert a < F(973, 1000)
    print("rational upper bounds", z, a)


def support(x):
    assert x != 0
    bits = x ^ (x << 1)
    assert bits > 0
    terms = []
    while bits:
        a = bits & -bits
        terms.append(-a if x & a else a)
        bits -= a
    assert sum(terms) == x
    return terms


def check_split(x):
    seq = support(x)
    checked = 0
    for i, (a, b) in enumerate(zip(seq, seq[1:]), 1):
        gap = b.bit_length()-a.bit_length()
        u = sum(seq[:i])
        sign = 1 if b < 0 else -1
        v = sign*(x-u)
        for t in range((gap+1)//2):
            new = support(u*3**t)+[sign*w for w in support(v*3**t)]
            assert new == support(x*3**t)
            checked += 1
    return checked


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("requires Python assertions")
    scalars()
    count = sum(check_split(x) for x in range(-2048, 2049) if x)
    for q in range(2, 66):
        for sign in (-1, 1):
            count += check_split(sign*((1 << (q+4))-(1 << q)+1))
    print("signed splits checked", count)
