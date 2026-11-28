"""Exact numerator and denominator checks on two ordinary Collatz arcs."""

from itertools import combinations_with_replacement
from math import gcd


def check_arc(start, length, extra, expected):
    state = start
    steps = 0
    prefixes = []
    visited = {start}
    for _ in range(length):
        prefixes.append(steps)
        value = 3 * state + 1
        exponent = (value & -value).bit_length() - 1
        steps += exponent
        state = value >> exponent
        assert state not in visited
        visited.add(state)

    gap = state - (start << extra)
    denominator = (1 << (steps + extra)) - 3**length
    assert 0 < 3 * gap + 1 < 1 << extra
    assert denominator > 0
    terms = [
        3 ** (length - 1 - index) << prefix
        for index, prefix in enumerate(prefixes)
    ]
    original = sum(terms)
    assert original == denominator * start + (gap << steps)

    smallest = denominator
    smallest_single = denominator
    for cuts in combinations_with_replacement(range(length), extra):
        used = 0
        numerator = 0
        for index, term in enumerate(terms):
            numerator += term << used
            while used < extra and cuts[used] == index:
                used += 1

        assert denominator * start < numerator < denominator * state
        reduced = denominator // gcd(numerator, denominator)
        smallest = min(smallest, reduced)
        if cuts[0] != cuts[-1]:
            continue
        smallest_single = min(smallest_single, reduced)
        after = cuts[0] + 1
        prefix_steps = (prefixes + [steps])[after]
        prefix = sum(terms[:after]) // 3 ** (length - after)
        tail = sum(terms[after:]) >> prefix_steps
        first = ((1 << extra) - 1) * prefix - 3**after * gap
        second = (gap << (steps - prefix_steps)) + ((1 << extra) - 1) * tail
        assert min(first, second) > 0
        assert (numerator + 3 ** (length - after) * first) % denominator == 0
        assert (numerator - (second << prefix_steps)) % denominator == 0

    assert (state, steps, smallest_single, smallest) == expected
    print(start, state, length, steps, smallest_single, smallest)


if __name__ == "__main__":
    check_arc(47, 17, 3, (377, 24, 1_015_513, 14_303))
    check_arc(27, 34, 4, (433, 50, 1_337_216_809_815_415, 18_698_410_261))
