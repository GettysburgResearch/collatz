"""Extend common physical endpoint-tag masks and test both integer exits."""

from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import lcm


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def partitions(total, count, lower=1):
    if count == 1:
        if total >= lower:
            yield (total,)
        return
    for first in range(lower, total // count + 1):
        for tail in partitions(total - first, count - 1, first):
            yield (first,) + tail


def stencil(strides):
    coefficients = [1]
    for step in strides:
        result = [0] * (len(coefficients) + step)
        for index, value in enumerate(coefficients):
            result[index] -= value
            result[index + step] += value
        coefficients = result
    return tuple(coefficients)


def all_tests(max_width):
    tests = defaultdict(list)
    for width in range(5, max_width + 1):
        for order in (5, 6):
            for strides in partitions(width, order):
                coefficients = stencil(strides)
                if sum(abs(c) for c in coefficients) <= 12:
                    tests[width].append((strides, coefficients))
    return tests


def integer_exits(tag_numerator):
    signs = 0
    for previous in range(-3, 4):
        numerator = 9 * previous + tag_numerator
        if numerator % 8 == 0 and abs(numerator) > 24:
            signs |= 1 if numerator > 0 else 2
    return signs


EXITS = {weight: integer_exits(weight) for weight in range(-30, 31)}


def retains_both(coefficients, k, masks):
    width = len(coefficients) - 1

    @lru_cache(None)
    def upper_tags(cut, mask):
        return coefficients[cut] + sum(
            c for bit, c in enumerate(coefficients[cut + 1:]) if mask & (1 << bit)
        )

    @lru_cache(None)
    def lower_tags(cut, mask):
        return -coefficients[cut] - sum(
            c for bit, c in enumerate(reversed(coefficients[:cut])) if mask & (1 << bit)
        )

    survivors = []
    for upper, lower in masks:
        signs = 0
        for cut in range(k, width + 1):
            upper_mask = upper & ((1 << (width - cut)) - 1)
            lower_mask = lower & ((1 << (cut - k)) - 1)
            signs |= EXITS[3 * upper_tags(cut, upper_mask)
                           + 2 * lower_tags(cut - k, lower_mask)]
            if signs == 3:
                survivors.append((upper, lower))
                break
    return survivors


def check(k, max_width, expected):
    tests = all_tests(max_width)
    masks = [(0, 0)]
    actual = {}
    for width in range(k + 1, max_width + 1):
        new_bit = 1 << (width - k - 1)
        masks = [(u + new_upper, v + new_lower) for u, v in masks
                 for new_upper in (0, new_bit) for new_lower in (0, new_bit)]
        for strides, coefficients in tests[width]:
            require(lcm(*strides) <= 2310, "common recurrence stride")
            masks = retains_both(coefficients, k, masks)
        if tests[width]:
            actual[width] = len(masks)
    require(actual == expected, f"incorrect surviving frontier for displacement {k}: {actual}")
    print("rank displacement", k, "surviving frontier", actual)


def main():
    check(7, 12, {10: 4, 11: 4, 12: 0})
    check(6, 30, {10: 43, 11: 58, 12: 66, 15: 376, 16: 374, 17: 479,
                  18: 456, 19: 96, 20: 181, 22: 126, 23: 219, 24: 352,
                  25: 233, 26: 140, 27: 30, 28: 16, 29: 32, 30: 0})
    catalogue = [strides for tests in all_tests(30).values() for strides, _ in tests]
    require(len(catalogue) == 30 and max(lcm(*t) for t in catalogue) == 2310,
            "stencil catalogue and largest polynomial stride")
    require(all(t[0] == 1 for t in catalogue if len(t) == 6), "unit sixth stride")
    require(1024 * 2310 < 2**22 and 30**2 + 100 * 2310 + 30 < 2**19,
            "dilation and strict fourth increment")
    require(33 * 30 * 2**19 < 2**30, "fourth value multiplicity")
    require(20000**6 * 64**5 * 1000 * 2310 * 640 < 2**200, "sixth mass loss")
    height_floor = 2**25
    active_fraction = Fraction(585028, 1000000)
    bits = Fraction(639, 250)
    gamma_floor = Fraction(1584, 1000)
    exponent = Fraction(1055, 1000)
    slope = bits * active_fraction * exponent / gamma_floor
    word_length = (exponent * height_floor + 10) / gamma_floor + 2
    entropy_upper = 1 + 4 * 14422 + bits * (active_fraction * word_length + 2)
    require(slope < 1 and height_floor - 56 - entropy_upper > 78000, "clock margin")


if __name__ == "__main__":
    main()
