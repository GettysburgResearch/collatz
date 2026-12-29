"""Checks of exact partner enumeration and the limiting integral in Shape.

Use Python 3.9+ with assertions enabled. Only the short checks on integer
data and finite identities are exact. The quadrature is numerical.
"""

from collections import Counter
from fractions import Fraction
from math import atan, erf, exp, pi, sqrt


def visit(x, b):
    q = steps = 0
    seen = set()
    while x != b:
        if x in seen:
            return None
        seen.add(x)
        odd = x % 2
        x = (3**odd * x + odd) // 2
        q += odd
        steps += 1
        assert steps < 1024
    return q, steps


def partner_checks(m, b, c, a, h, shift):
    """Compare (5) to direct rational interval membership."""
    n = 2**m
    ints = range(n, 2 * n)
    two = Fraction(2)
    three = Fraction(3)
    hit_b = {x: visit(x, b) for x in ints}
    hit_c = {y: visit(y, c) for y in ints}
    candidates = []
    for y, times in hit_c.items():
        if times is not None:
            q, t = times
            mult = three**q * two**(-t)
            candidates.append((y, y * mult, (y + 1) * mult))
    grades = {qt[0] for qt in hit_c.values() if qt is not None}
    totals = Counter()
    for x, times in hit_b.items():
        if times is None:
            continue
        qb, tb = times
        xx = Fraction(9 * x + 1, 9)
        yy = xx * three ** (qb + h) * two ** (a - tb) * shift
        direct = {y for y, left, right in candidates if left <= yy < right}
        partners = []
        for qc in grades:
            k = qb + h - qc
            yreal = xx * three**k * shift
            j = yreal.numerator.bit_length() - yreal.denominator.bit_length() - m
            yreal *= two**(-j)
            if yreal < n:
                yreal *= 2
                j -= 1
            assert n <= yreal < 2 * n
            y = int(yreal)
            if hit_c[y] == (qc, tb - a - j):
                partners.append(y)
        assert set(partners) == direct and len(direct) == len(partners)
        totals["locations"] += 1
        totals["partners"] += len(partners)
        totals["multiple"] += len(partners) > 1
        totals["empty"] += not partners
    return totals


def quadrature(d):
    """Composite Simpson integration. The upper tail beyond 9 is <exp(-81)."""
    a = sqrt(d / (1 - d))

    def integrand(u):
        return 2 * u * exp(-u * u) * erf(a * u) ** 2 / sqrt(d)

    n = 120000
    step = 9 / n
    y = (integrand(0) + integrand(9)) * step / 3
    y += sum(
        (2 + 2 * (j % 2)) * integrand(j * step) for j in range(1, n)
    ) * step / 3
    return y, (4 / pi) * atan(sqrt(d))


if __name__ == "__main__":
    assert __debug__
    test = Counter()
    for b, c, a, h in [(1, 1, 0, 0), (1, 5, 4, -1), (5, 1, -4, 1)]:
        for shift in (Fraction(1), Fraction(513, 512), Fraction(62, 65)):
            test += partner_checks(8, b, c, a, h, shift)
    assert all(test[k] > 0 for k in ("partners", "multiple", "empty"))
    print("Exact clock tests", sorted(test.items()))
    for d in (0.0001, 0.05, 0.25, 0.5, 0.9, 0.99, 0.999):
        y, reference = quadrature(d)
        assert abs(y - reference) < 1e-11
        print(d, "integral", y, "profile", reference)
