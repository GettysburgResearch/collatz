"""Check the finite phase minima in the positive denominator-five example."""
from fractions import Fraction


def odd_step(numerator):
    three_n_plus_five = 3 * numerator + 5
    exponent = (three_n_plus_five & -three_n_plus_five).bit_length() - 1
    return three_n_plus_five >> exponent, exponent


def arrival(numerator):
    seen = set()
    odds = clocks = 0
    while numerator != 19:
        if numerator in seen:
            return None
        seen.add(numerator)
        numerator, exponent = odd_step(numerator)
        odds += 1
        clocks += exponent
    return odds, clocks


def parent(numerator, exponent):
    value, remainder = divmod((numerator << exponent) - 5, 3)
    return value if remainder == 0 and value > 0 else None


def outer_words(root):
    yield root, 0, 0
    for first in range(1, 5):
        child = parent(root, first)
        if child is None:
            continue
        if first <= 2:
            yield child, 1, first
        for second in (1, 2):
            leaf = parent(child, second)
            if leaf is not None:
                yield leaf, 2, first + second


def check():
    if 32 * 29**3 <= 92**3:
        raise ArithmeticError("threshold cube")
    minima = {}
    roots = []
    comparisons = 0
    for root in range(1, 28, 2):
        hit = arrival(root)
        if hit is None:
            continue
        roots.append(root)
        q, t = hit
        for numerator, extra_q, extra_t in outer_words(root):
            comparisons += 1
            total_q, total_t = q + extra_q, t + extra_t
            phase = total_q % 3
            cube = numerator**3 * Fraction(2)**(5 * total_q - 3 * total_t)
            previous = minima.get(phase)
            if previous is None or cube < previous[0]:
                minima[phase] = cube, numerator
            elif cube == previous[0] and numerator != previous[1]:
                raise ArithmeticError("distinct tied odd numerators")
    expected = {0: (2744, 7), 1: (864, 3), 2: (Fraction(9261, 4), 21)}
    if minima != expected:
        raise ArithmeticError((minima, expected))
    print("Small cycle-basin numerators", roots)
    print("Finite comparisons", comparisons)
    for phase in sorted(minima):
        value, numerator = minima[phase]
        print("Phase", phase, "numerator", numerator, "cube", value)


if __name__ == "__main__":
    check()
