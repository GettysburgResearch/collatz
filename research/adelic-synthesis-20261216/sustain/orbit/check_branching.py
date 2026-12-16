"""Finite exact checks for BRANCHING. No claim about limiting probabilities."""

from collections import defaultdict
from math import comb
from random import Random


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def run(x, n):
    count = 0
    for _ in range(n):
        count += x % 2
        x = shortcut(x)
    return x, count


def paired_prefix_check():
    """Force a shared interval after an arbitrary tied odd-displacement prefix."""
    total = 0
    for s in range(2, 9):
        r = 16 * s
        modulus = 1 << r
        levels = defaultdict(list)
        for x in range(1 << s):
            z, q = run(x, s)
            levels[q].append((x, z))
        for q, entries in levels.items():
            for x, z in entries:
                for y, w in entries:
                    if (x - y) % 2 == 0:
                        continue
                    c = (w - z) * (1 << s) - 3**q * (y - x)
                    assert c % 2 and 0 < abs(c) <= 3**s - 2**s
                    a = (x + 2 * y) % (2 * r)
                    m = -c * pow(3, -a - q, modulus) % modulus
                    d = 3**a * m
                    z2, q2 = run(x + d, s)
                    assert q2 == q
                    assert (1 << s) * (z2 - z) == 3 ** (a + q) * m + c
                    assert (z2 - z) % (1 << (r - s)) == 0
                    u, p = run(x, r)
                    v, p2 = run(x + d, r)
                    assert p == p2
                    assert (v - u) * (1 << r) == 3 ** (p - q) * (3 ** (a + q) * m + c)
                    total += 1
    return total


def exponent_check():
    """Check all normalized small corrections and all nonempty exponent bins."""
    total = 0
    for s in range(1, 6):
        r = 16 * s
        modulus = 1 << r
        assert 2 * 3 ** (r // 4 + 2 * s) < modulus
        for start in (0, 2 * r + 1, 4 * r - 3):
            possibilities = defaultdict(list)
            for a in range(start, start + r // 4):
                for q in range(s + 1):
                    factor = pow(3, -a - q, modulus)
                    for c in range(-(3**s), 3**s + 1, 2):
                        m = -c * factor % modulus
                        possibilities[m].append((a, q, c))
            for entries in possibilities.values():
                assert max(t[0] for t in entries) - min(t[0] for t in entries) <= 2 * s
                u = min(a + q for a, q, _ in entries)
                assert len({c // 3 ** (a + q - u) for a, q, c in entries}) == 1
                assert all(c % 3 ** (a + q - u) == 0 for a, q, c in entries)
                total += len(entries)
    return total


def distribution_check():
    """The count in a known hold is binomial and the unused quotient remains free."""
    total = 0
    for h in range(1, 9):
        for m in (-15, -1, 3, 19):
            hist = defaultdict(int)
            for x in range(1 << (h + 4)):
                u, a = run(x, h)
                v, a2 = run(x + m * (1 << h), h)
                assert a2 == a and v - u == 3**a * m
                hist[a, u % 16] += 1
                total += 1
            assert all(hist[a, residue] == comb(h, a)
                       for a in range(h + 1) for residue in range(16))
    return total


def suffix_check():
    """Test (9) before first merger, including negative inputs and offsets."""
    rng = Random(61579)
    total = 0
    for _ in range(3000):
        x = rng.getrandbits(400) - (1 << 399)
        d = rng.choice((-1, 1)) * rng.randrange(1, 4096) * (1 << rng.randrange(13))
        y = x + d
        gap = t = 0
        holds = []
        while t < 320:
            if gap == 0:
                if x == y:
                    assert abs(d) < (1 << t)
                    for e, v, a in holds:
                        assert 3**a < (1 << (t - e))
                        if 4 * a >= v:
                            assert v <= 3 * (t - e)
                        total += 1
                    break
                delta = y - x
                v = (delta & -delta).bit_length() - 1
                if v:
                    x, a = run(x, v)
                    y, a2 = run(y, v)
                    assert a == a2 and y - x == 3**a * (delta >> v)
                    t += v
                    holds.append((t, v, a))
            gap += y % 2 - x % 2
            x, y = shortcut(x), shortcut(y)
            t += 1
    assert total > 1000
    return total


if __name__ == "__main__":
    print("PASS", paired_prefix_check(), "forced shared windows")
    print("PASS", exponent_check(), "admissible exponent records")
    print("PASS", distribution_check(), "hold and unused-quotient samples")
    print("PASS", suffix_check(), "holds before first merger")
