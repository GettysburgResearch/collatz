"""Exact finite checks of FIRST_HIT (7) and trit subtraction in PEAK."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def check(value):
    if not value:
        raise AssertionError("first-hit mismatch")


def pi(s, t):
    return Fraction(comb(s, t), 1 << s) if 0 <= t <= s else Fraction(0)


def row(words, y):
    return sum(count for (k, z), count in words.items() if y % 3 ** k == z)


def counts(n):
    words = Counter()
    for word in product((0, 1), repeat=n):
        k = sum(word)
        m = 3 ** k
        half = pow(2, -1, m)
        z = 0
        for b in word:
            z = ((3 ** b * z + b) * half) % m
        words[k, z] += 1
    return words


def target(y, grids):
    # List all first-hit inputs by inverse depth.
    levels = [[(y, 0)]]
    period = None
    identities = 0
    removed = 0
    for n in range(1, len(grids)):
        next_level = []
        for x, h in levels[-1]:
            previous = [(2 * x, h)]
            if x % 3 == 2:
                previous.append(((2 * x - 1) // 3, h + 1))
            for u, q in previous:
                if u == y:
                    check(period is None)
                    period = (n, q)
                else:
                    next_level.append((u, q))
        levels.append(next_level)

    for n, level in enumerate(levels):
        check(len({x for x, _ in level}) == len(level))
        check(len(level) <= row(grids[n], y))
        for k in range(n + 1):
            num = grids[n][k, y % 3 ** k]
            if period and n >= period[0] and k >= period[1]:
                duration, odd = period
                sub = grids[n - duration][k - odd, y % 3 ** (k - odd)]
                removed += sub
                num -= sub
            xs = [x for x, q in level if q == k]
            check(num == len(xs))
            identities += 1
            for corrected in (False, True):
                if corrected:
                    mass = num * Fraction(3 ** k, (1 << n) * y)
                else:
                    mass = sum(Fraction(1, x) for x in xs)
                total = pi(n, k) / y
                if period:
                    duration, odd = period
                    weight = Fraction(3 ** odd, 1 << duration) if corrected else 1
                    total -= weight * pi(n - duration, k - odd) / y
                for j in range(n):
                    for x, q in levels[j]:
                        p = pi(n - 1 - j, k - 1 - q)
                        if not p:
                            continue
                        if corrected:
                            coeff = Fraction((3 * (x % 3 == 2) - 1) * 3 ** q,
                                             (2 << j) * y)
                        else:
                            coeff = Fraction(3 * (x % 3 == 2), 2 * x - 1) - Fraction(1, 2 * x)
                        total += p * coeff
                check(total == mass)
                identities += 1
    return identities, removed


if __name__ == "__main__":
    data = [counts(n) for n in range(11)]
    totals = [target(y, data) for y in range(1, 21)]
    check(sum(rem for _, rem in totals) > 0)
    print("First-hit identities", sum(value for value, _ in totals))
    print("Repeated arrivals removed", sum(rem for _, rem in totals))
