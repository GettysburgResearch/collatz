"""Exact rational comparisons for the all-height gap above 3s."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def main():
    floor = 77_000_000
    gamma_low = Fraction(158496, 100000)
    gamma_high = Fraction(158497, 100000)
    rate = Fraction(55512, 100000)
    power = Fraction(2049, 10000)
    n = (floor + 4) / gamma_low + 2
    k = (gamma_high - 1) * n + 2
    estimate = 18 * 27 + 3 + rate * (k + 400)
    slope = Fraction(18, 50_000_000) + rate * (gamma_high - 1) / gamma_low
    require(estimate + 700 < power * floor, "finite height margin")
    require(slope < power, "upper-tail slope")
    require(2**26 < floor < 2**27 and Fraction(2, 3) * floor > 50_000_000,
            "logarithm tangent bound")
    require(Fraction(5055, 1000) * floor < 6 * (floor - 1), "period comparison")
    require(Fraction(1, 6) < power and floor // 6 > 2 * 27, "vanishing excess")
    require(Fraction(1, 6) > Fraction(2, 50_000_000), "vanishing-excess slope")
    print("The logarithmic period bound has over 700 bits of margin at the join.")


if __name__ == "__main__":
    main()
