"""Exact arithmetic checks for WAVELETS. No asymptotic inputs tested."""

from fractions import Fraction
from itertools import product


def parity(x):
    return x.numerator % 2


def step(x):
    p = parity(x)
    return (3**p * x + p) / 2 if isinstance(x, Fraction) else (3**p * x + p) // 2


def move(x, i):
    q = 0
    for _ in range(i):
        q += parity(x)
        x = step(x)
    return q, x


def land(a, q):
    x = Fraction(a, 3**q)
    i = 0
    while q or not parity(x):
        q -= parity(x)
        x = step(x)
        i += 1
    assert x.denominator == 1
    return i, int(x)


def check_landings():
    totals = 0
    for i in range(13):
        words = {}
        for bits in product((0, 1), repeat=i):
            q = sum(bits)
            b = 0
            for j, p in enumerate(bits):
                b = b * 3**p + p * 2**j
            assert (q, b % 2**i) not in words
            words[q, b % 2**i] = b
        for a in range(1, 160):
            for q in range(i + 1):
                b = words.get((q, -a % 2**i))
                date, state = land(a, q)
                marked = b is not None and (a + b) % 2**(i + 1) == 2**i
                assert marked == (date == i)
                if marked:
                    assert (a + b) // 2**i == state
                    assert move(Fraction(a, 3**q), i) == (q, state)
                    totals += 1
    return totals


def check_arms():
    probes = 0
    for i in range(6, 70):
        for v in range(-31, 32, 2):
            q, r = move(v, i)
            assert 2**(2*q) * abs(v) >= 2**i
            assert abs(r) <= 3**q * (1 + abs(v))
            for a in (1, 2, 3, 54, 55):
                for c in (1, 3):
                    assert move(c * 2**i * a + v, i) == (q, c * 3**q * a + r)
                    probes += 1
    return probes


if __name__ == "__main__":
    print(check_landings(), "exact zeros,", check_arms(), "signed probes")

