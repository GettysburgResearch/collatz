"""Check the ordinary affine mergers and the two long source congruences exactly."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def run_rational(value, ticks):
    value, odds = Fraction(value), 0
    for _ in range(ticks):
        odd = value.numerator % 2
        odds += odd
        value = (3 * value + 1) / 2 if odd else value / 2
    return value, odds


def run_integer(value, ticks):
    odds = 0
    for _ in range(ticks):
        odd = value % 2
        odds += odd
        value = (3 * value + 1) // 2 if odd else value // 2
    return value, odds


def normalized_power(index, bits):
    """(3^(2^index)-1)/2^(index+2), reduced modulo 2^bits."""
    h = index + 2
    return (pow(3, 1 << index, 1 << (h + bits)) - 1) >> h


def check():
    require(run_rational(Fraction(1, 9) - 1, 5) == (1, 2), "gap-three pilot")
    require(run_rational(Fraction(1, 3**18) - 1, 42) == (1, 23), "gap-nineteen pilot")
    require(normalized_power(10, 9) == 61, "small modulus")
    u56 = normalized_power(57, 56)
    require(u56 == 50065956099373629, "large modulus")
    require(339 * 61 * pow(3, -1, 512) % 512 == 237, "short low part")
    x56 = u56 * pow(3, -14, 1 << 56) % (1 << 56)
    require(x56 == 45868664905351141, "long low part")
    for ticks, deficit, shift, low in ((9, 3, 1, 237), (56, 16, 2, x56)):
        for lift in (0, 1, 22, 117, 2**91):
            x = low + (lift << ticks)
            upper, upper_odds = run_integer(1 + 3**deficit * x, ticks)
            lower, lower_odds = run_integer(shift + x, ticks)
            require(upper == lower and lower_odds == upper_odds + deficit, "physical merge")
    short = run_integer(6400, 9)
    long = run_integer(1 + 3**16 * x56, 56)
    require(short == (38, 1) and long == (3538651126509623, 17), "reference outputs")

    literal = 0
    for m in (9, 11, 13, 15):
        c = (339 * pow(3, -(m - 1) // 2, 512)) % 512
        k = 1 + (c << m)
        # Advance the two exact positive Mersenne arms to their explicit initial crests.
        upper, u = run_integer(3**k - 1, m + 11)
        lower, v = run_integer(3**(k - 3) - 1, m + 11)
        require(upper == lower and k + u == k - 3 + v, "literal Mersenne merge")
        literal += 1
    powers = 0
    for base in (2, 4, 6, 10, 18, 24, 40, 54, 100, 222):
        valuation = (base & -base).bit_length() - 1
        unit = base >> valuation
        for coefficient, depth, bits in ((339, 8, 9), (1, 55, 56)):
            for r in (depth, depth + 1, depth + 20):
                m = 1 + (valuation << r)
                c = coefficient * pow(unit, 1 << r, 1 << bits)
                require(pow(3, (m - 1) // 2, 1 << bits) * c % (1 << bits) == coefficient,
                        "uniform even-base congruence")
                powers += 1
    print(f"Two rational pilots, ten ordinary merger lifts, {literal} literal Mersenne "
          f"mergers, and {powers} uniform exponent-tower congruences verified.")


if __name__ == "__main__":
    check()
