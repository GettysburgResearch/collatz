"""Exact finite tests for Aliasing. No checks of imported asymptotics."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


@lru_cache(None)
def count(y, n, h):
    if n == 0:
        return int(h == 0)
    total = 0
    for e in range(h + 1):
        z = (y << (e + 1)) - 1
        if z % 3 == 0:
            total += count(z // 3, n - 1, h - e)
    return total


def test_count(k_max):
    # All raw preimages, including stays and even launches.
    layers = {-1: 0}
    tests = 0
    for k in range(1, k_max + 1):
        new = {}
        for y, e in layers.items():
            new[2 * y] = e + 1
            if (2 * y - 1) % 3 == 0:
                new[(2 * y - 1) // 3] = e
        layers = new
        hist = Counter(layers.values())
        for e in range(k + 1):
            assert hist[e] <= comb(k, e)
            assert hist[e] == sum(count(-1, k - e, e - j)
                                  for j in range(e + 1))
            n = min(k - e, e // 2)
            assert hist[e] >= count(-1, n, e)
            tests += 1
    return tests, len(layers)


def test_lifts(k_max):
    checked = 0
    for k in range(1, k_max + 1):
        mod = 1 << k
        seen = set()
        for x in range(mod):
            z, q, word, w, even = x, 0, 0, Fraction(), Fraction()
            for j in range(k):
                bit = z % 2
                q += bit
                word += bit << j
                delta = Fraction(1 << j, 3**q)
                if bit:
                    w += delta
                else:
                    even += delta
                z = step(z)
            seen.add(word)
            slope = Fraction(3**q, mod)
            assert (z + 1) / slope == x + 1 + even
            for lift in (-2, -1, 0, 1):
                a = b = x + lift * mod
                for _ in range(k):
                    b = step(b)
                assert b == slope * (a + w)
                assert b == z + lift * 3**q
                assert (b + 1 > 0) == (a >= 0)
                if a < -mod:
                    assert (b + 1) / slope <= -mod
                checked += 1
        assert len(seen) == mod
    return checked


if __name__ == "__main__":
    for x in range(1, 16):
        for _ in range(100):
            if x == 1:
                break
            x = step(x)
        assert x == 1
    print("signed lift checks:", test_lifts(13))
    checks, size = test_count(30)
    print("clock cells:", checks, "depth-30 launches:", size)
