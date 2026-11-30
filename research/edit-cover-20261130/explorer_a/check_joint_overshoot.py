"""Exact finite-word replay of the positive one-sided Syracuse identity."""

import json
from collections import defaultdict
from fractions import Fraction
from itertools import combinations


def syracuse(source):
    numerator = 3 * source + 1
    exponent = (numerator & -numerator).bit_length() - 1
    return numerator >> exponent, exponent


def native(source, depth):
    exponents = []
    value = source
    for _ in range(depth):
        value, exponent = syracuse(value)
        exponents.append(exponent)
    return value, tuple(reversed(exponents))


def words(depth, clock_limit):
    for clocks in combinations(range(1, clock_limit + 1), depth):
        previous = 0
        exponents = []
        for clock in clocks:
            exponents.append(clock - previous)
            previous = clock
        yield tuple(exponents)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check(depth, limit, tail):
    q = 3**depth
    joint = defaultdict(Fraction)
    physical = defaultdict(Fraction)
    word_count = 0
    pair_count = 0
    canonical_hits = 0
    weighted_canonical = Fraction()
    for word in words(depth, limit):
        word_count += 1
        scale = 1
        numerator = 0
        for index, exponent in enumerate(word):
            scale <<= exponent
            numerator = (numerator << exponent) + 3**index
        representative = (numerator * pow(scale, -1, q)) % q
        if representative % 2 == 0:
            representative += q
        source, remainder = divmod(scale * representative - numerator, q)
        require(remainder == 0 and 0 < source < 2 * scale and source % 2 == 1,
                f"canonical positivity failed for {word}")
        require(native(source, depth) == (representative, word),
                f"canonical path failed for {word}")
        gain = Fraction(q, scale)
        if source < tail:
            canonical_hits += 1
            weighted_canonical += gain
        endpoint = representative
        while scale * endpoint < numerator + q * tail:
            pair_count += 1
            joint[endpoint] += gain / endpoint
            endpoint += 2 * q

    physical_canonical = Fraction()
    for source in range(1, tail, 2):
        endpoint, word = native(source, depth)
        total = sum(word)
        if total <= limit:
            gain = Fraction(q, 2**total)
            physical[endpoint] += gain / endpoint
            if endpoint < 2 * q:
                physical_canonical += gain

    require(joint == physical, f"root mass identity failed at {depth=}, {tail=}")
    require(weighted_canonical == physical_canonical,
            f"canonical mass identity failed at {depth=}, {tail=}")
    return {
        "depth": depth,
        "clock_limit": limit,
        "tail": tail,
        "words": word_count,
        "positive_pairs": pair_count,
        "canonical_hits": canonical_hits,
        "occupied_roots": len(joint),
        "canonical_gain_sum": str(weighted_canonical),
    }


def main():
    results = [
        check(depth, 16, tail)
        for depth in range(1, 6)
        for tail in (3, 32, 101)
    ]
    print(json.dumps({"finite_constant_real_tails": results}, indent=2))


if __name__ == "__main__":
    main()
