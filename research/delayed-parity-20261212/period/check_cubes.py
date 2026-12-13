"""Polynomial and rational checks for CUBES.md, using integers only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

K = 4
DEGREE = 4 * K
DENOMINATORS = [35, 37, 13, 40, 17, 17, 16, 5, 1, 7, 7, 3, 3, 5, 5, 4, 5]


def power(a, n):
    f = [1]
    for _ in range(n):
        y = [0] * (len(a) + len(f) - 1)
        for i, v in enumerate(f):
            for j, w in enumerate(a):
                y[i + j] += v * w
        f = y
    return f


def polynomial(j):
    x = power([1, 0, 2 + 2*j, 0, 1], K)
    y = power([0, 2, 1, 2, 0], K)
    z = power([0, 0, 2, 0, 0], K)
    t = [a + 2*j*b + 2*j*(j-1)*c for a, b, c in zip(x, y, z)]
    assert len(t) == DEGREE + 1 and t == t[::-1]
    assert t[0] == 1 and all(a >= 0 for a in t)
    # Also check the last-bit computation directly, with the powers
    # of the indeterminate stored as repeated equal contributions.
    zero = (0,) * j
    digits = [(zero, 0), (zero, 2)]
    for r in range(j):
        for b in (1, 2):
            digits.append((zero[:r] + (b,) + zero[r+1:], 1))
    hist = {}
    for (d, e), (d1, e1) in product(digits, repeat=2):
        residue = tuple((r - s) % 3 for r, s in zip(d, d1))
        hist.setdefault(residue, Counter())[e + e1] += 1
    totals = [0] * (DEGREE + 1)
    for h in hist.values():
        coeffs = power([h[i] for i in range(5)], K)
        totals = [a + b for a, b in zip(totals, coeffs)]
    assert totals == t
    return t


def test(j, q):
    t = polynomial(j)
    p = (sum(t)**q).bit_length()
    d = DEGREE
    assert sum(t)**q < 2**p
    # Transform D(z) by z=1/(1+x), multiplying by (1+x)**n.
    n = d*(p+q)
    terms = []
    for i, a in enumerate(t):
        if i*a:
            terms.append((n-i*p, i*a))
        if (d-i)*a:
            terms.append((n-i*p-d*q, (i-d)*a))
    assert all(k >= 0 for k, _ in terms)
    signs = []
    for r in range(n + 1):
        b = sum(u for _, u in terms)
        if b and (not signs or b * signs[-1][1] < 0):
            signs.append((r, 1 if b > 0 else -1))
        # At degree r, u includes the factor binomial(k, r).
        terms = [(k, u*(k-r)//(r+1)) for k, u in terms if k > r]
    assert [s for _, s in signs] == [1, -1]
    print("Axes", j, "power bound", F(p, q), "sign runs", signs)
    return F(p, q)


def verify():
    assert K == 4
    cost = F(4, 13)
    for j, q in enumerate(DENOMINATORS, 1):
        cost += test(j, q) / (13 * 2**(j+1))
    j = len(DENOMINATORS)
    cost += F(4*(j+3), 13*2**j)
    print("Cost including tail", cost)
    target = F(7877, 10000)
    assert cost < target
    assert 2**1584962 < 3**1000000
    assert target*F(660, 1000) < F(1584962, 1000000)*F(3281, 10000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
