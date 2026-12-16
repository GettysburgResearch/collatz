"""Rational bounds for LEVELS.md. Uses only Python's standard library."""

from fractions import Fraction as F
from itertools import product
from math import comb


def log_bracket(x, count=70):
    x = F(x)
    assert x >= 1
    y = (x - 1) / (x + 1)
    a = 2 * sum(y ** (2 * i + 1) / (2 * i + 1) for i in range(count))
    return a, a + 2 * y ** (2 * count + 1) / ((2 * count + 1) * (1 - y * y))


def exp_neg(x, n=26):
    """Lower and upper Taylor bounds on exp(-x)."""
    assert 0 <= x <= 5 and n % 2 == 0
    total = term = F(1)
    for i in range(1, n + 1):
        term *= -x / i
        total += term
    return total - term, total


def ln1p_upper(x):
    assert 0 <= x < F(1, 2)
    return sum((-1) ** (i + 1) * x**i / i for i in range(1, 12))


def pressure(s, n=512):
    """Bound the one-step continuation integral using upper sums."""
    total, scale = 0, 10**10
    for lo, hi in ((F(2, 3), F(3, 4)), (F(3, 4), F(1))):
        width = (hi - lo) / n
        for i in range(n):
            u = lo + i * width
            if lo == F(2, 3):
                g = (1 + F(21, 10) * exp_neg(s * u)[1]
                     / (1 + F(3, 2) * exp_neg(2 * s * u / 3)[0]))
            else:
                g = 1 + F(5, 4) * exp_neg(s * u / 3)[1]
            value = width * ln1p_upper(exp_neg(s * u / 2)[1] * g) / u
            total += (scale * value).__floor__() + 1
    return F(total, scale) / log_bracket(2)[0]


def check_transfer():
    """Compare short unweighted occupancy histograms to the exact majorant."""
    checks = 0
    for length in range(1, 9):
        for word in product((0, 1), repeat=length):
            starts = {(0, 0): 1}
            for b in word:
                updated = {}
                for (h, cost), mass in starts.items():
                    for end in range(h + b + 1):
                        k = end, cost + int(end > 0)
                        updated[k] = updated.get(k, 0) + mass
                starts = updated
            rises = sum(word)
            for k in range(length + 1):
                bound = comb(rises + k - 1, k) if rises else int(k == 0)
                assert sum(v for (_, c), v in starts.items() if c == k) <= bound
                checks += 1
    return checks


def check_constants():
    lo2, hi2 = log_bracket(2)
    lo3, hi3 = log_bracket(3)
    assert hi3 / lo2 - 1 < F(585, 1000)
    assert lo3 / hi2 - 1 > F(1, 2)
    e1 = exp_neg(F(1))[1]
    e15 = exp_neg(F(3, 2))[1]
    e2 = exp_neg(F(2))[1]
    assert F(7, 2) * F(5, 4) * e15 < 1
    assert F(49, 10) * F(3, 2) * e2 < 1
    assert 1 + F(5, 4) * e1 < F(3, 2)
    assert 1 + F(7, 5) * F(3, 2) * e2 / (1 + F(3, 2) * e2) < F(5, 4)
    assert 3 * e15 < 1
    rows = [
        (4, F(3), F('0.1464'), F('0.2'), F('0.05845'),
         F('0.1324'), F('0.919'), F('0.221')),
        (6, F('5.116201'), F('0.06645'), F('0.1'), F('0.0263'),
         F('0.0569'), F('0.9636'), F('0.2317')),
    ]
    for s, a, p, t, c, cap, ratio, gap in rows:
        bound = pressure(s)
        assert bound < cap
        exponent = (F(585, 1000) * log_bracket(1 / (1 - t))[1]
                    + p * log_bracket(1 / t)[1])
        assert max(exponent, cap + s * c) < lo3 / a
        assert 1 - 2 * lo2 * c < ratio
        assert 1 / (6 * lo2) - c / 3 < gap
        print(f's={s}  pressure < {float(bound):.9f} (up to display rounding)')
        print(f'  occupation rate bound {float(exponent):.9f}, limit {float(lo3/a):.9f}')


if __name__ == '__main__':
    print('finite transfer comparisons', check_transfer())
    check_constants()
