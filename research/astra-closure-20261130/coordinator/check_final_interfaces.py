"""Exact finite controls for the closing group and rational-center arguments.

No analytic limit, external theorem, or universal convergence claim is tested.
Run with Python 3.11+, normally or with -O; failures do not rely on assert.
"""

from collections import Counter
from fractions import Fraction
from math import comb
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def trace(start, length):
    value = Fraction(start)
    word = []
    for _ in range(length):
        require(value.denominator % 2 == 1, "odd-denominator domain")
        odd = value.numerator % 2
        word.append(odd)
        value = (3 * value + 1) / 2 if odd else value / 2
    return value, word


def height(source):
    value, weight, seen = source, 0, set()
    while value != 1:
        require(value > 0 and value not in seen, "finite standard-basin check")
        require(len(seen) < 100000, "finite replay budget")
        seen.add(value)
        if value % 2:
            value = (3 * value + 1) // 2
            weight += 1
        else:
            value //= 2
            weight -= 1
    return weight


def generator(index, which):
    if which == "A":
        return index ^ 1, 0
    if which == "B":
        if index % 2:
            return 2 * index, 1
        if index % 4 == 2:
            return index // 2, -1
        return index, 0
    if index % 4 == 1:
        return (3 * index + 1) // 2, 1
    if index % 6 == 2:
        return (2 * index - 1) // 3, -1
    return index, 0


def check_group():
    cache = {}

    def h(value):
        if value not in cache:
            cache[value] = height(value)
        return cache[value]

    count = 0
    for r in range(4096):
        for label in "ABC":
            s, weight = generator(r, label)
            back, reverse_weight = generator(s, label)
            require(back == r and reverse_weight == -weight, "involution")
            require(h(r // 2 + 1) - h(s // 2 + 1) == weight, "slope weight")
            count += 1
    require(h(1) - h(2) == 1, "local lift obstruction")
    return {"generator_instances": count, "verified_physical_sources": len(cache),
            "height_one_minus_height_two": 1}


def check_prefix_projection():
    rows = 0
    for depth in range(1, 11):
        grades = [sum(trace(n, depth)[1]) for n in range(1 << depth)]
        require(Counter(grades) == Counter({k: comb(depth, k) for k in range(depth + 1)}),
                "whole parity-word binomial distribution")
        for prefix in range(depth + 1):
            suffix = depth - prefix
            wanted = Counter({k: comb(suffix, k) for k in range(suffix + 1)})
            for residue in range(1 << prefix):
                prefix_grade = sum(trace(residue, prefix)[1])
                actual = Counter(grades[residue + (j << prefix)] - prefix_grade
                                 for j in range(1 << suffix))
                require(actual == wanted, "conditional upper-bit projection")
                rows += 1
    return {"depths": [1, 10], "conditional_prefix_rows": rows}


def check_centers():
    cases = 0
    for source in range(1, 65):
        for depth in range(1, 25):
            endpoint, word = trace(source, depth)
            inverse_gain = Fraction(2**depth, 3**sum(word))
            shifted_endpoint, shifted_word = trace(source - inverse_gain, depth)
            require(shifted_word == word, "neighboring rational native word")
            require(shifted_endpoint == endpoint - 1, "neighboring rational endpoint")
            cases += 1
    sign_cases = 0
    for depth in range(1, 97):
        _, word = trace(1, depth)
        inverse_gain = Fraction(2**depth, 3**sum(word))
        endpoint, shifted_word = trace(1 - inverse_gain, depth)
        require(shifted_word == word, "standard-source native prefix")
        require(endpoint == depth % 2, "standard-source pilot endpoint")
        if depth >= 5 and depth % 2:
            require(inverse_gain > 1 and endpoint > 0, "negative-to-positive pilot")
        if depth % 2 == 0:
            require(inverse_gain > 1 and endpoint == 0, "negative pilot ending at zero")
        sign_cases += 1
    return {"rational_center_pairs": cases, "standard_source_deadlines": sign_cases}


if __name__ == "__main__":
    print(json.dumps({"scope": "finite arithmetic only; no Collatz proof",
                      "group": check_group(),
                      "prefix_projection": check_prefix_projection(),
                      "rational_centers": check_centers()}, indent=2))
