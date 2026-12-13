"""Exact finite diagnostics for LONG_RUNS, FULL_DIGITS and RATIONAL_BLOCKS.

Checks arithmetic on short paths, including repeated states. Does not
test the Subspace Theorem, rank extraction, or asymptotic conclusions.
"""

from fractions import Fraction as F
from functools import cache
from itertools import product


def check(condition):
    if not condition:
        raise ArithmeticError("run-center identity failed")


def order(n, prime):
    check(n > 0)
    power = 0
    while n % prime == 0:
        n //= prime
        power += 1
    return power


@cache
def power(base, exponent):
    return F(base) ** exponent


def next_odd(x):
    y = 3 * x + 1
    a = order(y, 2)
    return y >> a, a


def check_clock_grids():
    count = 0
    for word in product(range(1, 5), repeat=4):
        depth = sum(word) + 1
        # Work back from an arbitrary terminal odd residue.
        residue, modulus = 1, 2
        for a in reversed(word):
            modulus <<= a
            residue = ((residue << a) - 1) * pow(3, -1, modulus) % modulus
        check(modulus == 1 << depth)
        octave = depth + 6
        for lift in (0, 1, 63):
            x = (1 << octave) + lift * modulus + residue
            rows = []
            e = 0
            for a in word:
                rows.append(x * power(2, e - octave))
                x, b = next_odd(x)
                check(b == a)
                e += a
            rows.append(x * power(2, e - octave))
            mantissa = rows[-1] / (3 ** len(word))
            for i, row in enumerate(rows):
                check(0 <= mantissa * 3**i - row <= F(1, 4))
                count += 1
    return count


def rational_blocks(x, base):
    # All blocks of length >= 3. Include leading zeros within a block.
    length = 0
    while base**length <= x:
        length += 1
    for upper in range(3, length + 1):
        prefix = x // base**upper
        for size in range(3, upper + 1):
            scale = base**size
            w = (x // base**(upper - size)) % scale
            for d in range(1, 8):
                lo = max(0, ((w - 1) * d + scale - 1) // scale)
                hi = min(d, (w + 1) * d // scale)
                for a in range(lo, hi + 1):
                    check(abs(w * d - a * scale) <= d)
                    c = prefix + F(a, d)
                    check(c > 0)
                    check(abs(x - base**upper * c) <= 2 * base**(upper - size))
                    yield upper, size, d, c


def check_path(start, steps, counts):
    octave = start.bit_length() - 1
    x, e = start, 0
    previous = None
    labels = {}
    for i in range(steps):
        factor = power(2, e - octave) * power(3, -i)
        center = factor * x
        if previous is not None:
            check(center - previous == correction)
        previous, correction = center, factor / 3
        for base in (2, 3):
            for upper, size, d, c in rational_blocks(x, base):
                value = factor * base**upper * c
                a = order(value.numerator, 2) - order(value.denominator, 2)
                b = order(value.denominator, 3) - order(value.numerator, 3)
                unit = value * power(2, -a) * power(3, b)
                check(unit.numerator % 2 and unit.numerator % 3)
                check(unit.denominator % 2 and unit.denominator % 3)
                check(d % unit.denominator == 0)
                check(value == unit * power(2, a) * power(3, -b))
                check(a >= e - octave + (upper if base == 2 else 0) - order(d, 2))
                check(b <= i - (upper if base == 3 else 0) + order(d, 3))
                # Capped precision inequality before taking logarithms.
                error = max(F(1, x), abs(center - value))
                if base == 2:
                    check(error * 3**i * power(2, size - a) <= 2 * d)
                else:
                    check(error * power(3, b + size) * power(2, octave - e) <= 2 * d)
                counts[base] += 1
                labels[value] = (a, b, d)
        x, a = next_odd(x)
        e += a
    values = sorted(labels)
    for y, z in zip(values, values[1:]):
        a, b, d = labels[y]
        aa, bb, dd = labels[z]
        lower = power(2, min(a, aa)) * power(3, -max(b, bb))
        check((z - y) * d * dd >= lower)
        counts["pairs"] += 1


def main():
    print("prescribed-clock rows", check_clock_grids())
    counts = {2: 0, 3: 0, "pairs": 0}
    for x in range(1, 128, 2):
        check_path(x, 8, counts)
    print("binary block witnesses", counts[2], "ternary", counts[3],
          "neighboring distinct centers", counts["pairs"])


if __name__ == "__main__":
    main()
