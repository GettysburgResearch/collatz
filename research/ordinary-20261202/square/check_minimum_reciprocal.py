"""Exact harmonic upper bound on positive-mass nonstandard Collatz minima."""
from fractions import Fraction


FLOOR_BITS = 71
LAST_DEPTH = 1024
WEIGHT_UNIT = 10**12
SLACK_DENOMINATOR = 2**28


def number_of_surviving_words():
    # Count every parity word whose homogeneous multiplier at every prefix
    # is at least 1 - 2^-28. All positive-mass nonstandard minima pass.
    counts = [1]
    totals = [1]
    lowest_grade = 0
    lowest_power = 1
    for depth in range(1, LAST_DEPTH + 1):
        threshold = (SLACK_DENOMINATOR - 1) << depth
        while SLACK_DENOMINATOR * lowest_power < threshold:
            lowest_grade += 1
            lowest_power *= 3
        updated = [0] * (depth + 1)
        for grade in range(lowest_grade, depth + 1):
            updated[grade] = counts[grade - 1]
            if grade < depth:
                updated[grade] += counts[grade]
        counts = updated
        totals.append(sum(counts))
    return totals


def worst_lift_weights():
    weights = []
    for extra_bits in range(12):
        lifts = 1 << extra_bits
        # Dropping r >= 0 from each denominator increases its reciprocal.
        # At most two residue classes of the lift index mod 3 are allowed.
        upper = [(WEIGHT_UNIT * lifts + lifts + j - 1) // (lifts + j)
                 for j in range(lifts)]
        weights.append(max(sum(u for j, u in enumerate(upper) if j % 3 != bad)
                           for bad in range(3)))
    return weights


def main():
    assert 3**FLOOR_BITS * SLACK_DENOMINATOR < 4**FLOOR_BITS
    totals = number_of_surviving_words()
    weights = worst_lift_weights()
    finite_numerator = 0
    for depth in range(FLOOR_BITS, LAST_DEPTH + 1):
        best = min(totals[depth - extra] * weight
                   for extra, weight in enumerate(weights))
        finite_numerator += best << (LAST_DEPTH - depth)
    finite = Fraction(finite_numerator, WEIGHT_UNIT << LAST_DEPTH)

    # At every depth >= 100 the ending grade is at least 63*depth/100.
    assert 3**63 * SLACK_DENOMINATOR < 2**100 * (SLACK_DENOMINATOR - 1)
    ratio = 1 / (1 + 2 * Fraction(13, 100)**2)
    tail = ratio**(LAST_DEPTH + 1) / (1 - ratio)
    assert tail < Fraction(1, 10**12)
    upper = finite + tail
    assert upper < Fraction(13, 1000)
    displays = 10**13
    ceil_scaled = (upper.numerator * displays + upper.denominator - 1) // upper.denominator
    print(f'certified harmonic sum <= {ceil_scaled}/{displays} < 13/1000')
    print(f'last exact depth {LAST_DEPTH}; geometric tail < 1/10^12')


if __name__ == '__main__':
    main()
