"""Exact finite tests of signed complementary heights and record inequalities."""

from fractions import Fraction
from math import prod


def step(value):
    if value.numerator % 2:
        return (3 * value + 1) / 2
    return value / 2


def matching_length(n, y, limit):
    x = Fraction(n)
    for t in range(limit):
        if x.numerator % 2 == y.numerator % 2 or x == 1:
            return t, x
        x, y = step(x), step(y)
    return limit, x


def check_height(n, y, limit):
    t, x = matching_length(n, y, limit)
    k = 0
    denominator = y.denominator
    while denominator > 1:
        assert denominator % 3 == 0
        denominator //= 3
        k += 1
    g = prod(1 + 3**j for j in range(k))
    assert 2**t <= (2 * (n + 1) * (1 + abs(y.numerator)) * g) ** 10
    if y > 0 and x >= n:
        assert 2**t <= (y.numerator * g) ** 9
    return t


def reverse_complement(bits, endpoint):
    value = Fraction(endpoint)
    for bit in reversed(bits):
        value = 2 * value if bit else (2 * value - 1) / 3
    return value


def main():
    cartesian = targeted = records = 0
    max_length = 0
    for n in range(1, 161):
        for k in range(5):
            for a in range(-12, 13):
                max_length = max(max_length, check_height(n, Fraction(a, 3**k), 48))
                cartesian += 1
    for n in range(3, 513):
        x = Fraction(n)
        ratio = largest = Fraction(1)
        bits = []
        evens = 0
        for t in range(1, 33):
            if x == 1:
                break
            bit = x.numerator % 2
            bits.append(bit)
            evens += 1 - bit
            x = step(x)
            ratio *= Fraction(3**bit, 2)
            # x / ratio is increasing. This finite amplitude dominates
            # every earlier integer after the corresponding transport.
            amplitude = x / ratio
            for endpoint in (-1, 0, 1, 2):
                y = reverse_complement(bits, endpoint)
                assert check_height(n, y, t) == t
                targeted += 1
                if ratio > largest and evens and y:
                    if y > 0:
                        assert 4 * y >= Fraction(4, 3) ** t * ratio
                    else:
                        assert 4 * amplitude * abs(y) >= Fraction(4, 3) ** t
                    records += 1
            largest = max(largest, ratio)
            max_length = max(max_length, t)
    print(f"{cartesian} direct pairs, {targeted} matched rational prefixes, "
          f"{records} signed record bounds, maximum tested length {max_length}")


if __name__ == "__main__":
    main()
