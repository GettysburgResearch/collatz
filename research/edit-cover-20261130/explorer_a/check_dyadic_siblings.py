"""Replay the two positive sibling constructions and the least-numerator residue test."""
from fractions import Fraction
from math import comb
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def native(value, length):
    bits = []
    for _ in range(length):
        bits.append(value % 2)
        value = step(value)
    return tuple(bits), value


def carry(bits):
    output = 0
    for position, bit in enumerate(bits):
        if bit:
            output = 3 * output + 2**position
    return output


def inverse_fan(total, grade, end):
    source = end
    exponents = []
    for index in range(grade):
        top = total - 4 * (grade - 1) if index == 0 else 4
        exponent = next(e for e in range(top - 3, top + 1)
                        if pow(2, e, 9) * source % 9 in (4, 7))
        source = ((source << exponent) - 1) // 3
        exponents.append(exponent)
    padding = total - sum(exponents)
    bits = [0] * padding
    for exponent in reversed(exponents):
        bits.extend([1] + [0] * (exponent - 1))
    return source << padding, tuple(bits)


def constructions():
    rotated = 0
    front_loaded = 0
    for x in range(1, 81):
        for time in range(1, 15):
            original, end = native(x, time)
            grade = sum(original)
            if not grade:
                continue
            weight = 3**grade
            numerator = carry(original)
            period = 2 * 3**(grade - 1)
            # Keep literal sequence replay small. Larger grades still enter
            # the separate bounded-prefix construction.
            if period <= 216:
                for shift in (period, period + 3, 2 * period + 1):
                    active = shift // period * period
                    left = (0,) * shift + original
                    right = (0,) * (shift - active) + original + (0,) * active
                    gain, remainder = divmod((2**active - 1) * numerator, weight)
                    require(remainder == 0, (x, time, shift, "integrality"))
                    other = (x << shift) + (gain << (shift - active))
                    require(other > x << shift, (x, time, shift, "order"))
                    require(native(x << shift, time + shift) == (left, end),
                            (x, time, shift, "original replay"))
                    require(native(other, time + shift) == (right, end),
                            (x, time, shift, "rotated replay"))
                    rotated += 1
            for extra in (0, 3, 23):
                total = max(time, 4 * grade) + extra
                other, right = inverse_fan(total, grade, end)
                require(native(other, total) == (right, end) and sum(right) == grade,
                        (x, time, total, "fan replay"))
                native_bits, native_end = native(x << (total - time), total)
                require(native_end == end and sum(native_bits) == grade,
                        (x, time, total, "copy replay"))
                deficit = Fraction(2**total * end, weight) - other
                require(0 < deficit < 8**grade, (x, time, total, "deficit"))
                front_loaded += 1
    return {"rotated_zero_runs": rotated, "bounded_prefix_fans": front_loaded}


def representative_test():
    table = {}
    certificates = 0
    for length in range(1, 15):
        period = 2**length
        words = {}
        for x in range(1, period + 1):
            bits, _ = native(x, length)
            grade = sum(bits)
            numerator = carry(bits)
            key = (grade, numerator % 3**grade)
            if key not in words or numerator < words[key][0]:
                words[key] = (numerator, bits)
        require(len(words) <= sum(min(comb(length, a), 3**a) for a in range(length + 1)),
                (length, "bad-set count"))
        for x in range(1, period + 1):
            bits, z = native(x, length)
            a = sum(bits)
            numerator = carry(bits)
            least, alternative = words[(a, numerator % 3**a)]
            displacement = (numerator - least) // 3**a
            if displacement:
                y = x + displacement
                require(y > x and native(y, length) == (alternative, z),
                        (x, length, y, "larger sibling"))
                certificates += 1
        table[length] = len(words)
    return {"classes_by_depth": table, "positive_larger_sibling_certificates": certificates}


if __name__ == "__main__":
    print(json.dumps({"constructions": constructions(), "least_numerators": representative_test()},
                     indent=2))
