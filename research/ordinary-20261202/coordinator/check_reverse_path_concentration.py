"""Exact finite checks for the signed pilots and their ordinary positive lifts."""

from fractions import Fraction
from functools import cache
from itertools import product


def must(condition):
    if not condition:
        raise ValueError('reverse-path check failed')


def expand(word):
    period = list(word)
    while 3 ** len(period) <= 2 ** sum(period):
        period.append(1)
    return tuple(period)


def signed_pilot(backward_period):
    slope, offset = Fraction(1), Fraction(0)
    for exponent in backward_period:
        slope *= Fraction(2 ** exponent, 3)
        offset = (2 ** exponent * offset - 1) / 3
    return offset / (1 - slope)


def forward(source):
    value = 3 * source + 1
    exponent = 0
    while value.numerator % 2 == 0:
        value /= 2
        exponent += 1
    return exponent, value


def check_period(word, copies=2):
    period = expand(word)
    pilot = signed_pilot(period)
    must(pilot < 0 and pilot.denominator % 2 and pilot.denominator % 3)
    modulus = 3 ** (len(period) * copies + 1)
    lift = pilot.numerator * pow(pilot.denominator, -1, modulus) % modulus
    if lift % 2 == 0:
        lift += modulus
    negative, positive = pilot, Fraction(lift)
    for exponent in period * copies:
        for target in (negative, positive):
            parent = (2 ** exponent * target - 1) / 3
            must(forward(parent) == (exponent, target))
        negative = (2 ** exponent * negative - 1) / 3
        positive = (2 ** exponent * positive - 1) / 3
        must(negative < 0 and negative.denominator == pilot.denominator)
        must(positive > 0 and positive.denominator == 1 and positive.numerator % 3)
    must(negative == pilot)
    must((positive - pilot) * 3 ** (len(period) * copies)
         == (lift - pilot) * 2 ** (sum(period) * copies))


GAP_CAP = 32


@cache
def scaled_truncation(depth, residue):
    if depth == 0:
        return 1
    next_modulus = 3 ** (depth - 1)
    total = 0
    for exponent in range(1, GAP_CAP + 1):
        numerator = 2 ** exponent * residue - 1
        if numerator % 3 == 0:
            parent = (numerator // 3) % next_modulus
            total += 2 ** (GAP_CAP - exponent) * scaled_truncation(depth - 1, parent)
    return 3 * total


def cylinder_interval(depth, pilot):
    modulus = 3 ** depth
    residue = pilot.numerator * pow(pilot.denominator, -1, modulus) % modulus
    lower = Fraction(scaled_truncation(depth, residue), 2 ** (GAP_CAP * depth))
    error = Fraction(depth * 3 ** depth, 2 ** GAP_CAP)
    return lower, lower + error


def main():
    words = [word for length in range(1, 4) for word in product(range(1, 5), repeat=length)]
    for word in words:
        check_period(word)
    comparisons = 0
    for period in [(1,), (2, 1), (1, 2, 1)]:
        pilot = signed_pilot(period)
        multiplier = Fraction(3 ** len(period), 2 ** sum(period))
        for depth in range(8):
            _, previous_upper = cylinder_interval(depth, pilot)
            later_lower, _ = cylinder_interval(depth + len(period), pilot)
            must(later_lower > multiplier * previous_upper)
            comparisons += 1
    print(f'{len(words)} prescribed words realized on positive lifts and signed cycles; '
          f'{comparisons} certified cylinder comparisons')


if __name__ == '__main__':
    main()
