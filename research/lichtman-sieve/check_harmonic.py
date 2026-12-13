"""Finite integer and rational identities for HARMONIC.md. No sampling."""

from fractions import Fraction
from itertools import product


def words(depth, maximum):
    if depth == 0:
        yield ()
    else:
        for g in range(1, maximum - depth + 2):
            for suffix in words(depth - 1, maximum - g):
                yield (g,) + suffix


def reverse(gaps, y):
    p = y
    r = Fraction(0)
    s = 0
    for i, g in enumerate(gaps):
        p = (p << g) - 3**i
        s += g
        r += Fraction(3**i, 1 << s)
        assert p == (1 << s) * (y - r)
        assert p % 2 == 1
    return p, r, s


def forward(depth, p):
    chronological = []
    for i in reversed(range(depth)):
        p += 3**i
        if p == 0:
            return 0, ()
        g = (p & -p).bit_length() - 1
        assert g > 0
        p >>= g
        chronological.append(g)
    return p, tuple(reversed(chronological))


def check_crossings():
    tested = passages = terms = 0
    for d in range(1, 8):
        used = set()
        for gaps in words(d, 13):
            _, limit, _ = reverse(gaps, 1)
            for y in range(1, int(limit) + 1, 2):
                p, r, s = reverse(gaps, y)
                if p >= 0:
                    continue
                tested += 1
                assert p not in used
                used.add(p)
                assert forward(d, p) == (y, gaps)
                near = -p < 3 ** (d - 1)
                assert near == (r - Fraction(3 ** (d - 1), 1 << s) < y < r)
                passages += int(near)
                for seed in (Fraction(1, 3), Fraction(1), Fraction(5, 2)):
                    total = r + seed * Fraction(3**d, 1 << s)
                    assert 1 / ((1 << s) * (total - y)) == 1 / (-p + 3**d * seed)
                    terms += 1
    return tested, passages, terms


def check_cutoffs():
    cutoff_pairs = 0
    for d in range(1, 10):
        edge = 3 ** (d - 1)
        for n in range(edge + 2, 3 * edge + 1, 2):
            m = n - edge
            m //= m & -m
            assert 3 * m <= n
            assert forward(d, -n)[0] == forward(d - 1, -m)[0]
            cutoff_pairs += 1
    return cutoff_pairs


def check_low_digits():
    rows = labels = 0
    for r in range(4, 14):
        k = r // 4
        numbers = list(range(1, 1 << (r + 1), 2))
        frequency = {}
        for p in numbers:
            remaining = p
            gaps = []
            for j in range(r - 1, r - k - 1, -1):
                remaining += 3**j
                g = (remaining & -remaining).bit_length() - 1
                remaining >>= g
                gaps.append(g)
            key = tuple(gaps)
            frequency[key] = frequency.get(key, 0) + 1
        for key in words(k, r):
            assert frequency[key] == 1 << (r - sum(key))
            rows += 1
        labels += len(numbers)
    return rows, labels


def check_cuts():
    offsets = 0
    for i in range(1, 14):
        for word in product((0, 1), repeat=i):
            positions = [j for j, bit in enumerate(word) if bit]
            q = len(positions)
            b = sum((1 << j) * 3 ** (q - a - 1) for a, j in enumerate(positions))
            for r in range(1, i + 1):
                if any(r - 2 * q - 2 <= j < r for j in positions):
                    continue
                assert b % (1 << r) < (1 << (r - 1))
                assert b // (1 << r) == 0 or (b >> r) % (1 << (i - r))
                assert min(abs((1 << i) * y - b) for y in (1, 2, 3, 17)) >= 1 << (r - 1)
                offsets += 1
    return offsets


if __name__ == "__main__":
    print("negative lifts, first passages, reciprocal identities", check_crossings())
    print("retained cutoff pairs", check_cutoffs())
    print("residue frequencies, odd labels", check_low_digits())
    print("offset/cut pairs", check_cuts())
