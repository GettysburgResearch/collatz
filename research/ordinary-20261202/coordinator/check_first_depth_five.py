"""Verify depth-five cutoffs and the entire thirteen-step affine merger."""

from fractions import Fraction


def require(value, reason):
    if not value:
        raise ArithmeticError(reason)


def check_upper(exponent, half_valuation):
    rate = Fraction(3, 4) ** half_valuation / 16
    require(3**exponent * rate < 4, "coefficient cutoff")
    require(1 + (3**exponent * 5 - 27) * rate < 19, "cutoff at v=5")


def main():
    check_upper(4, 1)
    check_upper(5, 5)
    for e in (2, 4, 6):
        require(18 * 3 ** (2 + e // 2) < 4 * 2 ** (e + 5), "earlier translate slope")
        require(9 * (2 * 3 ** (2 + e // 2) + 1) < 4 * (2 ** (e + 5) + 1) - 9,
                "earlier translate at D=1")
    require(3 * 2187 * 9 < 8 * 8192, "smaller lower neighbor core")
    require(2187 * 9 < 4 * 8192, "first valuation bound")
    # Affine coefficients and constant for D=8t+7.
    a, b = 729 * 2048 * 8, 729 * (2048 * 7 + 1)
    for letter in "OEOOEEEEOEEEE":
        require(a % 2 == 0 and b % 2 == (letter == "O"), "whole-cylinder parity")
        if letter == "O":
            a, b = 3 * a, 3 * b + 1
        a, b = a // 2, b // 2
    require((4 * a, 4 * b) == (59049 * 8, 59049 * 7 + 29), "physical merger")
    print("Depth-five cutoffs and the thirteen-step merger verified on all D=7 mod 8.")


if __name__ == "__main__":
    main()
