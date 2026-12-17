"""Exact finite identities behind PROFILE.md. Run with python3 -B check_profile.py."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb

from check_diagonal import legal
from check_transfer import require, shortcut, strict


@lru_cache(None)
def binary(y, k, n):
    """Enumerate positive inverse shortcut words. Keys are (x, intercept)."""
    if k < 0 or n < k:
        return Counter()
    if n == 0:
        return Counter({(y, F(0)): 1})
    result = Counter()
    for (x, z), mass in binary(2 * y, k, n - 1).items():
        result[x, z / 2] += F(1, 2) * mass
    if y % 3 == 2:
        for (x, z), mass in binary((2 * y - 1) // 3, k - 1, n - 1).items():
            result[x, (3 * z + 1) / 2] += F(3, 2) * mass
    return result


@lru_cache(None)
def filtered(v, j, m):
    result = Counter()
    for s in range(j, m + 1):
        for p, z, x in legal(v, j, s):
            if strict(p):
                result[x << (m - s), z] += F(3**j, 1 << m)
    return result


def record_split(y, k, n):
    table = Counter()
    for d in range(k + 1):
        for s in range(d, n + 1):
            for p, z, v in legal(y, d, s):
                values = [0] + [4 * u - 7 * r for r, u in enumerate(p, 1)]
                if any(value <= values[-1] for value in values[:-1]):
                    continue
                factor = F(3**d, 1 << s)
                for (x, b), mass in filtered(v, k - d, n - s).items():
                    table[x, z + factor * b] += factor * mass
    return table


def rows():
    cells = count = 0
    for n in range(11):
        for k in range(n + 1):
            for y in range(1, 10):
                direct = binary(y, k, n)
                require(direct == record_split(y, k, n), y, k, n)
                for (x, z), v in direct.items():
                    require(v == F(3**k, 1 << n))
                    require(v * x + z == y)
                    count += 1
                cells += 1
    return cells, count


def filter_check():
    count = 0
    for j in range(1, 27):
        for m in range(1, 33):
            def geom(s):
                if s < j:
                    return F(0)
                return F(comb(s - 1, j - 1), 1 << s)

            def binomial(t):
                if t < j:
                    return F(0)
                return F(comb(t, j), 1 << t)

            def diff(f, x, order):
                return sum((-1)**i * comb(order, i) * f(x - i)
                           for i in range(order + 1))

            for order in range(5):
                actual = sum(diff(geom, s, order) / (1 << (m - s))
                             for s in range(j, m + 1))
                require(actual == diff(binomial, m, order), j, m, order)
                count += 1
    return count


def cycle():
    """Compare (6) and (14) with forward counts, including boundary conventions."""
    cells = count = 0
    for n in range(2, 17):
        for N in (3, 4, 5, 8, 11, 25, 38):
            truth = Counter()
            for x in range(N, 4 * N):
                y, q = x, 0
                for _ in range(n):
                    y, q = shortcut(y), q + y % 2
                truth[y, q] += 1
            for k in range(n + 1):
                for y in (1, 2):
                    def term(v, j, h):
                        if j < 0 or h < j:
                            return F(0)
                        delta = F(N * 3**j, 1 << h)
                        return sum(m for (_, b), m in binary(v, j, h).items()
                                   if v - 4 * delta < b <= v - delta) / (3 * delta)

                    direct = term(y, k, n)
                    side_length = 2 if y == 1 else 1
                    side = sum(term(4, k - m, n - 2 * m - side_length)
                               for m in range(k + 1))
                    require(direct == side == F(truth[y, k], 3 * N),
                            n, N, k, y, direct, side)
                    cells += 1
                    count += truth[y, k]
    return cells, count


if __name__ == "__main__":
    r, w = rows()
    print(f"Binary rows: {r}, legal words: {w}")
    print(f"Exact binomial difference filters: {filter_check()}")
    c, m = cycle()
    print(f"Cycle cells: {c}, starts reaching the tested endpoints: {m}")
