"""Exact checks for triadic first entrances, aliases and affine cancellation."""
from fractions import Fraction
from itertools import product


def require(condition, context):
    if not condition:
        raise ValueError(context)


def actual_step(x):
    bit = x.numerator % 2
    return (3 * x + 1) / 2 if bit else x / 2


def three_valuation(x):
    def multiplicity(n):
        count = 0
        while n % 3 == 0:
            n //= 3
            count += 1
        return count

    if x == 0:
        raise ValueError("zero has infinite valuation")
    return multiplicity(abs(x.numerator)) - multiplicity(x.denominator)


def encode(bits):
    q, C = 0, 0
    for t, bit in enumerate(bits):
        if bit:
            q += 1
            C = 3 * C + 2**t
    return q, C


def main():
    aliases = 0
    visits = 0
    for q in range(1, 33):
        for p in range(-20, 21):
            x = 1 + Fraction(p, 3**q)
            if p % 3 == 0 or x <= 0:
                continue
            bits = []
            while x.denominator != 1:
                bits.append(x.numerator % 2)
                x = actual_step(x)
            seen, intercept = encode(bits)
            require(seen == q, (p, q, "integerization grade"))
            require(2**len(bits) * x - 3**q - intercept == p, (p, q, "alias"))
            aliases += 1

    for t in range(9):
        for word in product(range(2), repeat=t):
            q, intercept = encode(word)
            slope = Fraction(3**q, 2**t)
            shift = Fraction(intercept, 2**t)
            for n in range(1, 8):
                x = (n - shift) / slope
                y = x
                for bit in word:
                    require(y.numerator % 2 == bit, (n, word, "parity"))
                    y = actual_step(y)
                require(y == n, (n, word, "target"))
                require(x != -1, (n, word, "negative fixed point"))
                squared_real = (n - shift)**2 + slope**2
                require(squared_real == slope**2 * (1 + x**2), (n, word, "real"))
                local_difference = n - (shift - slope)
                require(three_valuation(local_difference) == q + three_valuation(x + 1),
                        (n, word, "ternary valuation"))
                visits += 1
    print(f"{aliases} exact aliases, {visits} legally decoded visits and local factors")


if __name__ == "__main__":
    main()
