"""Exact finite controls for the mechanical ternary address and signed cycles.

This checks endpoint conventions, the rational periodic-sum congruence, and
the signed balanced-cycle denominator. It does not verify Roth's theorem,
the logarithmic-form input, or any all-scale asymptotic claim.
"""

from math import gcd


def require(condition, detail):
    if not condition:
        raise RuntimeError(detail)


def periodic_shadows():
    # Consecutive candidates are checked arithmetically on the entire claimed
    # common prefix; their decimal approximations are never used in this test.
    convergents = ((2, 1), (3, 2), (8, 5), (19, 12), (65, 41),
                  (84, 53), (485, 306), (1054, 665), (24727, 15601))
    clocks_checked = 0
    congruences = 0
    for (p, q), (p_next, q_next) in zip(convergents, convergents[1:]):
        require(abs(p * q_next - q * p_next) == 1, (p, q, "Farey"))
        upper = (1 << p) > 3 ** q
        require(upper != ((1 << p_next) > 3 ** q_next), (p, q, "sides"))
        shift = 2 if upper else 3

        def periodic_clock(index):
            return (index * p + (q - 1 if upper else 0)) // q

        numerator = sum(3 ** (i - 1) * (1 << (p - periodic_clock(i)))
                        for i in range(1, q + 1))
        denominator = (1 << shift) * ((1 << p) - 3 ** q)
        require(numerator % 2 == 1, (p, q, "odd numerator"))
        require(denominator % 3 != 0, (p, q, "ternary unit"))
        require((denominator >> shift) % 2 != 0, (p, q, "dyadic order"))

        prefix_numerator, previous_clock, power_three = 0, 0, 1
        length = q + q_next - 1
        for i in range(1, length + 1):
            power_three *= 3
            # Since 3**i is never a power of two, bit_length is ceil(i log_2 3).
            clock = 2 + power_three.bit_length()
            require(clock == shift + periodic_clock(i), (p, q, i, "clock"))
            require(periodic_clock(i + q) == periodic_clock(i) + p,
                    (p, q, i, "period"))
            prefix_numerator = ((prefix_numerator << (clock - previous_clock))
                                + power_three // 3)
            previous_clock = clock
            clocks_checked += 1
        difference = (prefix_numerator * denominator
                      - (numerator << previous_clock))
        require(difference % power_three == 0, (p, q, "3-adic prefix"))
        congruences += 1
    return clocks_checked, congruences


def balanced_denominators():
    cases = 0
    for length in range(2, 26):
        for ones in range(1, length):
            if gcd(length, ones) != 1:
                continue
            word = [((i + 1) * ones) // length - (i * ones) // length
                    for i in range(length)]
            denominator = (1 << length) - 3 ** ones
            require(denominator != 0, (length, ones))
            for rotation in range(length):
                rotated = word[rotation:] + word[:rotation]
                numerator = 0
                for i, odd in enumerate(rotated):
                    numerator = 3 ** odd * numerator + odd * (1 << i)
                require(gcd(numerator, denominator) == 1,
                        (length, ones, rotation, "reduced denominator"))
                state = numerator
                for odd in rotated:
                    require(state % 2 == odd, (length, ones, "parity"))
                    state = (3 ** odd * state + odd * denominator) // 2
                require(state == numerator, (length, ones, "cycle"))
                cases += 1
    return cases


if __name__ == "__main__":
    clocks, congruences = periodic_shadows()
    cycles = balanced_denominators()
    print(f"{clocks} exact clocks; {congruences} periodic congruences; "
          f"{cycles} signed balanced cycle phases")
