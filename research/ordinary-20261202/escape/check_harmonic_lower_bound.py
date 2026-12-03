"""Directed integer upper bound for the depth-13 ternary harmonic mass."""

from array import array
from fractions import Fraction


ATOM_SCALE = 1 << 40
SUM_SCALE = 1 << 52
CUTOFF = 65_535


def upper_layer(previous, depth):
    modulus = 3 * len(previous)
    period = 2 * len(previous)
    bounds = array('Q', [0]) * modulus
    doubled_residue = 1
    current = (1 << depth) * ATOM_SCALE
    # Every pass stays an upper bound. The warm-up removes the arbitrary
    # initial overestimate before recording the next full period.
    passes = 2 + 70 // period
    for pass_index in range(passes):
        for _ in range(period):
            numerator = doubled_residue + (modulus if doubled_residue % 2 else 0)
            residue = numerator // 2
            extra = 0
            if doubled_residue % 3 == 1:
                extra = 3 * previous[(doubled_residue - 1) // 3]
            current = (current + extra + 1) // 2
            if pass_index == passes - 1:
                bounds[residue] = current
            doubled_residue = residue
        if doubled_residue != 1:
            raise ValueError('incorrect unit period')
    return bounds


def main():
    bounds = array('Q', [ATOM_SCALE])
    for depth in range(1, 14):
        bounds = upper_layer(bounds, depth)
    modulus = len(bounds)
    rounded_sum = 0
    for y in range(1, CUTOFF + 1, 2):
        divisor = ATOM_SCALE * y * (3 * y + 1)
        rounded_sum += (bounds[y % modulus] * SUM_SCALE + divisor - 1) // divisor
    if modulus != 3**13 or rounded_sum != 644_779_289_646_892:
        raise ValueError('finite mass receipt mismatch')
    upper = (Fraction(rounded_sum, SUM_SCALE) + Fraction(modulus, 3 * CUTOFF**2)
             + Fraction(1, 6 * modulus))
    log_lower = Fraction(1, 7) + Fraction(1, 3 * 7**3)
    if not upper < Fraction(1434, 10_000) < log_lower:
        raise ValueError('harmonic mass failed to separate')
    print(f'depth 13, period modulus {modulus}, rounded numerator {rounded_sum}; '
          'total mass < 0.1434 < log(4/3)/2')


if __name__ == '__main__':
    main()
