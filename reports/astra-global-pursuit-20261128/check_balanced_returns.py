"""Exact finite controls for balanced left-interval transports, not Collatz."""

from fractions import Fraction
from itertools import product
import json


def main():
    balanced = dyck = small = 0
    for length in range(2, 15, 2):
        for word in product((0, 1), repeat=length):
            if 2 * sum(word) != length:
                continue
            slope, intercept = Fraction(1), Fraction(0)
            walk, positive = 0, True
            for bit in word:
                multiplier = 3 if bit else 1
                slope = multiplier * slope / 2
                intercept = (multiplier * intercept + bit) / 2
                walk += 2 * bit - 1
                positive = positive and walk >= 0
            if slope != Fraction(3, 4) ** (length // 2):
                raise RuntimeError("incorrect balanced gain")
            balanced += 1
            if positive:
                if slope + intercept > 1:
                    raise RuntimeError("incorrect Dyck intercept bound")
                dyck += 1
            if intercept <= Fraction(1, 2) and slope < Fraction(1, 2):
                small += 1
    print(json.dumps({"balanced_words": balanced, "Dyck_words": dyck,
                      "certified_small_intercept_words": small}, sort_keys=True))


if __name__ == "__main__":
    main()
