#!/usr/bin/env python3
"""Exact finite audits for RANK_SUMS.md. No nontrivial cycle is assumed."""

from math import gcd


def diameter(values):
    return max(values) - min(values) if values else 0


def ranges(limit=80):
    # k = floor(sigma * u). Exact endpoints are extremal for shift ranges:
    # E consists of 0 < e < u/2 - k and L of u/2 <= l < u-k.
    # For nonintegral sigma*u one uses even smaller sets.
    comparisons = 0
    for u in range(2, limit + 1):
        for k in range(u):
            def spread_bounds(shifts):
                # Bounds for the diameter of marks in a band. The choices
                # within the binary arc may be arbitrary and independent.
                if not shifts:
                    return [0] * u
                a, b = min(shifts), max(shifts)
                assert 0 <= a <= b < u - k
                return [int(a <= j <= b + k) for j in range(u)]

            late = spread_bounds(range((u + 1) // 2, u - k))
            early = spread_bounds(range(1, (u - 2 * k + 1) // 2))
            for p in range(max(k + 1, u // 2 + 1), u):
                triples = spread_bounds(range(u - p, u - k))
                for j, h in enumerate(triples):
                    radix = 2 << (j >= u - p)
                    assert 3 * h < radix
                    if 2 * k < u:
                        assert early[j] + 3 * late[j] < radix
                    comparisons += 1
    return comparisons


def scaled_lifts(u, p, d):
    """Generate the exact rational cycle and check its lift identities."""
    n = u + p
    denom = 2**n - 3**u
    assert denom > 0
    rank = [(i * p) % u for i in range(u + 1)]
    A = [(i * n) // u - d[r] for i, r in enumerate(rank)]
    if any(b <= a for a, b in zip(A, A[1:])):
        return False
    k = max([0] + [j for j, defect in enumerate(d) if defect])
    K, R = [0] * u, [0] * u
    y = y0 = sum(3 ** (u - 1 - i) * 2 ** A[i] for i in range(u))
    for i, r in enumerate(rank[:-1]):
        assert y > 0 and y % 2 == 1
        R[r] = 2 >> d[r]
        K[r] = R[r] * y
        y, rem = divmod(3 * y + denom, 1 << (A[i + 1] - A[i]))
        assert rem == 0
    assert y == y0

    def shift(v, j, l):
        if j >= l:
            return v[j - l]
        assert v[j - l] % 2 == 0
        return v[j - l] // 2

    for j in range(u):
        r = (j + p) % u
        radix = 2 << (j >= u - p)
        marks = []
        for l in range(u - k):
            x, z = shift(K, j, l), shift(K, r, l)
            b = shift(R, j, l)
            assert radix * z == 3 * x + denom * b
            assert b in (1, 2)
            if j < l:
                assert b == 1 and x % 2 == 1
            if j > k + l:
                assert b == 2
            marks.append(b)
        assert 3 * diameter(marks[u - p:]) < radix
        if 2 * k < u:
            early = marks[1:(u - 2 * k + 1) // 2]
            late = marks[(u + 1) // 2:]
            assert diameter(early) + 3 * diameter(late) < radix
    return True


def scaled_cycles(limit=14):
    count = 0
    for u in range(2, limit + 1):
        for p in range(u // 2 + 1, u):
            if gcd(p, u) != 1 or 2 ** (u + p) <= 3**u:
                continue
            for mask in range(1 << (p - 1)):
                d = [0] + [(mask >> j) & 1 for j in range(u - 1)]
                count += scaled_lifts(u, p, d)
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print("Phase and parameter checks:", ranges())
    print("Scaled rational cycles:", scaled_cycles())
