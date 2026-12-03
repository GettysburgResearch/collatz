"""Enumerate three-word interpolations and replay their physical shortcuts."""

from bisect import bisect_left
from itertools import combinations
from math import gcd
from random import Random


PHASES = (-5, -7, -10)
EXPECTED = {
    2: (15, 6, 3),
    3: (84, 126, 30),
    4: (495, 1936, 931),
    5: (3003, 32704, 7204),
    6: (18564, 585488, 161841),
}


def require(condition):
    if not condition:
        raise ArithmeticError("repeated-word identity failed")


def trace(value, length):
    bits = []
    for _ in range(length):
        bit = value % 2
        bits.append(bit)
        value = (3 * value + 1) // 2 if bit else value // 2
    return value, tuple(bits)


def make_offsets(k):
    length, grade = 3 * k, 2 * k
    powers = [3 ** (grade - 1 - i) for i in range(grade)]
    offsets = {}
    for positions in combinations(range(length), grade):
        offset = sum(factor << pos for pos, factor in zip(positions, powers))
        offsets[offset] = positions
    return offsets


def census(k, offsets):
    modulus = 9 ** k - 8 ** k
    covered = bytearray(modulus)
    sorted_offsets = sorted(offsets)
    number = 0
    sample = []
    rng = Random(6417 + k)
    for index, first in enumerate(sorted_offsets):
        end = bisect_left(sorted_offsets, first + modulus)
        for middle in sorted_offsets[index + 1:end]:
            difference = middle - first
            if difference % 2:
                continue
            a = difference // 2
            if first + 5 * a not in offsets:
                continue
            number += 1
            b = first - 5 * a
            factor = gcd(a, modulus)
            if b % factor:
                continue
            period = modulus // factor
            residue = b // factor * pow(a // factor, -1, period) % period
            covered[residue::period] = bytes([1]) * factor
            if len(sample) < 12:
                sample.append((a, b, residue, period))
            elif rng.randrange(1600) == 0:
                sample[rng.randrange(len(sample))] = (a, b, residue, period)
    if k == 2:
        require({i for i, yes in enumerate(covered) if yes} == {7, 10, 12})
    return number, sum(covered), sample


def replay(k, a, b, residue, period, itinerary, offsets):
    modulus = 9 ** k - 8 ** k
    native_blocks = [trace(p, 3)[1] * k for p in itinerary]
    native_bits = sum(native_blocks, ())
    offset = grade = 0
    for clock, bit in enumerate(native_bits):
        if bit:
            offset = 3 * offset + (1 << clock)
            grade += 1
    binary_modulus = 1 << len(native_bits)
    binary_residue = -offset * pow(3 ** grade, -1, binary_modulus) % binary_modulus
    # Choose a multiple of three satisfying both independent interpolation and
    # native conditions. Use a large lift so every declared source is positive.
    initial = binary_residue + binary_modulus * (
        (residue - binary_residue) * pow(binary_modulus, -1, period) % period
    )
    step = binary_modulus * period
    initial += step * (-initial * pow(step, -1, 3) % 3 + 6)
    x = initial
    y = (a * x - b) // modulus
    require(a * x - b == modulus * y and 2 < y and 2 * y + 1 < x)
    for p, native in zip(itinerary, native_blocks):
        next_x, native_actual = trace(x, 3 * k)
        next_y, companion_actual = trace(y, 3 * k)
        positions = offsets[b - a * p]
        companion = tuple(int(i in positions) for i in range(3 * k))
        require(native_actual == native and companion_actual == companion)
        require(modulus * next_y == a * next_x - b and next_y > y)
        x, y = next_x, next_y


def cover_two_words(offsets):
    modulus = 9 ** 6 - 8 ** 6
    covered = bytearray(modulus)
    sorted_offsets = sorted(offsets)
    divisors = [0] + [gcd(a, modulus) for a in range(1, (modulus + 1) // 2)]
    periods = [0] + [modulus // factor for factor in divisors[1:]]
    inverses = [0] + [
        pow(a // divisors[a], -1, periods[a]) for a in range(1, len(divisors))
    ]
    by_remainder = [sorted(x for x in sorted_offsets if x % 3 == r) for r in range(3)]
    sample = []
    for first in sorted_offsets:
        candidates = by_remainder[first % 3]
        begin = bisect_left(candidates, first + 1)
        end = bisect_left(candidates, first + 3 * ((modulus + 1) // 2))
        for second in candidates[begin:end]:
            a = (second - first) // 3
            b = first - 7 * a
            factor = divisors[a]
            if b % factor:
                continue
            period = periods[a]
            residue = b // factor * inverses[a] % period
            if factor == 1:
                covered[residue] = 1
            else:
                covered[residue::period] = bytes([1]) * factor
            if len(sample) < 12 and a % 7 == len(sample) % 7:
                sample.append((a, b, residue, period))
    require(all(covered))
    for a, b, residue, period in sample:
        replay(6, a, b, residue, period, [-7, -10, -10, -7, -10, -7], offsets)
    return len(covered)


def verify_small_launches():
    stride = 2 ** 18
    # M=-7 mod 2^18 and 3|M gives M=2^18-7 mod (3*2^18).
    count = 0
    for value in range(stride - 7, 10 ** 10, 3 * stride):
        require(value % 3 == 0)
        for _ in range(5000):
            if value == 1:
                break
            value = (3 * value + 1) // 2 if value % 2 else value // 2
        require(value == 1)
        count += 1
    return count


def main():
    rng = Random(1708)
    for k, expected in EXPECTED.items():
        offsets = make_offsets(k)
        count, covered, sample = census(k, offsets)
        require((len(offsets), count, covered) == expected)
        for a, b, residue, period in sample:
            itinerary = list(PHASES) + [rng.choice(PHASES) for _ in range(8)]
            rng.shuffle(itinerary)
            replay(k, a, b, residue, period, itinerary, offsets)
        print(k, len(offsets), count, covered)
        if k == 6:
            print("two-word classes", cover_two_words(offsets))
    print("small selected launch candidates", verify_small_launches())


if __name__ == "__main__":
    main()
