"""Exact ballot word and critical tilt controls for the ladder operator."""

from fractions import Fraction
from math import comb


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def words(odd, even, level=0, bits=()):
    if odd == even == 0:
        yield bits
    if odd:
        yield from words(odd - 1, even, level + 1, bits + (1,))
    if even and level >= 2:
        yield from words(odd, even - 1, level - 1, bits + (0,))


def main():
    checked = 0
    for levels in range(1, 6):
        for excess in range(6):
            q = levels + excess
            length = levels + 2 * excess
            slope = Fraction(3**q, 2**length)
            tilted = Fraction(3, 4)**q * Fraction(1, 4)**excess
            require(tilted == slope**2 / 3**q, "incorrect critical tilt")
            by_residue = {}
            total = 0
            for bits in words(q, excess):
                constant = 0
                for index, bit in enumerate(bits):
                    constant = (3 if bit else 1) * constant + bit * 2**index
                intercept = Fraction(constant, 2**length)
                require(intercept < 2 * Fraction(3, 2)**levels,
                        "intercept exceeds uniform bound")
                require(3 * intercept >= slope, "sign barrier fails")
                mod = 3**q
                residue = constant * pow(2, -length, mod) % mod
                by_residue[residue] = by_residue.get(residue, 0) + 1
                total += 1
            require(total == levels * comb(length, excess) // length,
                    "wrong positive ballot count")
            require(max(by_residue.values()) <= 1 + 2 * Fraction(4, 3)**excess,
                    "fixed conductor spacing fails")
            checked += total
    print(f"{checked} positive ballot words, 30 fixed-grade occupancy bounds")


if __name__ == "__main__":
    main()
