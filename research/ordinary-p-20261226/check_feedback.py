"""Finite checks for AffineFeedback.md. Uses only Python and positive T."""
import itertools
from collections import defaultdict


def trajectory(x, steps):
    word = 0
    for i in range(steps):
        word |= (x & 1) << i
        x = (3 * x + 1) // 2 if x & 1 else x // 2
    return word


def word(dates):
    return sum(1 << i for i in dates)


def offset(dates):
    p = 0
    for i in dates:
        p = 3 * p + (1 << i)
    return p


def nonlinear():
    B, M = 2**14, 3**9
    src = [(0, 1, 2, 6, 7, 8, 9, 11, 12), (1, 3, 4, 5, 6, 8, 9, 10, 13)]
    dst = [(1, 4, 5, 6, 7, 8, 9, 10, 11), (0, 5, 6, 7, 8, 9, 10, 11, 13),
           (4, 5, 6, 7, 8, 9, 10, 11, 13)]
    assert list(map(offset, src + dst)) == [61531, 78026, 114002, 212417, 310832]
    rows = cells = 0
    for m in range(1, 13):
        mod = B**m
        weights = [-pow(M, -1 - j, mod) * B**j % mod for j in range(m)]
        v = 150886 * sum(weights) % mod
        for row in itertools.product(range(2), repeat=m):
            x = mod + sum(w * offset(src[b]) for w, b in zip(weights, row)) % mod
            assert trajectory(x, 14 * m) == sum(word(src[b]) << (14 * i)
                                                  for i, b in enumerate(row))
            wout = trajectory(x + v, 14 * m)
            prev = 0
            for b in row:
                assert wout % B == word(dst[1 + b - prev])
                assert wout & 1 == (b == prev)
                assert wout >> 1 & 1 == prev * (1 - b)
                prev = b
                wout >>= 14
                cells += 1
            rows += 1
    print("translated rows", rows, "cells", cells)


def small_symmetries():
    # All odd affine self-maps for each two-letter alphabet of 2-bit blocks.
    # A permutation is fixed by images of two source points up to the
    # valuation of their difference. Enumerate every lift of that slope.
    k, m = 2, 6
    mod = 1 << (k * m)
    E = {trajectory(x, k * m): x % mod for x in range(1, mod + 1)}
    assert len(E) == mod
    results = {}
    for a, b in itertools.combinations(range(4), 2):
        X = {E[sum(c << (k * i) for i, c in enumerate(row))]: row
             for row in itertools.product([a, b], repeat=m)}
        x, y = list(X)[0], list(X)[1 << (m - 1)]
        d = (x - y) & -(x - y)
        n = mod // d
        inv = pow((x - y) // d, -1, n)
        accepted = set()
        for s, t in itertools.permutations(X, 2):
            if (s - t) % (2 * d) != d:
                continue
            for u in range((s - t) // d * inv % n, mod, n):
                v = (s - u * x) % mod
                if not all((u * j + v) % mod in X for j in X):
                    continue
                accepted.add((u, v))
                out = defaultdict(set)
                for j, row in X.items():
                    dest = X[(u * j + v) % mod]
                    for c, e in zip(row[:m-4], dest[:m-4]):
                        assert c.bit_count() == e.bit_count()
                        out[c].add(e)
                assert all(len(S) == 1 for S in out.values())
                assert all(c in out[next(iter(S))] for c, S in out.items())
        assert (1, 0) in accepted
        results[a, b] = len(accepted)
    print("symmetries", results)


if __name__ == "__main__":
    assert __debug__
    nonlinear()
    small_symmetries()
