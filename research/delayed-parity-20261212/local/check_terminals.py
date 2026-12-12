"""Finite residue and endpoint checks for TERMINALS.md, standard library only."""

from collections import Counter
from fractions import Fraction
from math import comb, gcd, lcm


def check(test):
    if not test:
        raise AssertionError("terminal identity failed")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def three_part(modulus):
    power = 1
    while modulus % 3 == 0:
        modulus //= 3
        power *= 3
    return power


def stationary(modulus):
    """Exact law of Z_e from the outermost geometric gap, times a uniform CRT law."""
    power = three_part(modulus)
    if power == 1:
        return [Fraction(1, modulus)] * modulus
    tail = stationary(power // 3)
    law = [Fraction(0)] * power
    period = 2 * (power // 3)
    weight = 2 ** period - 1
    for gap in range(1, period + 1):
        inv = pow(2, -gap, power)
        for y, prob in enumerate(tail):
            law[inv * (1 + 3 * y) % power] += prob * Fraction(2 ** (period - gap), weight)
    check(sum(law) == 1)
    check(gcd(modulus // power, 3) == 1)
    return [law[y % power] / (modulus // power) for y in range(modulus)]


def residue_controls(modulus, limit):
    previous = stationary(modulus)
    following = [Fraction(0)] * modulus
    for x, prob in enumerate(stationary(2 * modulus)):
        following[step(x) % modulus] += prob
    check(previous == following)
    checks = 1
    for j in range(limit):
        period = (1 << j) * modulus
        old = Counter()
        forced = Counter()
        new = Counter()
        for x in range(1, 6 * period + 1):
            y = x
            for _ in range(j):
                y = step(y)
            old[y % modulus] += 1
            forced[y % modulus] += 3 * (x % 3 == 2) - 1
            new[step(y) % modulus] += 1
        check(all(2 * (new[k] - old[k]) == forced[k] for k in range(modulus)))
        checks += 1
    return checks


def endpoint_controls(nmax, numerator, denominator):
    """Exact recurrence of PROFILE (6) with all terminal point masses at once."""
    high = numerator * (1 << nmax) // denominator + 1
    unit = lcm(*range(1, 2 * high + 1))
    forcing = []
    hits = 0
    edges = 0
    for j in range(nmax + 1):
        current = [Counter() for _ in range(j + 1)]
        row = [Counter() for _ in range(j + 1)]
        for x in range(1, high + 1):
            y = x
            h = 0
            for _ in range(j):
                h += y & 1
                y = step(y)
            scale = denominator * 3 ** h
            bound = numerator * (1 << j)
            inside = x * scale <= bound
            shifted = (2 * x - 1) * scale <= 2 * bound
            if inside:
                current[h][y] += unit // x
                row[h][y] -= unit // (2 * x)
            if shifted and x % 3 == 2:
                row[h][y] += 3 * (unit // (2 * x - 1))
                if not inside and j < nmax:
                    edges += 1
        if j == 0:
            initial = current[0]
        for k in range(j + 1):
            expected = Counter({y: value * comb(j, k) for y, value in initial.items()})
            for i, source in enumerate(forcing):
                for h, counts in enumerate(source):
                    if not 0 <= k - 1 - h <= j - 1 - i:
                        continue
                    factor = comb(j - 1 - i, k - 1 - h) * (1 << (i + 1))
                    for y, value in counts.items():
                        expected[y] += factor * value
            actual = Counter({y: value << j for y, value in current[k].items()})
            check(actual == expected)
            hits += 1
        forcing.append(row)
    return hits, edges


if __name__ == "__main__":
    moduli = (1, 2, 3, 4, 7, 9, 12, 15, 27, 33, 54, 63, 81, 99)
    print("Stationarity and marked residue identities", sum(residue_controls(m, 7) for m in moduli))
    checks = [endpoint_controls(8, a, b)
              for a, b in ((1, 5), (1, 2), (1, 1), (3, 2), (5, 2), (7, 3), (19, 4))]
    check(sum(e for _, e in checks) > 0)
    print("Endpoint vector identities", sum(n for n, _ in checks))
    print("Positive edge corrections", sum(e for _, e in checks))
