"""Construct ordinary finite paths at any prescribed extremal rank displacement."""

from fractions import Fraction
from functools import reduce
from math import lcm
import sys


def power_two(k):
    return Fraction(1 << k) if k >= 0 else Fraction(1, 1 << (-k))


def floor_log_two(x):
    k = x.numerator.bit_length() - x.denominator.bit_length()
    return k - (x < power_two(k))


def grade(date):
    return floor_log_two(Fraction(8, 7) * Fraction(3)**date)


def marks(date, role):
    if date == 0:
        return 2 if role == "minimum" else 1
    if date == 1:
        return 1 if role == "maximum" else 2
    ideal = 2 * Fraction(3)**date / power_two(grade(date))
    return 1 if ideal < 2 else 2


def word(role, padding):
    result = []
    for t in range(-padding, padding):
        b = grade(t + 1) - grade(t)
        c, d = marks(t, role), marks(t + 1, role)
        e = b + (d == 2) - (c == 2)
        if e not in (1, 2, 3):
            raise ArithmeticError("invalid native valuation")
        result.append(e)
    return result


def affine(exponents):
    carry, total = 0, 0
    for e in exponents:
        carry = 3 * carry + (1 << total)
        total += e
    return total, carry


def native_class(role, padding):
    """Odd center residue imposing all forward and backward edges."""
    steps = word(role, padding)
    forward_total, forward_carry = affine(steps[padding:])
    past_total, past_carry = affine(steps[:padding])
    twos = 1 << (forward_total + 1)
    threes = 3 ** (padding + 1)
    r2 = ((1 << forward_total) - forward_carry) * pow(3**padding, -1, twos) % twos
    r3 = (past_carry + 3**padding) * pow(1 << past_total, -1, threes) % threes
    return (r2 + twos * ((r3 - r2) * pow(twos, -1, threes) % threes),
            twos * threes)


def path(center, role, padding):
    steps = word(role, padding)
    past = [center]
    for e in reversed(steps[:padding]):
        x, rem = divmod((1 << e) * past[-1] - 1, 3)
        if rem or x % 2 != 1 or x % 3 == 0:
            raise ArithmeticError("false predecessor")
        past.append(x)
    result = list(reversed(past))
    for e in steps[padding:]:
        x, rem = divmod(3 * result[-1] + 1, 1 << e)
        if rem or x % 2 != 1 or x % 3 == 0:
            raise ArithmeticError("false successor")
        result.append(x)
    return result


def construct(k, padding):
    if k < 1 or padding < 1:
        raise ValueError("choose positive rank displacement and temporal padding")
    roles = ["maximum"] + ["intermediate"] * (k - 1) + ["minimum"]
    residues = {role: native_class(role, padding) for role in set(roles)}
    base, _ = residues["minimum"]
    modulus = reduce(lcm, (m for _, m in residues.values()))
    gaps = [0] * len(roles)
    for i in range(k - 1, -1, -1):
        a, m = residues[roles[i]]
        low = gaps[i + 1] + (4 * padding + 16) * modulus
        gaps[i] = low + (2 * base - a - low) % m
    multiplier = 1
    while True:
        s = base + multiplier * modulus
        centers = [2 * s - gap for gap in gaps[:-1]] + [s]
        paths = [path(x, role, padding) for x, role in zip(centers, roles)]
        maximum = paths[0][padding + 1]
        all_odd = [x for segment in paths for x in segment]
        all_labels = []
        for i, (segment, role) in enumerate(zip(paths, roles)):
            for t, x in enumerate(segment, -padding):
                all_labels.append((marks(t, role) * x, i, t))
        # All rays are in the same physical octave. The entire family, including
        # every date of every arm, contributes exactly k-1 intermediate rays.
        rank_block = [(i, t) for z, i, t in sorted(all_labels) if maximum < z < 3 * s + 1]
        if (min(all_odd) == s and max(all_odd) == maximum and maximum < 3 * s
                and len(set(all_odd)) == len(all_odd)
                and all(7 * s <= 4 * z < 14 * s for z, _, _ in all_labels)
                and rank_block == [(i, 1) for i in range(1, k)]):
            return s, maximum, len(all_odd), 3 * s - maximum
        multiplier *= 2


if __name__ == "__main__":
    k, padding = map(int, sys.argv[1:] or (369, 18))
    s, maximum, count, deficit = construct(k, padding)
    print("rank displacement", k, "padding", padding, "distinct positive odd states", count)
    print("minimum bits", s.bit_length(), "maximum bits", maximum.bit_length(),
          "deficit bits", deficit.bit_length())
