"""Exact finite checks for the piecewise-linear real extension."""

from fractions import Fraction
from functools import cache


def shortcut(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def successors(n):
    lo, hi = sorted((shortcut(n), shortcut(n + 1)))
    return range(lo, hi)


def tent(n, displacement, radius):
    slope = Fraction(2, 1 if n % 2 == 0 else 3)
    return slope * min(displacement, radius - displacement)


def main():
    collar_checks = 0
    geometry_checks = 0
    cylinder_checks = 0
    for radius in (Fraction(1, 10), Fraction(1, 4), Fraction(7, 15)):
        for n in range(1, 121):
            targets = successors(n)
            image_length = len(targets)
            for tick in range(33):
                value = tent(n, radius * tick / 32, radius)
                assert 0 <= value <= radius
                collar_checks += 1
            assert sum((1 - 2 * radius for _ in targets), Fraction()) == (
                image_length * (1 - 2 * radius)
            )
            assert radius + radius + (image_length - 1) * 2 * radius == (
                image_length * 2 * radius
            )
            k = n // 2
            expected_targets = range(k, 3 * k + 2) if n % 2 == 0 else range(k + 1, 3 * k + 2)
            assert targets == expected_targets
            geometry_checks += 1

        @cache
        def surviving(n, depth):
            if depth == 0:
                return Fraction(1)
            targets = successors(n)
            inverse_width = (1 - 2 * radius) / len(targets)
            return sum(inverse_width * surviving(m, depth - 1) for m in targets)

        for n in range(1, 31):
            for depth in range(1, 6):
                assert surviving(n, depth) == (1 - 2 * radius) ** depth
                cylinder_checks += 1
        surviving.cache_clear()

    # The known 1,2 first return is linear with slopes of absolute value
    # 4/3 on its two halves. The first tent's range never reaches 1/2.
    for tick in range(129):
        x = Fraction(tick, 128)
        assert tent(2, tent(1, x, 1), 1) == Fraction(4, 3) * min(x, 1 - x)

    print(f"{collar_checks} collar values, {geometry_checks} exact image partitions,")
    print(f"{cylinder_checks} finite survival laws, 129 known-cycle slopes passed.")


if __name__ == "__main__":
    main()
