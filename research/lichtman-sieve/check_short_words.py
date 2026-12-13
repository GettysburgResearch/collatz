"""Exact finite controls for the two gap cutoffs in SHORT_WORDS.md."""

from fractions import Fraction
from itertools import combinations


def lengths(depth, total):
    for cuts in combinations(range(1, total), depth - 1):
        starts = (0,) + cuts
        ends = cuts + (total,)
        yield tuple(b - a for a, b in zip(starts, ends))


def decode(gaps):
    j = len(gaps)
    t = sum(gaps)
    b = 0
    position = 0
    for i, g in enumerate(gaps):
        position += g
        b += (3**i) << (t - position)
    modulus = 3**j
    y = b * pow(1 << t, -1, modulus) % modulus
    if y % 2 == 0:
        y += modulus
    assert 0 < y < 2 * modulus
    assert b < y << t
    x, rem = divmod((y << t) - b, modulus)
    assert rem == 0 and 0 < x < (2 << t) and x % 2 == 1
    return x, y, b, t


def run(x, j):
    gaps = []
    for _ in range(j):
        even = 3 * x + 1
        g = (even & -even).bit_length() - 1
        x = even >> g
        gaps.append(g)
    return x, tuple(reversed(gaps))


def test_words():
    checked = 0
    decoded = 0
    shorter = 0
    for j in range(1, 9):
        seen = {}
        last = (7 * j) // 4
        for t in range(j, last + 1):
            for gaps in lengths(j, t):
                x, y, b, _ = decode(gaps)
                assert x not in seen
                assert run(x, j) == (y, gaps)
                seen[x] = t
                if (1 << t) <= 3**j:
                    shorter += 1
                for s in (2, 3, 7):
                    tilted = Fraction((2**s - 1)**j, 1 << (s * t))
                    factor = Fraction(3**s, 2**s - 1)**j
                    assert factor * tilted / (y - Fraction(b, 1 << t))**s == Fraction(1, x**s)
                    checked += 1
        decoded += len(seen)
        for x in range(1, (2 << last), 2):
            _, gaps = run(x, j)
            t = sum(gaps)
            expected = 4 * t <= 7 * j and x < (2 << t)
            assert (x in seen) == expected
            if expected:
                assert seen[x] == t
    return decoded, shorter, checked


def test_no_return():
    checked = 0
    for x in range(1, 1000, 2):
        y, t = x, 0
        lo, hi = x**4, 1
        for j in range(1000):
            current = 4 * t <= 7 * j
            even = 3 * y + 1
            g = (even & -even).bit_length() - 1
            y, t = even >> g, t + g
            if lo <= hi:
                assert current or 4 * t > 7 * (j + 1)
                checked += 1
            lo *= 625
            hi *= 648
    return checked


if __name__ == "__main__":
    print("longer words, shorter words, tilted identities", test_words())
    print("applicable no-return inequalities", test_no_return())
