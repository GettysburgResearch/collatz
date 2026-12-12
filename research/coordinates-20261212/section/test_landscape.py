"""Exact small checks on the residue slides and first contraction windows."""

from collections import defaultdict
from math import comb


def walk(start, length):
    bits = []
    y = start
    for _ in range(length):
        bit = y & 1
        bits.append(bit)
        y = (3**bit * y + bit) // 2
    return y, bits


def slides(n):
    period = 2**n
    words = set()
    groups = defaultdict(list)
    for l in range(period):
        y, bits = walk(l, n)
        words.add(tuple(bits))
        q = sum(bits)
        modulus = 3**q
        ones = [j for j, b in enumerate(reversed(bits), 1) if b]
        numerator = sum(3**i * 2**(n-j) for i, j in enumerate(ones))
        assert period * y == modulus * l + numerator
        z = numerator * pow(period, -1, modulus) % modulus
        circle = period * modulus
        assert modulus * l == (period * z - numerator) % circle
        groups[q].append((l, z, numerator))
    assert len(words) == period
    checks = 0
    for q, data in groups.items():
        modulus = 3**q
        assert len(data) == comb(n, q)
        for length in sorted({1, period // 2, period - 1, period // 3 + 1}):
            for l, z, numerator in data:
                yes = moved = changes = 0
                for s in range(period):
                    inside = (l - s) % period < length
                    approximate = ((period * z - modulus * s) %
                                   (modulus * period) < modulus * length)
                    yes += inside
                    moved += approximate
                    changes += inside != approximate
                    checks += 1
                assert yes == moved == length
                assert changes * modulus <= 2 * numerator + 2 * modulus
    return checks


def stops(k, x):
    width = 2**k
    grades = {}
    by_date = defaultdict(set)
    for offset in range(width):
        y = x + offset
        q = n = 0
        while 3**q * width > 2**n:
            bit = y & 1
            y = (3**bit * y + bit) // 2
            q += bit
            n += 1
            assert n <= 500
        assert grades.setdefault(n, q) == q
        by_date[n].add(y)
        assert 3**q * width <= 2**n < 2 * 3**q * width
        error = 2**n * y - 3**q * x
        assert 0 <= 3 * error <= (3 + n) * 2**n
    for n, endpoints in by_date.items():
        assert 3 * (max(endpoints) - min(endpoints)) <= n + 3
    return width


if __name__ == "__main__":
    print("slide membership checks", sum(slides(j) for j in range(1, 10)))
    print("first contractions", sum(stops(k, x)
          for k in range(1, 10) for x in (1, 5, 27, 101, 2**400 + 7539)))
