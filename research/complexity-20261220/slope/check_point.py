"""Exact arithmetic underlying POINT.md. No asymptotic claims in this test."""
from collections import Counter
from fractions import Fraction
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def ceil(v):
    return -(-v.numerator // v.denominator)


def first(x, y):
    start = x
    t = g = 0
    seen = set()
    while x != y:
        assert x not in seen
        seen.add(x)
        g += x & 1
        x = step(x)
        t += 1
        assert t < 10000
    rho = Fraction((1 << t) * y, 3**g * start)
    assert 1 <= rho < Fraction(17, 10)
    return t, g, rho


def binomial(n, i):
    return Fraction(comb(n, i), 1 << n)


def direct_rows(t, j, a, b, height, target, cut):
    """Enumerate (d,i,x) in (11), omitting the asymptotic central cut."""
    rows = Counter()
    for d in cut:
        s = t - d
        for i in range(max(0, j - d), min(s, j) + 1):
            width = height * Fraction(1 << d, 3**(j - i))
            term = binomial(s, i) / (width * (b - a))
            for x in range(ceil(a * width), ceil(b * width)):
                z = x
                q = 0
                for _ in range(d):
                    q += z & 1
                    z = step(z)
                if z == target and q + i == j:
                    rows[d, i, x] += term
    return rows


def laps(t, j, a, b, height, target, cut):
    """Instead enumerate x first and generate the allowable laps by (12)."""
    rows = Counter()
    # At d the largest feasible i is min(j,t-d).
    max_width = max(height * Fraction(1 << d, 3**max(0, j - t + d)) for d in cut)
    for x in range(1, ceil(b * max_width)):
        tau, g, rho = first(x, target)
        linear = target / (rho * height)
        lap = 0
        while linear >= a:
            d = tau + 2 * lap
            i = j - g - lap
            if linear < b and d in cut and 0 <= i <= t - d:
                # Here linear is 2^u. Check the integer and weight formula.
                assert linear == Fraction(3**(j - i) * x, 1 << d) / height
                rows[d, i, x] += linear * binomial(t - d, i) / (x * (b - a))
            lap += 1
            linear *= Fraction(3, 4)
    return rows


def check_rows():
    tests = [
        (41, 24, Fraction(1), Fraction(2), Fraction(1, 4), range(23, 25)),
        (52, 32, Fraction(1), Fraction(2), Fraction(1, 8), range(29, 33)),
        (24, 12, Fraction(1), Fraction(2), Fraction(1, 8), range(4, 13)),
        (23, 11, Fraction(1), Fraction(2), Fraction(1, 16), range(5, 13)),
        (22, 13, Fraction(5, 4), Fraction(7, 4), Fraction(5, 27), range(6, 13)),
        (22, 10, Fraction(1), Fraction(2), Fraction(4, 3), range(5, 10)),
    ]
    total = 0
    for t, j, a, b, height, cut in tests:
        for target in (1, 2):
            direct = direct_rows(t, j, a, b, height, target, cut)
            other = laps(t, j, a, b, height, target, cut)
            assert direct == other
            total += len(direct)
    # For x=y=1, no positive lap is eligible. The extension to all
    # congruent exponents has a spurious answer at lap -1 without (7).
    _, _, rho = first(1, 1)
    u0 = 1 / (rho * Fraction(4, 3))
    assert u0 < 1 and u0 * Fraction(4, 3) == 1
    assert total > 100
    return total


def check_ordinary():
    """Check the ordinary cutoff by exhaustive integer operations."""
    total = 0
    for n in range(6, 16):
        k = 0
        while 4**(k + 1) <= 3**(k + 1) * 2**(2 * n):
            k += 1
        for x in range(2**n, 2**(n + 1)):
            y = x
            count = 0
            for _ in range(k):
                count += y & 1
                y = step(y)
            if k - 2 * count < 3:
                continue
            assert 9 * 3**count * x < (4 << k)
            assert y in (1, 2)
            t, q, rho = first(x, y)
            assert (k - t) % 2 == 0 and count - q == (k - t) // 2
            lap = count - q
            linear = Fraction(y, 1) / rho * Fraction(3, 4)**lap
            assert linear == Fraction(x * 3**count, 1 << k)
            total += 1
    assert total
    return total


if __name__ == "__main__":
    print("Matched cut terms", check_rows())
    print("Accepted ordinary starts", check_ordinary())
