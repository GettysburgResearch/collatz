"""Exact arithmetic in the anchored sixth-difference gap estimate."""

from fractions import Fraction


def polynomial_product(a, b):
    result = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            result[i + j] += x * y
    return result


def require(value, name):
    if not value:
        raise ArithmeticError(name)


def evaluate():
    stencil = [1]
    positive_factor = [1]
    for degree in (1, 1, 2, 3, 4, 5):
        stencil = polynomial_product(stencil, [-1] + [0] * (degree - 1) + [1])
        positive_factor = polynomial_product(positive_factor, [1] * degree)
    require(len(stencil) == 17 and sum(x for x in stencil if x > 0) == 6, "stencil mass")
    require(sum(positive_factor) == 120, "amplification factor")
    require(4 * 2**6 * sum(positive_factor) * 7**6 < 2**32, "period lower constant")
    require(3**16 > 2**25 and 72000 < 2**17 and 4096000 < 2**22, "strip constants")
    base = 65536
    gamma = Fraction(158496, 100000)
    cost = Fraction(16781, 10000) / 3
    density = Fraction(59247, 100000)
    rate = Fraction(211, 1000)
    endpoint_upper = 6 * 16 + 1 + cost * (density * ((base + 4) / gamma + 2) + 4)
    slope_upper = Fraction(6, 32768) + cost * density / gamma
    require(endpoint_upper < rate * base and slope_upper < rate, "period exponent")
    gap_exponent = (1 - rate) / 6
    require(gap_exponent == Fraction(263, 2000), "gap exponent")
    require(base * gap_exponent - 17 > 8600, "fixed gap")
    require(22 + 1 - Fraction(19, 100) * base < 17 - gap_exponent * base,
            "inverse-period alternative")
    print("period upper tangent slack at 65536 bits", rate * base - endpoint_upper)
    print("period upper slope slack", rate - slope_upper)
    print("ratio deficit exponent", gap_exponent, "uniform binary exponent", 8600)


if __name__ == "__main__":
    evaluate()
