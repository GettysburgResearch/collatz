"""Exact finite checks for the derivative strata and marked square comparisons."""

import itertools
import json
import math


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def poly(coefficients, x):
    value = 0
    for coefficient in reversed(coefficients):
        value = coefficient + x * value
    return value


def valuation(n):
    return (n & -n).bit_length() - 1 if n else math.inf


def marked_state(n, steps):
    grade = 0
    for _ in range(steps):
        if n % 2:
            n = (3 * n + 1) // 2
            grade += 1
        else:
            n //= 2
    return n, grade


def stratum_checks():
    tests = [
        [19, -8],
        [0, 0, 1],
        [0, 0, 0, 1],
        [0, 0, 0, 0, 1],
        [17, -22, 16, 16],
        [-(1 << 230), 3 ** 140, -(1 << 180), 1],
    ]
    tails = strata = high_values = lift_pairs = counted_lifts = 0
    for coefficients in tests:
        degree = len(coefficients) - 1
        derivative = [i * c for i, c in enumerate(coefficients) if i]
        w = valuation(derivative[-1])
        for j in range(1, 12):
            if degree == 1 or j <= w:
                continue
            e = degree - 1
            ell = (j - w + e - 1) // e
            residues = {x % (1 << ell) for x in range(1 << j)
                        if poly(derivative, x) % (1 << j) == 0}
            require(len(residues) <= e, "critical-class bound")
            tails += 1
        for v in range(5):
            step = 1 << (v + 1)
            gap = 1 << (2 * v + 1)
            for r in range(step):
                if valuation(poly(derivative, r)) != v:
                    continue
                values = set()
                base = poly(coefficients, r)
                for u in range(64):
                    difference = poly(coefficients, r + step * u) - base
                    require(difference % gap == 0, "fixed low bits")
                    values.add((difference // gap) % 64)
                require(len(values) == 64, "uniform high bits")
                strata += 1
                high_values += 64
        for r, s, d in itertools.product(range(128), range(3), [-17, -1, 0, 9]):
            x, y = [poly(coefficients, r + mul * 128) for mul in [0, 5]]
            ep, j = marked_state(x, 7)
            eq, k = marked_state(3 ** s * x + d, 7)
            ep2, j2 = marked_state(y, 7)
            eq2, k2 = marked_state(3 ** s * y + d, 7)
            require((j, k) == (j2, k2), "cylinder grades")
            if ep == eq and j == s + k:
                require(ep2 == eq2, "counted fusion on second lift")
                counted_lifts += 1
            lift_pairs += 1
    return dict(polynomials=len(tests), tail_congruences=tails, strata=strata,
                high_bits_checked=high_values, two_lift_trials=lift_pairs,
                absorbed_two_lift_trials=counted_lifts)


def prime_checks():
    limit = 210000
    flags = bytearray([1]) * (limit + 1)
    flags[:2] = bytes(2)
    for p in range(2, math.isqrt(limit) + 1):
        if flags[p]:
            flags[p*p::p] = bytes((limit - p*p) // p + 1)
    primes = [p for p in range(100001, limit + 1) if flags[p]]
    merged = {10: 0, 30: 0, 70: 0}
    counted_pairs = 0
    for q, r in zip(primes[:1500], primes[1:1501]):
        square = ((q + r) // 2) ** 2
        require(square - q*r == ((q - r) // 2) ** 2, "midpoint identity")
        for clock in merged:
            if marked_state(q*r, clock) == marked_state(square, clock):
                merged[clock] += 1
        counted_pairs += 1
    return dict(first_prime=primes[0], last_prime=primes[1500],
                adjacent_pairs=counted_pairs, counted_midpoint_mergers=merged)


if __name__ == "__main__":
    print(json.dumps({"binary": stratum_checks(), "prime_sample": prime_checks()},
                     indent=2, sort_keys=True))
