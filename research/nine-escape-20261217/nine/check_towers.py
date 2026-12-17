"""Exact arithmetic controls for TOWERS.md.

Run with python3 -B check_towers.py. The limiting statements are analytic.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from check_transfer import numerator, require, words


def centered(integer, modulus):
    residue = integer % modulus
    return residue - modulus if 2 * residue >= modulus else residue


def phase(bits, start, grade, multiplier, depth):
    """Return the exponent times 3^depth for a tower block."""
    total = 0
    for index, bit in enumerate(bits, start):
        if bit:
            grade += 1
            total += (multiplier << index) * 3**(depth - grade)
    return total % (3**depth)


def check_reversal():
    tests = 0
    for s in range(1, 13):
        for n in range(1, s + 1):
            modulus = 3**n
            for pos in words(n, s):
                bits = tuple(int(s - i in pos) for i in range(s))
                require(bits[0] == 1 and sum(bits) == n, bits)
                for frequency in (1, -7, 8):
                    multiplier = frequency * pow(2, -s, modulus)
                    direct = multiplier * numerator(pos, s) % modulus
                    require(phase(bits, 0, 0, multiplier, n) == direct, bits)
                    tests += 1
    return tests


def check_dyadic():
    tests = 0
    for depth in range(1, 13):
        modulus = 2**depth
        inverse = [pow(3, -q, modulus) for q in range(depth + 1)]
        counts = Counter()
        for bits in product((0, 1), repeat=depth):
            grade, total = 0, 0
            for i, bit in enumerate(bits):
                grade += bit
                total += (inverse[grade] << i) * bit
            counts[total % modulus] += 1
        require(len(counts) == modulus and max(counts.values()) == 1, depth)
        tests += modulus
    return tests


def record(bits, multiplier, length):
    """Record block totals and exact scaled runs in (7)."""
    s = len(bits)
    i, grade = 1, 1
    instructions = []
    run = []
    steps, maximum = 0, 0
    while i < s:
        den = 3**grade
        value = centered(multiplier << i, den)
        require(value != 0, multiplier, i, grade)
        if 10 * abs(value) < den:
            run.append((i, value))
            k, previous = run[0]
            require(value == previous << (i - k), i, k, grade)
            steps += 1
            maximum = max(maximum, len(run))
            size = 1
        else:
            run = []
            size = length if i + length <= s else 1
        gain = sum(bits[i:i + size])
        instructions.append((i, grade, size, gain))
        i += size
        grade += gain
    return tuple(instructions), steps, maximum


def check_records():
    tests, steps, longest = 0, 0, 0
    for s, length in ((8, 2), (10, 3), (12, 4), (13, 3)):
        modulus = 3**s
        for frequency in (1, -7, 8, 31):
            multiplier = frequency * pow(2, -s, modulus)
            actual = defaultdict(Counter)
            for suffix in product((0, 1), repeat=s - 1):
                bits = (1,) + suffix
                code, small, maximum = record(bits, multiplier, length)
                actual[code][phase(bits, 0, 0, multiplier, s)] += 1
                steps += small
                longest = max(longest, maximum)
            predicted = {}
            for code, observed in actual.items():
                expected = Counter({phase((1,), 0, 0, multiplier, s): 1})
                count = 1
                for i, grade, size, gain in code:
                    key = i, grade, size, gain
                    if key not in predicted:
                        predicted[key] = Counter(
                            phase(choices, i, grade, multiplier, s)
                            for choices in product((0, 1), repeat=size)
                            if sum(choices) == gain
                        )
                    count *= comb(size, gain)
                    combined = Counter()
                    for first, a in expected.items():
                        for second, b in predicted[key].items():
                            combined[(first + second) % modulus] += a * b
                    expected = combined
                require(sum(observed.values()) == count, code)
                require(observed == expected, s, frequency, code)
                tests += 1
    require(longest >= 2, longest)
    return tests, steps, longest


if __name__ == "__main__":
    print("Reversed words", check_reversal())
    print("Dyadic source residues", check_dyadic())
    print("Adaptive records, small dates, longest run", *check_records())
