"""Replay the affine chart control on exact signed rational sources."""

from fractions import Fraction


def odd_core(integer):
    return integer // (abs(integer) & -abs(integer)) if integer else 0


def signed_color(source):
    """Clear powers of three in at most one odd departure per power."""
    while source.denominator > 1 and source:
        source = 3 * Fraction(odd_core(source.numerator), source.denominator) + 1
    return int(source <= 0)


def crossing_numerator(magnitude, depth):
    """Recover the positive power sum for a wrong-sign source, if any."""
    current = magnitude
    partial = 0
    multiplier = 1
    for grade in range(depth, 0, -1):
        if not current:
            return None
        low_bit = current & -current
        multiplier *= low_bit
        odd_part = current // low_bit
        hurdle = 3 ** (grade - 1)
        if odd_part < hurdle:
            return partial + multiplier * odd_part
        partial += multiplier * hurdle
        current = odd_part - hurdle
    return None


def main():
    edges = 0
    sums = 0
    for depth in range(6):
        power = 3**depth
        for numerator in range(-700, 701):
            source = Fraction(numerator, power)
            color = signed_color(source)
            assert color == signed_color(2 * source)
            edges += 1
            if numerator % 2:
                assert color == signed_color(3 * source + 1)
                edges += 1
            if numerator < 0 and source.denominator == power:
                reconstructed = crossing_numerator(-numerator, depth)
                assert (reconstructed is not None) == (color == 0)
                if reconstructed is not None:
                    assert reconstructed == -numerator
                    sums += 1
    punctures = 0
    for exponent in range(1, 16):
        mesh = Fraction(64**exponent, 9)
        bad = -Fraction(1, 64**exponent)
        good = 19 * bad
        for coordinate, expected in ((bad, 0), (good, 1)):
            for lift in (1, 2, 4, 16):
                actual_mesh = lift * mesh
                source = actual_mesh * coordinate
                assert (source + actual_mesh).denominator == 1
                assert signed_color(source) == expected
                punctures += 1
    print(f"{edges} invariant edges, {sums} crossing expansions, "
          f"{punctures} rational puncture/control lifts passed")


if __name__ == "__main__":
    main()
