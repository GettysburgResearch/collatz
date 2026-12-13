"""Finite reversal and coefficient checks for BOUNDARY.md.

The real powers at nonzero frequency are numerical checks.
All congruences, heights, weight normalizations and cycle tests use integers
or exact rationals. The asymptotic radial limits are not tested.
"""

from cmath import exp
from fractions import Fraction as Q
from itertools import combinations
from math import log, pi


OMEGA = 2 * pi / log(2)
LAMBDA = exp(1j * OMEGA * log(3))


def advance(x):
    z = 3 * x + 1
    g = (z & -z).bit_length() - 1
    return z >> g, g


def verify_coefficients():
    total = fixed = 0
    for k in range(1, 7):
        d = 3 ** k
        source_limit = 4095
        gap_limit = 14
        y_limit = 511
        seen = set()
        for times in combinations(range(1, gap_limit + 1), k):
            s = times[-1]
            n = sum(3 ** i << (s - t) for i, t in enumerate(times))
            first = n * pow(2, -s, d) % d
            if first % 2 == 0:
                first += d
            for y in range(first, y_limit + 1, 2 * d):
                x, rem = divmod((y << s) - n, d)
                assert x > 0 and x % 2 and rem == 0
                if x > source_limit:
                    continue
                assert x not in seen
                seen.add(x)
                total += 1
                v = Q(d, y << s)
                u = x
                height = Q(x)
                for _ in range(k):
                    height *= Q(3 * u + 1, 3 * u)
                    u, _ = advance(u)
                assert u == y and height * v == 1
                assert (n == ((1 << s) - d) * y) == (x == y)
                if x == y:
                    fixed += 1
                    assert s <= 2 * k
                assert 0 < v <= 1
                for h in (0, 1, 2, 5):
                    q = h + 2
                    gap_probability = Q((2 ** q - 1) ** k, 2 ** (s * q))
                    renormalize = Q(3 ** q, 2 ** q - 1) ** k
                    assert renormalize * gap_probability / y ** q == height ** (-q)
                phase_y = exp(1j * OMEGA * log(y))
                phase_h = exp(1j * OMEGA * log(float(height)))
                assert abs(phase_y - LAMBDA ** k * phase_h) < 2e-12
                a = float(v) * phase_y
                b = LAMBDA ** k * phase_h / float(height)
                direct = float(v ** 2) * a / (2 - a)
                via_harmonics = float(v ** 2) * sum((b / 2) ** j for j in range(1, 55))
                assert abs(direct - via_harmonics) < 2e-12
        expected = set()
        for x in range(1, source_limit + 1, 2):
            y, s = x, 0
            for _ in range(k):
                y, g = advance(y)
                s += g
            if s <= gap_limit and y <= y_limit:
                expected.add(x)
        assert seen == expected
    return total, fixed


def cycle_words():
    total = 0
    for k in range(1, 10):
        solutions = set()
        for times in combinations(range(1, 2 * k + 1), k):
            s = times[-1]
            d = (1 << s) - 3 ** k
            total += 1
            if d <= 0:
                continue
            n = sum(3 ** i << (s - t) for i, t in enumerate(times))
            if n % d == 0:
                y = n // d
                assert y % 2 == 1 and y not in solutions
                solutions.add(y)
        assert solutions == {1}
    return total


if __name__ == "__main__":
    rows, fixed = verify_coefficients()
    print(f"{rows} grid histories with {fixed} returns, {cycle_words()} cycle candidates")
