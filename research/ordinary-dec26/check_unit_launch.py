"""Finite arithmetic checks for UnitLaunch.md."""

from fractions import Fraction
from itertools import combinations


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def intercept(bits):
    a = 0
    for i, b in enumerate(bits):
        a = (3 * a + (1 << i)) if b else a
    return a


def words(k, q):
    for pos in combinations(range(k), q):
        yield tuple(int(j in pos) for j in range(k))


def rising(bits):
    return all(3 ** sum(bits[:j]) > 1 << j for j in range(1, len(bits) + 1))


def parity_test():
    values = [intercept(w) for w in words(10, 3)]
    assert {v % 81 for v in values} == {j for j in range(81) if j % 3}
    runs = 0
    for s in range(1, 9):
        for x in range(1, (2 << s) + 1):
            y = next(y for y in range(16 << s, 24 << s)
                     if y % 3 and (x - y) % (2 << s) == 0)
            c = next(v for v in values if (1024 * y - v) % 81 == 27)
            z = (1024 * y - c) // 27
            assert z % 3 and z.bit_length() == 10 + s
            for _ in range(10):
                z = shortcut(z)
            assert z == y
            for _ in range(s):
                x = shortcut(x)
                z = shortcut(z)
            assert x % 2 == z % 2
            runs += 1
    return runs


def certificate():
    values = [intercept(w) for w in words(7, 5) if rising(w)]
    assert values == [211, 227, 259, 251, 283, 287, 319]
    z = sorted(((c + u * 243) * pow(2, -16, 729)) % 729
               for c in values for u in (1, 2))
    assert z == [52, 59, 118, 196, 250, 295, 368, 446, 493, 545, 604, 611, 682, 689]
    assert max(b - a for a, b in zip(z, z[1:] + [z[0] + 729])) == 92
    assert pow(2, 486, 729) == 1
    return values


def clock(s, h):
    products = [h * 3 ** q / (1 << j) for j in range(s + 1) for q in range(j + 1)]
    eta = min([Fraction(1, 4)] + [(1 - x) / 2 for x in products if x < 1])
    for k in range(16 - s, 100000, 486):
        lo, hi = 0, k + 10
        while lo < hi:
            mid = (lo + hi) // 2
            if 3 ** mid > h * (1 << k):
                hi = mid
            else:
                lo = mid + 1
        q = lo
        if (q >= 5 and k - q >= 2 and 3 ** q < h * (1 << k) * (1 + eta)
                and 8 * (s + k) < eta * (1 << (s + k - 1))):
            return k, q
    raise AssertionError("finite test range exhausted")


def build(x, s, k, q, values):
    a = 3 ** (q - 5)
    c = a - 2 ** (q - 5)
    y = c * pow(2, 7 - k, a) % a
    y += a * ((x - y) * pow(a, -1, 1 << s) % (1 << s))
    step = a << s
    lower = (11 * 243 * step + 19) // 20
    y += (lower - y + step - 1) // step * step
    for _ in range(97):
        v = ((y << (k - 7)) - c) // a
        assert a * v + c == y << (k - 7)
        for b in values:
            if (128 * v - b) % 729 in (243, 486):
                z = (128 * v - b) // 243
                assert z.bit_length() == k + s and z % 3
                return z
        y += step
    raise AssertionError("residue circle missed")


if __name__ == "__main__":
    values = certificate()
    runs = 0
    for s, h in ((1, Fraction(1)), (3, Fraction(1)), (5, Fraction(1)),
                 (6, Fraction(3, 2)), (6, Fraction(2))):
        k, q = clock(s, h)
        for x in range(1, (1 << s) + 1):
            z = build(x, s, k, q, values)
            y = z
            for _ in range(k):
                y = shortcut(y)
                assert y > z
            assert (y - x) % (1 << s) == 0
            score, drop, low = h, False, False
            for _ in range(s):
                score *= Fraction(3 if x % 2 else 1, 2)
                x, y = shortcut(x), shortcut(y)
                low |= score < 1
                drop |= y < z
            assert drop == low
            runs += 1
    print(f"Unit launches: {parity_test()} parity, {runs} minimum tests")
