"""Finite rational identities used in the stationary finite-lift proof."""

from collections import Counter
from fractions import Fraction
import json


def check(condition, message):
    if not condition:
        raise ValueError(message)


def binary_parity(number):
    check(number.denominator % 2 == 1, "nonintegral binary state")
    return number.numerator % 2


def main():
    counts = Counter()
    for q in range(1, 46, 2):
        kernel_order = q
        while kernel_order % 3 == 0:
            kernel_order //= 3
        check(len({2 * k % kernel_order for k in range(kernel_order)}) == kernel_order,
              "doubling lost a lift")
        counts["odd_fibres"] += 1
        for p in range(-9, 10, 2):
            for h in range(-3, 4):
                slope = Fraction(p, q) * Fraction(3) ** h
                for numerator in range(-11, 12):
                    offset = Fraction(numerator, 3 * q)
                    for alpha in (0, 1):
                        candidates = []
                        for beta in (0, 1):
                            next_grade = h + beta - alpha
                            next_slope = Fraction(p, q) * Fraction(3) ** next_grade
                            next_offset = (3**beta * offset + beta - next_slope * alpha) / 2
                            if next_offset.denominator % 2:
                                x = Fraction(23, 17)
                                left = (3**beta * (slope * x + offset) + beta) / 2
                                right = next_slope * (3**alpha * x + alpha) / 2 + next_offset
                                check(left == right, "recoding identity failed")
                                candidates.append(beta)
                        check(candidates == [(alpha + binary_parity(offset)) % 2],
                              "fresh branch predicts ambiguous recoded parity")
                        counts["parity_and_affine_transitions"] += 1
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
