"""Directed arithmetic for the shrinking corrected four-sum arc."""

from fractions import Fraction as F


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def main():
    z = 77_000_000
    delta = F(3, 250)
    clock = F(50564, 10000)
    rate = F(44464, 100000)
    active = F(661, 1000)
    gamma = F(158496, 100000)
    require(2**158496 < 3**100000, "directed logarithm of three")
    require(3 - 4 * (gamma - 1) <= F(66016, 100000), "active length")
    require(F(16 * 81, 256) - F(1, 10) > F(49, 10), "gap after clock drift")
    require(F(1, 10) - 7 * delta > 0 and
            (F(1, 10) - 7 * delta) * z > 7 * 16 + 14, "geometric coefficient")
    lower = (z - 400) / clock
    require(lower - delta * z > 1000 and F(1, 10)*z - delta*z > 1000,
            "angular errors and number of ranks in arc")
    require(2 * 210 * 8192 < (2**25)**6, "torsion strides fit inside the arc")
    require(2 * 7 / F(4096) + F(4, (2**25)**6) < 1, "interior coefficient")
    n = (z+6)/gamma + 2
    upper = delta*z + 1 + 12*27 + 4 + rate*(active*n + 74)
    require(lower-upper > 10_000, "finite clock join")
    # ln 2>1/2, so the twelve logarithms contribute slope less than 24/z.
    require(delta + F(24, z) + rate*active/gamma < 1/clock, "tail slopes")
    require(delta*z-4 == 923996, "all-height constant")
    print("Seven-factor error, 924,000-bit scale and period join verified.")


if __name__ == "__main__":
    main()
