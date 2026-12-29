"""Finite bounds in Width.md. Run with Python 3. No numerical libraries."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import isqrt


def offsets(pairs, start_cap):
    exponents = [2] + [1, 2] * pairs
    caps = [start_cap] + [2, 1] * pairs
    for h in product(*(range(n + 1) for n in caps)):
        if any(y > x + a - 1 for x, y, a in zip(h, h[1:], exponents)):
            continue
        z, scale = 0, 1
        for t, a in zip(h, exponents):
            z = 3 * z + scale * (4 >> t)
            scale <<= a
        yield z, h[-1]


def slices(values, m):
    groups = defaultdict(list)
    for x in values:
        for y in values:
            groups[(x - y) % m].append(x)
    return (tuple(row) for row in groups.values())


def cubes(values, m, marked=()):
    """C_2 through C_7 with counts marked at the base vertex."""
    values = tuple(sorted(x % m for x in values))
    assert len(values) == len(set(values))
    mark = {x % m for x in marked}

    @lru_cache(None)
    def rec(row, depth):
        n = len(row)
        r = sum(x in mark for x in row)
        if n == 1 or depth == 1:
            return ((n * n, r * n),) * depth
        children = [rec(part, depth - 1) for part in slices(row, m)]
        return ((n * n, r * n),) + tuple(
            (sum(x[i][0] for x in children),
             sum(x[i][1] for x in children))
            for i in range(depth - 1)
        )

    out = rec(values, 7)[1:]
    rec.cache_clear()
    return out


def third(values, m):
    """B_{1,3} by signed differences in the cyclic group."""
    values = tuple(x % m for x in values)
    assert len(values) == len(set(values))
    counts = [0] * m
    for x in values:
        for y in values:
            counts[x - y] += 1  # Negative indices implement reduction.
    return sum(n**3 for n in counts)


def fourth_roots(upper, b):
    """Upper bounds on fourth roots of C_2 of the upper intersections."""
    scale = 10000
    table = {}
    for i, j in product((0, 1), repeat=2):
        row = [0] * b
        slices_by_d = defaultdict(list)
        for x in upper[i]:
            for y in upper[j]:
                slices_by_d[(x - y) % b].append(x)
        for d, values in slices_by_d.items():
            count = sum(len(t) ** 2 for t in slices(values, b))
            row[d] = 1 + isqrt(isqrt(count * scale**4))
        table[i, j] = row
    return table, scale


def split(lower, a, upper, b):
    """Two directions. Retain the carry of the first difference."""
    groups = defaultdict(list)
    for x, y in product(lower, repeat=2):
        c, d = divmod(x - y, a)
        groups[d].append((x, (lower[x], lower[y], c % b)))
    profiles = Counter()
    for points in groups.values():
        by_second = defaultdict(list)
        for (x, tag1), (y, tag2) in product(points, repeat=2):
            by_second[(x - y) % a].append((tag1, tag2))
        for row in by_second.values():
            for left, right in product(row, repeat=2):
                tags = left + right
                shift = min(c for _, _, c in tags)
                key = tuple(sorted((i, j, c - shift) for i, j, c in tags))
                profiles[key] += 1
    roots, scale = fourth_roots(upper, b)
    total = 0
    for key, freq in profiles.items():
        for t in range(b):
            factor = freq
            for i, j, c in key:
                factor *= roots[i, j][t - c]
            total += factor
    return (total + scale**4 - 1) // scale**4


def pair(flag):
    a, b = 2 ** (8 - flag), 2 ** (11 + flag)
    lower = {3**7 * (x // 2): flag * h for x, h in offsets(2, 1)}
    upper = [[z // 2 ** (1 - flag) for z, _ in offsets(3, 1 + flag * h)]
             for h in (0, 1)]
    assert all(x % 2 == 0 for x, _ in offsets(2, 1))
    assert flag or all(x % 2 == 0 for x, _ in offsets(3, 1))
    assert len(lower) == len({x % a for x in lower}) == 30
    assert len(upper[0]) == 112 and len(upper[1]) == 112 + 71 * flag
    whole = [x + a * y for x in lower for y in upper[lower[x]]]
    counts = [len(whole), third(whole, a * b), split(lower, a, upper, b)]
    low = cubes(lower, a, [x for x in lower if lower[x]])
    high0 = cubes(upper[0], b)
    high1 = cubes(upper[1], b) if flag else high0
    for r in range(3, 7):
        n, p = low[r - 1]
        counts.append((n - p) * high0[r - 1][0] + p * high1[r - 1][0])
    return counts


def log_hi(n):
    return F((n**10000).bit_length(), 10000)


def main():
    coeffs = [F(1)]
    for s in (2, 2, 2, 2, 2, 3):
        x = coeffs[0]
        tau = x / s + sum(coeffs[1:])
        coeffs = [(1 - tau) / 2, x / (2 * s)] + [y / 2 for y in coeffs[1:]]
    print("coefficients", coeffs, flush=True)
    simple = [x // 2 for x, _ in offsets(2, 1)]
    solo = [len(simple), third(simple, 256)]
    solo += [u for u, _ in cubes(simple, 256)[1:]]
    gamma = F(1584962, 10**6)
    v = F(459431, 10**6)
    eps = F(1, 10**6)
    assert 2**1584962 < 3**1000000 < 2**1584963
    assert 2**459431 * 8**1000000 < 11**1000000 < 2**459432 * 8**1000000
    d, a, w = 2 * gamma - 3, 8 - 5 * gamma, v + gamma - 2
    assert 0 < w < w + 2 * eps < a - 5 * eps and 2 * a < d
    assert v + eps < gamma - 1
    frequencies = [d - 2 * a + 12 * eps, a - w, w + 2 * eps]
    total = F(0)
    for idx, freq in enumerate(frequencies):
        row = solo if not idx else pair(idx - 1)
        assert len(row) == len(coeffs)
        cost = sum(c * log_hi(x) for c, x in zip(coeffs, row))
        print(idx, row, cost, float(cost), flush=True)
        total += freq * cost
    print("upper", total / gamma, float(total / gamma))
    assert total / gamma < F(499418, 1000000)


if __name__ == "__main__":
    main()
