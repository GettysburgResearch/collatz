"""Finite arithmetic controls for the moving-slope and first-entry arguments."""

from fractions import Fraction
from itertools import product


def require(condition, context):
    if not condition:
        raise ArithmeticError(context)


def path(start, length):
    """Return final integer, odd count and affine carry using signed parity."""
    current = start
    count = carry = 0
    for j in range(length):
        parity = current % 2
        current = (3**parity * current + parity) // 2
        count += parity
        carry = 3**parity * carry + (parity << j)
    require((current << length) == 3**count * start + carry,
            ("affine", start, length))
    return current, count, carry


def order_two(n):
    require(n != 0, "infinite valuation")
    return (abs(n) & -abs(n)).bit_length() - 1


def final_digit_recovery():
    # The coefficients and offsets here are the ones conditional on the
    # earlier common prefix. Direct iteration needs no probability input.
    rows = recovered = negative = matches = 0
    slopes = (-63, -17, -3, -1, 1, 3, 5, 9, 17, 33, 65)
    for a, b, d, e in product(slopes, slopes, (-6, 0, 5), (-4, 1, 7)):
        for v in range(1, 9):
            for u in range(1 << v):
                left, q, c = path(a * u + d, v)
                right, r, f = path(b * u + e, v)
                rows += 1
                slope_delta = b * 3**r - a * 3**q
                if not slope_delta or order_two(slope_delta) != v:
                    continue
                recovered += 1
                negative += int(a * b < 0)
                lift = 1 << v
                unit = slope_delta // lift
                constant = e * 3**r - d * 3**q
                require((f - c) % lift == -constant % lift,
                        ("carry class", a, b, d, e, u, v))
                intercept = (constant + f - c) // lift
                require(right - left == unit * u + intercept,
                        ("state difference", a, b, d, e, u, v))
                for precision in {1, v}:
                    modulus = 1 << precision
                    predicted = -intercept * pow(unit, -1, modulus) % modulus
                    equal = (right - left) % modulus == 0
                    require(equal == (u % modulus == predicted),
                            ("digit test", a, b, d, e, u, v, precision))
                    matches += int(equal)
    require(0 < negative < recovered and matches > 0, "coverage")
    return rows, recovered, negative, matches


def probe_ratios():
    # A rational belongs to 2^Z 3^Z exactly when both reduced parts
    # become one after removing 2 and 3.
    def smooth(number):
        for base in (2, 3):
            while number % base == 0:
                number //= base
        return number == 1

    ratios = [Fraction(1)] + [Fraction(2**j + 1, 2**j) for j in range(4, 129)]
    total = 0
    for i, item in enumerate(ratios):
        for previous in ratios[:i]:
            ratio = item / previous
            require(not (smooth(ratio.numerator) and smooth(ratio.denominator)),
                    ("unexpected smooth ratio", item, previous))
            total += 1
    require(smooth(9) and smooth(8), "excluded index three")
    return total


def first_entry_records():
    # Exhaust all starts and floors in these bounds. Count applications
    # of the strict-record estimate. No behavior beyond the horizon is inferred.
    transitions = 0
    for start in range(3, 8193):
        y = start
        high_score = score = 0
        last_date, last_value = 0, y
        next_floor = start - 1
        for date in range(1, 1025):
            parity = y & 1
            y = (3**parity * y + parity) // 2
            score += 22 - 35 * parity
            if y <= next_floor:
                require(y * 2 > next_floor, ("overshoot", start, y, next_floor))
                # New first entries occur for floors y through next_floor.
                if date - last_date <= (last_value.bit_length() - 1) // 2:
                    require(y * y >= last_value, ("short leg", start, last_value, y))
                require(last_value > next_floor, ("record height", start, y))
                next_floor = y - 1
                transitions += 1
            if score > high_score:
                high_score = score
                last_date, last_value = date, y
            if y == 1:
                break
        require(y == 1, ("truncated control", start))
    return transitions


def translated_starts():
    # Small complete binary intervals check the identities, not FINITE's
    # h>=1000 tail bound. Include offsets larger than the low block.
    lifts = clocks = 0
    for h in (1, 2, 3, 4):
        for x in range(1, 33):
            c, q, _ = path(x, h)
            require(0 < c <= 3**q * x, ("low offset", h, x))
            for z in range(128, 256):
                initial = (z << h) + x
                state, q0, _ = path(initial, h)
                require((q0, state) == (q, 3**q * z + c), ("lift", h, x, z))
                lifts += 1
                current = state
                added = 0
                for t in range(36):
                    factor = Fraction(current << t, 3**(q + added) * z)
                    require(factor >= 1, ("factor", x, z, t))
                    if current <= 128:
                        require(current > 64, ("entry", x, z, t))
                        clocks += 1
                        break
                    bit = current % 2
                    current = (3**bit * current + bit) // 2
                    added += bit
    return lifts, clocks


def constants():
    require(3**1000 < 2**1586, "log2(3) upper bound")
    require(3**2 > 2**3, "log2(3) lower bound")
    require(10**4 < 2**7 * 3**4, "delayed orbit multiplier")
    # log(2) < 7/10 follows from the first four exponential terms.
    a = Fraction(7, 10)
    require(1 + a + a**2 / 2 + a**3 / 6 > 2, "log(2)")
    require(Fraction(9, 40000) - a / 5000 > Fraction(1, 12000),
            "Hoeffding union exponent")
    upper = Fraction(1586, 1000)
    require(2 * Fraction(1, 1000) + upper * Fraction(103, 100)
            < 8 * (1 - upper / 2), "deadline")
    require(Fraction(4, 7) * Fraction(4999, 5000) - Fraction(1, 2)
            - Fraction(1, 2000) > Fraction(69, 1000), "grade gap")


if __name__ == "__main__":
    constants()
    print("integer constants OK")
    print("pair rows, recovered, opposite signs, congruence hits", final_digit_recovery())
    print("nonsmooth probe ratios", probe_ratios())
    print("first-entry transitions", first_entry_records())
    print("lift identities, early returns by 35 further steps", translated_starts())
