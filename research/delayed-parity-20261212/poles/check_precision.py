"""Exact finite-array identities in PRECISION (1).

The cutoff tail is included as a separately computed array. No
asymptotic bound or rate at these small widths is being tested.
"""

from collections import Counter
from fractions import Fraction as Q
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def mass_table(bound, n):
    rows = [Counter() for _ in range(bound + 1)]
    for x in range(1, bound + 1):
        rows[x] = rows[x - 1].copy()
        y, h = x, 0
        for t in range(n + 1):
            if y == 1:
                rows[x][t, h] += 1
                break
            h += y % 2
            y = step(y)
    return rows


def accumulate(dst, row, factor, j, h, deadline):
    for (t, q), count in row.items():
        if j + t <= deadline:
            dst[j + t, h + q] += factor * count


def verify(x, y, n, rows):
    lower, upper = Counter(), Counter()
    cells = 0
    for j in range(n + 1):
        for h in range(j + 1):
            w = Q(x * 3**h, 2**j)
            target = lower if 3 * w <= 2 * y else upper
            factor = Q(comb(j, h), 2**j) / w
            floor = w.numerator // w.denominator
            if target is lower:
                assert 3 * w // 2 <= y
            accumulate(target, rows[floor], factor, j, h, n)
            if j < n:
                accumulate(target, rows[w // 2], -factor, j + 1, h, n)
                accumulate(target, rows[3 * w // 2], -factor / 3, j + 1, h + 1, n)
            cells += 1
    actual = rows[x]
    for key in set(lower) | set(upper) | set(actual):
        assert lower[key] + upper[key] == Q(actual[key], x)
    return cells


if __name__ == "__main__":
    assert __debug__
    n = 11
    rows = mass_table(100 * 3**n // 2**n, n)
    count = sum(verify(x, y, n, rows) for x in range(5, 101)
                for y in {4, max(4, x // 2), x - 1})
    print(f"{count} width cells, exact recursion through shortcut time {n}")
