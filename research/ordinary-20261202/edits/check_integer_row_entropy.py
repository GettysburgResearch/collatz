"""Replay the rational bounds for a conditional integer row of mean variance 2.021."""

from fractions import Fraction
from math import factorial


def require(condition, explanation):
    if not condition:
        raise ArithmeticError(explanation)


def main():
    theta_bound_squared = 4 * Fraction(22, 7) * (1 + Fraction(2, 2**36 - 1)) ** 2
    require(theta_bound_squared < Fraction(1773, 500) ** 2, "discrete Gaussian sum")
    x = Fraction(2021, 4000)
    tail = x**7 / (factorial(7) * (1 - x / 8))
    require(sum(x**j / factorial(j) for j in range(7)) + tail < Fraction(829, 500),
            "variance exponential")
    require((1773 * 829) ** 250 < 250000**250 * 2**639, "binary logarithm")
    cost = Fraction(587, 1000) * Fraction(639, 250) * Fraction(1055, 1584)
    require(cost == Fraction(8793847, 8800000) < 1, "example calendar slope")
    print("Mean conditional variance <= 2.021 gives conditional entropy < 2.556 bits.")
    print("Calendar slope at active fraction .587 and clock 1.584 is", cost)


if __name__ == "__main__":
    main()
