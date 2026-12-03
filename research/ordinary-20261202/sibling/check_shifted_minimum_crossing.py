"""Replay the affine comparisons and the depth-six first-exponent classes."""
from fractions import Fraction


def require(test, explanation):
    if not test:
        raise ValueError(explanation)


def linear_strict(lhs_slope, lhs_intercept, rhs_slope, rhs_intercept, start):
    require(lhs_slope <= rhs_slope, "affine slopes separate in the wrong order")
    require(lhs_slope * start + lhs_intercept < rhs_slope * start + rhs_intercept,
            "affine comparison fails at the first permitted base")


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def main():
    for duration, scale, offset in ((5, 24, 3), (7, 64, -5), (12, 432, 27)):
        ratio = Fraction(3, 2) ** duration
        linear_strict(3 * ratio, ratio, scale, offset, 4)
    for maximum, scale, offset in ((5, 24, 3), (6, 64, -5), (8, 432, 27)):
        ratio = Fraction(3 ** maximum, 64)
        linear_strict(3 * ratio, ratio, scale, offset, 4)
    linear_strict(Fraction(243, 64), Fraction(15, 64), 4, -1, 7)
    linear_strict(Fraction(729, 64), Fraction(109, 64), 16, 0, 7)
    require((-5 * pow(81, -1, 64)) % 64 == 11, "first exponent residue")

    admitted = set()
    for d in range(7, 256, 8):
        b = (27 * d + 1) // 2
        z = (9 * b - 1) // 2
        t = ((9 * b + 1) & -(9 * b + 1)).bit_length() - 1
        crest = 3 ** (t - 1) * ((9 * b + 1) >> t)
        if t > 3 or crest % 4 != 3:
            continue
        admitted.add(d % 64)
        n = z
        for _ in range(t - 1):
            require(n % 2 == 1, "native odd run differs")
            n = shortcut(n)
        require(n == crest - 1 and shortcut(n) % 2 == 1, "native singleton differs")
    require(admitted == {7, 15, 47}, "wrong complete set of dyadic residues")
    print("Six affine cutoffs and the two first-exponent depth-six classes verified.")


if __name__ == "__main__":
    main()
