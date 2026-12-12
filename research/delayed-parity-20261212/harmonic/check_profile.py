"""Exact finite controls for PROFILE.md and SHORT_SUFFIX.md. Run with python3 -B check_profile.py.

All harmonic quantities use a common denominator. Binomial mass and tail
use a common power of two. No analytic limit is tested.
"""
from math import comb, lcm

from check_current import require, step


def suffix_test(y, length):
    """Exact strict excess test, with no floating point threshold."""
    excess = 0
    for _ in range(length):
        excess += 2 * (y & 1) - 1
        y = step(y)
    return int(excess ** 3 > length ** 2)


def check_profile(a, b, N):
    """Test (6) with cutoff B=a/b and several terminal functions."""
    high = a * (1 << N) // b + 1
    unit = lcm(*range(1, 2 * high + 1))
    states = list(range(high + 1))
    grades = [0] * (high + 1)
    checks = 0
    edges = [0, 0]
    lengths = (2, 3, 8)
    forcing = [[] for _ in range(2 + len(lengths))]
    for n in range(N + 1):
        direct = [[0] * (n + 1) for _ in forcing]
        rhs = [[0] * (n + 1) for _ in forcing]
        for x in range(1, high + 1):
            if states[x] <= 2:
                continue
            h = grades[x]
            d = b * 3 ** h
            inside = d * x <= a * (1 << n)
            odd_weight = 3 * (unit // (2 * x - 1)) if x % 3 == 2 else 0
            diff = odd_weight - unit // (2 * x)
            edge = not inside and d * (2 * x - 1) <= a * (1 << (n + 1))
            s = 2 * (states[x] & 1) - 1
            if edge and odd_weight and n < N:
                edges[int(s > 0)] += 1
            suffixes = tuple(suffix_test(states[x], l) for l in lengths)
            for idx, f in enumerate((1, s) + suffixes):
                if inside:
                    direct[idx][h] += f * (unit // x)
                    rhs[idx][h] += f * diff
                if edge:
                    rhs[idx][h] += f * odd_weight
        if n == 0:
            base = [v[0] for v in direct]
        for idx in range(len(forcing)):
            for k in range(n + 1):
                expected = comb(n, k) * base[idx]
                for j, row in enumerate(forcing[idx]):
                    for h, value in enumerate(row):
                        if 0 <= k - 1 - h <= n - 1 - j:
                            expected += ((1 << (j + 1)) * value
                                         * comb(n - 1 - j, k - 1 - h))
                require((1 << n) * direct[idx][k] == expected)
                checks += 1
            forcing[idx].append(rhs[idx])
        for x in range(1, high + 1):
            grades[x] += states[x] & 1
            states[x] = step(states[x])
    return checks, edges


def check_stopping(high, n):
    """Verify telescoping in (4) on a fixed sample, grade by grade."""
    mass = [[comb(t, k) for k in range(t + 1)] for t in range(n + 1)]
    checks = 0
    for x in range(1, high + 1):
        h, y, j = 0, x, 0
        delta = [0] * (n + 1)
        while j < n and y > 2:
            s = 2 * (y & 1) - 1
            for k, c in enumerate(mass[n - 1 - j]):
                delta[k + h + 1] += s * (1 << j) * c
            h += y & 1
            y = step(y)
            j += 1
        for k, value in enumerate(delta):
            tail = sum(mass[n - j][max(k - h, 0):])
            require(value == (1 << j) * tail - sum(mass[n][k:]))
            checks += 1
    return checks


if __name__ == '__main__':
    tests = [check_profile(a, b, 9)
             for a, b in [(1, 4), (1, 1), (2, 1), (7, 2),
                          (9, 8), (17, 4), (31, 5), (19, 4), (31, 4)]]
    edges = [sum(e[i] for _, e in tests) for i in range(2)]
    require(min(edges) > 0)
    print("Transported harmonic identities:", sum(c for c, _ in tests))
    print("Nonzero edge terms by sign:", edges)
    print("Stopped binomial identities:",
          sum(check_stopping(256, n) for n in [1, 2, 6, 17, 31, 53]))
