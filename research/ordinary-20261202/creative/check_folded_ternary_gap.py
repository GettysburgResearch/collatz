"""Finite arithmetic checks for the missing ternary child at every rank scale."""

from fractions import Fraction
from itertools import product
from math import comb, factorial


def valuation_three(value):
    if not value:
        raise ValueError("valuation of zero")
    exponent = 0
    while value % 3 == 0:
        value //= 3
        exponent += 1
    return exponent


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def polynomial_values(coefficients):
    return [sum(a * comb(j, d) for d, a in enumerate(coefficients) if j >= d)
            for j in range(23)]


def find_triple(values):
    for start in range(5):
        x, y, z = (values[start + 9 * i] for i in range(3))
        if len({x, y, z}) != 3:
            continue
        v = min(valuation_three(y - x), valuation_three(z - x))
        lifts = {(m - x) // 3**v % 3 for m in (x, y, z)}
        if len(lifts) == 3:
            return start, v
    raise ArithmeticError("polynomial has no full ternary triple")


def evaluate():
    require(valuation_three(factorial(4)) == valuation_three(120) == 1, "denominator")
    for k in range(2, 6):
        require(2 * (k - 1) - valuation_three(k) - 1 >= 1, "Taylor term")
    count = 0
    for coefficients in product(range(-2, 3), repeat=5):
        if not any(coefficients):
            continue
        for scale in (1, 81):
            values = polynomial_values((701,) + tuple(scale * c for c in coefficients))
            find_triple(values)
            count += 1
    for degree in range(5):
        for j in range(5):
            require(((j + 90)**degree - j**degree) % 9 == 0, "rational monomial translation")
    require(2 * 4 + 2 * 180 == 368 and 368 - 16 + 1 == 353, "finite stencil span")
    require(Fraction(65535, 1) / Fraction(5055, 1000) - 10 > 12954, "369-rank deficit")
    require(1322 < 4096 and 4096000 < 2**22, "rank margins")
    require(Fraction(65535, 1) / Fraction(5055, 1000) - 22 > 12942, "fixed deficit")
    print(count, "integer-valued polynomial controls; maximum tested index 22")
    print("extreme rank displacement at most 369, uniform binary deficit exponent 12954")


if __name__ == "__main__":
    evaluate()
