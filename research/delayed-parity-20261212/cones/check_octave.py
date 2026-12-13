"""Exact small-octave tests for OCTAVE (1).

This compares a parity decoder and direct iteration. All heights here
are deliberately small. No asymptotic conclusion follows.
"""
from math import comb


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def direct(m, x):
    n, grade, strict = x, 0, True
    first_four = 0 if x == 4 else None
    for j in range(1, 10 * m + 1):
        grade += n % 2
        n = shortcut(n)
        if n == 4 and first_four is None:
            first_four = j
        strict = strict and 2 * grade > j
        if j == m:
            native = strict
        if j == m and not native:
            return False, False, False, False
    passes = strict and 2 * grade >= 11 * m
    arrived = first_four is not None
    if passes and not arrived:
        for _ in range(1000):
            n = shortcut(n)
            if n == 4:
                break
        assert n == 4
    return native, strict, passes, passes and arrived


def decoder(m):
    # Each triple represents one length-j parity word with strict majority
    # throughout, input a modulo 2^j, image b on a, and slope numerator p.
    row = [(0, 0, 1, 0)]
    for j in range(m):
        new = []
        for a, b, p, q in row:
            for t in (0, 1):
                u = b + p * t
                odd = u % 2
                if 2 * (q + odd) > j + 1:
                    new.append((a + (t << j), shortcut(u), p * 3 ** odd, q + odd))
        row = new
    present, strict, candidates = set(), set(), set()
    for a, b, p, grade in row:
        x = (1 << m) + a
        present.add(x)
        y = b + p
        r = 2 * grade - m
        for _ in range(9 * m):
            if y & 1:
                r += 1
                y = (3 * y + 1) >> 1
            else:
                r -= 1
                y >>= 1
            if r == 0:
                break
        if r:
            strict.add(x)
            if r >= m:
                candidates.add(x)
    return present, strict, candidates


def check(m):
    true_sets = [set() for _ in range(4)]
    for x in range(2 ** m, 2 ** (m + 1)):
        result = direct(m, x)
        for values, contains in zip(true_sets, result):
            if contains:
                values.add(x)
    assert decoder(m) == tuple(true_sets[:3])
    assert len(true_sets[0]) == comb(m - 1, (m - 1) // 2)
    return [len(v) for v in true_sets]


if __name__ == "__main__":
    print("m native strict10m passes already_at_four_by_10m")
    for size in range(2, 17):
        print(size, *check(size))
