"""Finite controls for separated records, simultaneous joins and arrivals."""

from collections import Counter
from fractions import Fraction
from itertools import product


def block_check(width, ds, ks, phase):
    period = 2 ** (max(ds) + width)
    mask = 2**width - 1
    counts = Counter()
    offsets = [int(3**k * phase) for k in ks]
    for n in range(period):
        blocks = tuple(((n * 3**k + b) >> d) & mask
                       for k, d, b in zip(ks, ds, offsets))
        counts[blocks] += 1
    assert len(counts) == 2 ** (width * len(ks))
    assert len(set(counts.values())) == 1
    return period


def endpoint(x, h):
    grade = 0
    for _ in range(h):
        odd = x % 2
        x = (3**odd * x + odd) // 2
        grade += odd
    return x, grade


def test_joins(h):
    period = 2**h
    count = 0
    for n in range(period):
        first = [endpoint(n + delta + period, h) for delta in range(-2, 3)]
        second = [endpoint(n + delta + 8 * period, h) for delta in range(-2, 3)]
        for (x, p), (y, q) in zip(first, second):
            assert p == q and y == x + 7 * 3**p
        assert (len(set(first)) == 1) == (len(set(second)) == 1)
        count += len(set(first)) == 1
    assert 0 < count < period
    return count


def test_arrivals():
    tests = 0
    for m in range(4, 11):
        for y in range(2**m + 1, 2 ** (m + 1), 2):
            for h in range(1, 65):
                z, q = endpoint(y, h)
                if not (2**m <= z < 2 ** (m + 1)):
                    continue
                b = z - y * Fraction(3**q, 2**h)
                assert (3 * y + 1) * b >= z
                assert 8 * b > 1
                tests += 1
    assert tests > 1000
    return tests


if __name__ == "__main__":
    assert __debug__
    count = sum(block_check(w, ds, ks, phase)
                for (w, ds, ks), phase in product(
                    [(3, [0, 4, 9], [0, 3, 6]),
                     (2, [0, 3, 6, 9], [0, 2, 4, 6]),
                     (4, [0, 5, 10], [0, 3, 6])],
                    [Fraction(0), Fraction(1, 3), Fraction(16, 17)]))
    print("Binary records", count)
    print("Five-input mergers on the 12-bit period", test_joins(12))
    print("Same-octave arrival segments", test_arrivals())
