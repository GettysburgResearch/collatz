"""Check physical tile rectangles and the integral test for proposed words."""

from functools import cache
from itertools import product

from check_carrier_tile_synchronization import column
from check_dual_carry_code import carry_word
from check_rational_base_front import step


@cache
def code(n):
    return tuple(carry_word(n))


def check_rectangle(start, parities, endpoint, padding):
    horizontal = code(endpoint) + (0,) * padding
    width = len(horizontal) + parities.count(0)
    for odd in reversed(parities):
        if odd:
            horizontal, vertical = column(1, horizontal)
            assert vertical == 0
        else:
            horizontal = (0,) + horizontal
    initial = code(start)
    assert width >= len(initial)
    assert horizontal == initial + (0,) * (width - len(initial))


def test_constant(start, proposed):
    numerator = start
    denominator = 1
    actual = start
    matches = True
    for odd in proposed:
        matches &= (actual % 2 == odd)
        actual = step(actual)
        if odd:
            numerator = 3 * numerator + denominator
        denominator *= 2
    assert (numerator % denominator == 0) == matches


def main():
    rectangles = 0
    for start in range(1, 257):
        n = start
        parities = []
        for t in range(33):
            if t in (0, 1, 2, 4, 8, 16, 32):
                for padding in (0, 3):
                    check_rectangle(start, parities, n, padding)
                    rectangles += 1
            parities.append(n % 2)
            n = step(n)
    candidates = 0
    for length in range(10):
        for proposed in product(range(2), repeat=length):
            for start in range(1, 65):
                test_constant(start, proposed)
                candidates += 1
    print(f"{rectangles} positive rectangles and {candidates} proposed words passed")


if __name__ == "__main__":
    main()
