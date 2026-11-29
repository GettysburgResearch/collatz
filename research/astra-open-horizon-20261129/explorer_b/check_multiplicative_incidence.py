"""Exact finite controls for multiplicative incidence counts and rectangle tests."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd
import json


def require(value):
    if not value:
        raise ArithmeticError("multiplicative incidence control failed")


def mobius_sieve(limit):
    values = [1] * (limit + 1)
    composite = bytearray(limit + 1)
    primes = []
    for p in range(2, limit + 1):
        if composite[p]:
            continue
        primes.append(p)
        for n in range(p, limit + 1, p):
            values[n] *= -1
            if n != p:
                composite[n] = 1
        for n in range(p * p, limit + 1, p * p):
            values[n] = 0
    return primes, values


def incidence_counts():
    sample_points = 0
    pair_terms = 0
    repeated_factor_terms = 0
    for scale in (125, 650, 1600, 4100):
        primes, mu = mobius_sieve(2 * scale)
        for lo, hi in ((3, 13), (5, 31), (11, 41)):
            band = [p for p in primes if lo < p <= hi]
            counted = Counter()
            squared = Counter()
            weighted = Counter()
            for p in band:
                for q in range(scale // p + 1, (2 * scale) // p + 1):
                    n = p * q
                    counted[n] += 1
                    squared[n] += int(q % p == 0)
                    weighted[n] += mu[p] * mu[q]
                    pair_terms += 1
                    repeated_factor_terms += int(q % p == 0)
            for n in range(scale + 1, 2 * scale + 1):
                divisor_count = sum(n % p == 0 for p in band)
                require(divisor_count == counted[n])
                require(abs(weighted[n] - divisor_count * mu[n]) <= 2 * squared[n])
                sample_points += 1
            mean = Fraction(sum(counted.values()), scale)
            second = Fraction(sum(v * v for v in counted.values()), scale)
            exact_mean = sum(Fraction(2 * scale // p - scale // p, scale) for p in band)
            exact_second = sum(
                Fraction(2 * scale // (p * q) - scale // (p * q), scale)
                for p in band for q in band if p != q
            ) + exact_mean
            require((mean, second) == (exact_mean, exact_second))
    return sample_points, pair_terms, repeated_factor_terms


def exact_core_control():
    points = 0
    presentations = 0
    for selected in ((2, 3, 5), (5, 7, 11, 13), (7, 17, 23)):
        def strip(n):
            for p in selected:
                while n % p == 0:
                    n //= p
            return n

        for scale in (125, 650, 1600):
            fibers = {}
            for n in range(scale + 1, 2 * scale + 1):
                k = strip(n)
                s = n // k
                require(s * k == n and strip(k) == k and strip(s) == 1)
                require(gcd(s, k) == 1)
                fibers.setdefault(s, []).append(k)
                for p in selected:
                    if n % p == 0:
                        require(strip(n // p) == k)
                        presentations += 1
                points += 1
            for s, cores in fibers.items():
                admissible = [m for m in range(scale // s + 1, 2 * scale // s + 1)
                              if all(m % p != 0 for p in selected)]
                require(cores == admissible)
    return points, presentations


def separate_weight_control():
    # This table is synthetic. Rows and columns separately cannot detect XOR.
    p_bits = {5: 0, 7: 0, 11: 1, 13: 1}
    q_bits = {43: 0, 47: 0, 53: 1, 59: 1}
    pairs = list(product(p_bits, q_bits))
    entries = {(p, q): p_bits[p] ^ q_bits[q] for p, q in pairs}
    require(len({p * q for p, q in pairs}) == len(pairs))
    for p in p_bits:
        require(2 * sum(entries[p, q] for q in q_bits) == len(q_bits))
    for q in q_bits:
        require(2 * sum(entries[p, q] for p in p_bits) == len(p_bits))
    corr = Fraction(sum((2 * entries[p, q] - 1)
                        * (1 - 2 * p_bits[p]) * (1 - 2 * q_bits[q])
                        for p, q in pairs), 2 * len(pairs))
    require(corr == Fraction(-1, 2))
    return str(corr)


def main():
    points, pairs, squares = incidence_counts()
    core_points, core_edges = exact_core_control()
    print(json.dumps({
        "scope": "exact finite incidence arithmetic and synthetic rectangle control",
        "ordinary_sample_points": points,
        "core_factorization_and_conditional_fiber_checks": core_points,
        "factor_erasures_preserving_the_exact_core": core_edges,
        "product_presentations": pairs,
        "presentations_with_repeated_prime": squares,
        "xor_joint_signed_correlation_after_separate_marginal_cancellation":
            separate_weight_control(),
    }, indent=2))


if __name__ == "__main__":
    main()
