"""Exact finite tests of the algebraic identities used in the height notes."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod


def step(x):
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def order(x):
    assert x != 0
    return (x & -x).bit_length() - 1


def center(word):
    q = c = 0
    for j, b in enumerate(word):
        c = (3**b) * c + b * (1 << j)
        q += b
    d = (1 << len(word)) - 3**q
    assert 0 <= c <= 3 ** len(word) - (1 << len(word))
    assert d % 2
    return Fraction(c, d), abs(d)


def periods(word):
    for i in range(1, len(word) + 1):
        if len(word) % i == 0 and word[:i] * (len(word) // i) == word:
            yield word[:i]


def check_blocks():
    totals = Counter()
    for x in range(1, 257):
        states = [x]
        for _ in range(12):
            states.append(step(states[-1]))
        w = tuple(a % 2 for a in states[:-1])
        for cuts in [(0, 12)] + [(0, i, 12) for i in range(1, 12)] + [
                (0, 2, 6, 12), (0, 4, 8, 12), (0, 1, 5, 7, 12)]:
            pairs = list(zip(cuts, cuts[1:]))
            words = [periods(w[a:b]) for a, b in pairs]
            for ws in product(*words):
                p = sum(map(len, ws))
                cs, ds = zip(*(center(u) for u in ws))
                d = prod(ds)
                assert d % 2 and d <= 3**p
                prev = Fraction(x)
                s = Fraction(0)
                for (a, b), u, c in zip(pairs, ws, cs):
                    assert (d * c).denominator == 1 and abs(d * c) <= 3**p
                    s += Fraction(2**a, 3**sum(w[:a])) * d * (prev - c)
                    assert s == Fraction(2**a, 3**sum(w[:a])) * d * (states[a] - c)
                    assert s == Fraction(2**b, 3**sum(w[:b])) * d * (states[b] - c)
                    assert (s == 0) == (states[a] == states[a + len(u)])
                    totals["prefixes"] += 1
                    totals["returns"] += s == 0
                    totals["powers"] += len(u) < b - a
                    prev = c
                assert s == 0 or (s.denominator % 2 == 1 and order(s.numerator) >= 12)
                totals["decompositions"] += 1
    assert min(totals.values()) > 0
    print("Word identities", dict(totals))


def check_odd():
    totals = Counter()
    cases = list(range(1, 2048, 2)) + [(1 << h) - 1 for h in (17, 32, 64)]
    cases += [((1 << h) - 1) // 3 for h in (20, 80, 160)]
    for x in cases:
        z, p, k, value = x, 0, 0, Fraction(x + 1)
        for n in range(1, 81):
            z = 3*z + 1
            g = order(z)
            z >>= g
            if g > 1:
                k += 1
                value -= Fraction(1 << (p+1), 3**n)
                assert value == Fraction(1 << (p+g), 3**n) * z > 0
                value += Fraction(1 << (p+g), 3**n)
                totals["interruptions"] += 1
            p += g
            assert value == Fraction(1 << p, 3**n) * (z + 1)
            assert order(value.numerator) == p + order(z + 1)
            assert (z + 1) << p <= (3**n * x) << (k+2)
            assert z << p <= 4**n * x
            totals["prefixes"] += 1
    print("Odd departures", dict(totals))


if __name__ == "__main__":
    check_blocks()
    check_odd()
