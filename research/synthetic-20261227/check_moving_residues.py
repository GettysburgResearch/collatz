"""Exact checks of the moving-residue examples, independent of asymptotic claims.

Run with Python 3.10+ and no third-party packages. All checks use integers.
"""

from itertools import groupby, product
from math import isqrt


def order_two(number):
    assert number
    return (number & -number).bit_length() - 1


def order_three(number):
    assert number
    exponent = 0
    while number % 3 == 0:
        exponent += 1
        number //= 3
    return exponent


def digit_check():
    count = 0
    for value in range(1, 2**16):
        position = 0
        for bit, digits in groupby(format(value, "b")[::-1]):
            length = len(list(digits))
            end = position + length
            multiple = ((value >> end) + int(bit)) << end
            assert multiple > 0 and order_two(multiple) == end
            assert abs(value - multiple) <= 1 << position
            position = end
            count += 1
    return count


def example(height):
    """Replay Section 8 and compare three counts at half-height precision."""
    period = isqrt(height)
    odd = 0
    power = 1
    while power < 2**period:
        odd += 1
        power *= 3
    denominator = power - 2**period
    correction0 = 2**odd - power
    correction = correction0
    modulus = 2**height
    x = modulus + (correction0 * pow(denominator, -1, modulus)) % modulus
    witness0 = denominator * x - correction0
    a0, b0 = order_two(witness0), order_three(witness0)
    assert a0 >= height
    departures = 0
    counts = [0, 0, 0]
    spread = 0
    half = (height + 1) // 2
    odd_power = 3**b0
    for date in range(height + 1):
        parity = int(date % period < odd)
        witness = denominator * x - correction
        assert witness > 0 and witness << date == witness0 * 3**departures
        assert order_two(witness) == a0 - date
        quotient, remainder = divmod(witness, odd_power)
        assert remainder == 0 and quotient % 3
        assert (witness & -witness) * odd_power >= modulus
        assert -(1 << (4 * period)) < correction < 0
        assert date % period or correction == correction0
        spread = max(spread, abs(x.bit_length() - 1 - height))
        counts[0] += a0 - date >= half
        counts[1] += odd_power >= 1 << half
        counts[2] += ((witness & -witness) * odd_power) >= 1 << half
        if date == height:
            break
        assert x % 2 == parity == correction % 2
        x = (3**parity * x + parity) // 2
        correction = (3**parity * correction + denominator * parity) // 2
        departures += parity
        odd_power *= 3**parity
    assert spread <= 4 * period + 4
    assert counts[2] == height + 1
    return height, period, odd, spread, *counts


def check_templates():
    """For all short words, verify the past and future tests at every split."""
    count = 0
    for length in range(1, 10):
        for word in product((0, 1), repeat=length):
            odd = sum(word)
            correction = 0
            for i, bit in enumerate(word):
                correction = 3**bit * correction + bit * (1 << i)
            denominator = 2**length - 3**odd
            modulus = 2 ** (3 * length)
            x = modulus + correction * pow(denominator, -1, modulus) % modulus
            correction0 = correction
            past_odd = 0
            for t, bit in enumerate(word * 3):
                value = x * denominator - correction
                assert value and value % (1 << (3 * length - t)) == 0
                assert value % 3**past_odd == 0
                assert x % 2 == correction % 2 == bit
                correction = (3**bit * correction + denominator * bit) // 2
                x = (3**bit * x + bit) // 2
                past_odd += bit
                count += 1
            assert correction == correction0
    return count


def check_splits():
    """Compare both sides of (13) on the all-odd examples for many splits."""
    gamma_scale = 10_000
    gamma = 15_849
    assert 1 << gamma < 3**gamma_scale < 1 << (gamma + 1)
    kappa = gamma - gamma_scale
    count = 0
    denominator = 6
    for height in (64, 256, 1024):
        masks = [0] * (denominator + 1)
        for t in range(height):
            power = 3**t
            x = (power << (height - t)) - 1
            assert x % 2 == 1
            for level in range(denominator + 1):
                if (1 << (denominator * (height - t))) >= x**level:
                    masks[level] |= 1 << t
        for alpha in range(denominator):
            length = masks[alpha].bit_count()
            assert masks[alpha] == (1 << length) - 1
            for beta in range(denominator - alpha):
                if alpha + beta == 0:
                    continue
                marks = 0
                for t in range(length):
                    x = (3**t << (height - t)) - 1
                    marks += 3 ** (denominator * t) >= x**beta
                weighted = (gamma * denominator - beta * kappa) * marks
                upper = (denominator - alpha - beta) * (
                    gamma_scale * height + kappa * length
                )
                # Compare at the scale of the bounded rounding error in Section 8.
                assert abs(weighted - upper) <= 4 * denominator * gamma_scale
                count += 1
    return count


if __name__ == "__main__":
    print("maximal runs checked", digit_check())
    print("periodic positions checked", check_templates())
    print("all-odd mixed examples checked", check_splits())
    print("H period odd max_floor_height_deviation binary odd_prime mixed")
    for size in (64, 128, 256, 576, 1024, 2304, 4096):
        print(*example(size))
