"""Finite controls for the arithmetic transfer and the conditional bit law."""

from functools import cache
from itertools import product
from json import dumps
from math import isqrt


def require(condition, description):
    if not condition:
        raise ArithmeticError(description)


@cache
def profile(n, clock):
    value, odds = n, 0
    for _ in range(clock):
        odd = value % 2
        odds += odd
        value = (3 * value + 1) // 2 if odd else value // 2
    return value, odds


def primes_through(limit):
    sieve = bytearray([1]) * (limit + 1)
    sieve[:2] = bytes(2)
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            sieve[p*p::p] = bytes(1 + (limit - p*p) // p)
    return [index for index, is_prime in enumerate(sieve) if is_prime]


def controls():
    upper = 8192
    primes = primes_through(2 * upper)
    small = (5, 7, 11, 13, 17)
    results = {
        "adversarial_weight_vectors": 0,
        "actual_distinct_marks": 0,
        "actual_same_marks_on_failed_cylinders": 0,
        "balanced_lifted_pairs": 0,
        "weighted_ternary_or_larger_multipliers": 0,
        "squarefree_product_instances": 0,
    }
    for y in (2048, 8192):
        samples = [(p, p * q) for p in small for q in primes
                   if p < q and y < p * q <= 2 * y]
        require(len({s for p, s in samples}) == len(samples), "distinct products")
        for d in (1, 3, 11):
            t, deadline = 7, 11
            period = 2**t
            marks = lambda n: (profile(n, deadline)[0] % 3 == 1)
            ordinary_hits = sum(marks(n) for n in range(d*y+1, 2*d*y+1))
            ordinary_count = d*y
            counts = {p: [0, 0] for p in small}
            for p, s in samples:
                counts[p][0] += 1
                counts[p][1] += marks(d*s)
                results["squarefree_product_instances"] += 1
                for j in (1, 2, 5, 13, 32):
                    low = d * (s - j)
                    offset = d * j
                    r, lift = low % period, low // period
                    fused = profile(r, t) == profile(r + offset, t)
                    first_endpoint = profile(low, t)[0]
                    second_endpoint = profile(low + offset, t)[0]
                    first, odds = profile(r, t)
                    require(first_endpoint == first + 3**odds * lift, "first lift")
                    second, odds = profile(r + offset, t)
                    require(second_endpoint == second + 3**odds * lift, "second lift")
                    disagree = marks(low) != marks(low + offset)
                    if fused:
                        require(first_endpoint == second_endpoint and not disagree,
                                "native common deadline")
                        results["balanced_lifted_pairs"] += 1
                    elif disagree:
                        results["actual_distinct_marks"] += 1
                    else:
                        results["actual_same_marks_on_failed_cylinders"] += 1
            discrepancies = [hits * ordinary_count - population * ordinary_hits
                             for population, hits in counts.values()]
            maximum = 0
            for signs in product((-1, 1), repeat=len(small)):
                signed = sum(sign * diff for sign, diff in zip(signs, discrepancies))
                maximum = max(maximum, signed)
                results["adversarial_weight_vectors"] += 1
                results["weighted_ternary_or_larger_multipliers"] += (d > 1)
            require(maximum == sum(map(abs, discrepancies)), "L1 conditional error")
    return results


if __name__ == "__main__":
    print(dumps(controls(), sort_keys=True))
