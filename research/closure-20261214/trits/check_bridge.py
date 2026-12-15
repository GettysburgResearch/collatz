"""Finite exact checks for BRIDGE and FINITE, independent of asymptotic claims."""

from fractions import Fraction
from math import comb


def parity(x):
    return x.numerator % 2


def rational_step(x):
    e = parity(x)
    return (3**e * x + e) / 2


def integer_count(k, n):
    q = 0
    for _ in range(n):
        e = k % 2
        k = (3**e * k + e) // 2
        q += e
    return q


def chi(m):
    return 3 * int(m % 3 == 0) - 1


def sample(a, d, v):
    h = 2 * d
    m = (3 * a << h) + v
    x = Fraction(m, 3**d)
    x_int = m * pow(3**d, -1, 2**(3*d)) % 2**(3*d)
    b = q = 0
    date = None
    for l in range(h):
        e = parity(x)
        q += e
        b = 3**e * b + (e << l)
        x = rational_step(x)
        if date is None and q == d:
            date = l + 1
            assert x.denominator == 1
            assert chi(m) == 3 * int(x.numerator % 3 == 2) - 1
    if q < d:
        r = d - q
        numerator = int(x * 3**r)
        ceiling = (3**r * b + (1 << h) - 1) >> h
        assert x * 3**r == 3 * a + ceiling == numerator
        assert chi(m) == chi(numerator)
    count = 0
    for _ in range(d):
        count += parity(x)
        x = rational_step(x)
    assert integer_count(x_int, h) == q
    assert integer_count(x_int, 3*d) == q + count
    return int(date is None), count * chi(m)


def endpoint(k, n, a):
    # An arbitrary bounded mark on the positive odd lattice.
    def mark(x):
        return (x**3 + 2*x) % 11 - 5

    width = 2**(n-k)
    low = width * a
    signed = sum((1 if i < width // 2 else -1) * mark(2*(low+i) + 1)
                 for i in range(width))
    l = n - k + 1
    grid = sum((1 if v < 2**(l-1) else -1) * mark(2**l * a + v)
               for v in range(1, 2**l, 2))
    assert signed == grid


if __name__ == "__main__":
    totals = [0, 0]
    scores = []
    for d in range(1, 8):
        for a in (1, 7):
            score = 0
            for v in range(2**(2*d)):
                side, contribution = sample(a, d, v)
                totals[side] += 1
                score += contribution
            scores.append(Fraction(score, d * comb(2*d, d)))
    for n in range(1, 11):
        for k in range(n):
            for a in (1, 5, 12):
                endpoint(k, n, a)
    print("Cleared:", totals[0], "uncleared:", totals[1], "endpoint checks:", 165)
    print("Scores at a=7:", *(str(s) for s in scores[1::2]))

