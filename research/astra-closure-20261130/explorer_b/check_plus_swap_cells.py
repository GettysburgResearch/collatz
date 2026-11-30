"""Exact arithmetic for the two swap cells and one paired rational cycle."""

import hashlib
import math
import random


CELLS = {
    "I": (2, 1, 1, "10", "01"),
    "E": (12, 8, 12994, "011111100011", "111111101000"),
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def trace(numerator, denominator, length):
    bits = []
    for _ in range(length):
        bit = numerator % 2
        bits.append(str(bit))
        numerator = (3 * numerator + denominator) // 2 if bit else numerator // 2
    return numerator, "".join(bits)


def compose(order):
    intercept = ticks = grade = 0
    reversed_arms = False
    first = []
    second = []
    for name in order:
        length, count, addition, low, high = CELLS[name]
        first.append(high if reversed_arms else low)
        second.append(low if reversed_arms else high)
        intercept = 3**count * intercept + (addition << ticks)
        ticks += length
        grade += count
        reversed_arms ^= name == "E"
    require(reversed_arms, "odd swap count required")
    return ticks, grade, intercept, "".join(first), "".join(second)


def word_numerator(word):
    intercept = 0
    for position, bit in enumerate(word):
        if bit == "1":
            intercept = 3 * intercept + (1 << position)
    return intercept


def least_shift_distance(word):
    length = len(word)
    bits = int(word, 2)
    mask = (1 << length) - 1
    return min((bits ^ (((bits << h) | (bits >> (length - h))) & mask)).bit_count()
               for h in range(1, length))


def main():
    for name, root in [("I", 1), ("E", 126)]:
        length, count, addition, low, high = CELLS[name]
        left, low_bits = trace(root, 1, length)
        right, high_bits = trace(root + 1, 1, length)
        require(low_bits == low and high_bits == high, "cell words")
        require(low.count("1") == high.count("1") == count, "cell grade")
        require(right - left == (1 if name == "I" else -1), "cell exchange")
        require(min(left, right) << length == 3**count * root + addition, "cell intercept")
    guard = "10011111100011" + "01111111101000"
    require(least_shift_distance(guard) == 8, "guard rotation")

    a, b = 2242, 1369
    blocks = min(a, b) // 100
    rng = random.Random(91)
    suffix = ("IE" * (4 * blocks)
              + "".join(rng.choice(["IE", "EI"]) for _ in range(blocks))
              + "I" * (a - 5 * blocks - 1) + "E" * (b - 5 * blocks - 1))
    left = compose("IE" + suffix)
    right = compose("EI" + suffix)
    ticks, grade = left[:2]
    require(left[:2] == right[:2], "cell-order clocks")
    require(math.gcd(2 * ticks, 2 * grade) == 4, "period gcd")
    power2, power3 = 1 << ticks, 3**grade
    minus, plus = power2 - power3, power2 + power3
    require(minus > 0, "positive real lap")
    suffix_grade = grade - 9
    require(abs(left[2] - right[2]) == 15459 * 3**suffix_grade, "switch difference")

    for _, _, intercept, first, second in [left, right]:
        require(word_numerator(first) == intercept + power2, "first raw numerator")
        require(word_numerator(second) == intercept - power3, "second raw numerator")
        require(word_numerator(first + second) == plus * intercept, "full plus divisor")
        divisor = math.gcd(intercept, minus)
        denominator = minus // divisor
        x = intercept // divisor
        next_state, bits = trace(x, denominator, ticks)
        require(next_state == x + denominator and bits == first, "first half swap")
        final_state, bits = trace(next_state, denominator, ticks)
        require(final_state == x and bits == second, "second half swap")

    chosen = max((left, right), key=lambda row: minus // math.gcd(row[2], minus))
    denominator = minus // math.gcd(chosen[2], minus)
    require(denominator**2 * 5153 >= minus, "remaining denominator bound")
    word = chosen[3] + chosen[4]
    print("raw period, grade", len(word), 2 * grade)
    print("word SHA256 (ASCII zeroes and ones)", hashlib.sha256(word.encode()).hexdigest())
    print("minus factor bits, plus factor bits", minus.bit_length(), plus.bit_length())
    print("reduced denominator bits, mod 5 and 7",
          denominator.bit_length(), denominator % 5, denominator % 7)
    print("least cyclic shift distance", least_shift_distance(word))


if __name__ == "__main__":
    main()
