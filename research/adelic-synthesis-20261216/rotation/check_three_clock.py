"""Exact check for CYCLE_THREE_CLOCK.md.

Run with: python3 -B rotation/check_three_clock.py
This checks a finite counterexample to a pointwise proof step.  It does not
construct a Collatz cycle and does not test the global translated identities.
"""

from itertools import product


VERTICES = tuple(product((0, 1), repeat=3))
HEIGHTS = {
    (0, 0, 0): 131,
    (0, 0, 1): 24,
    (0, 1, 0): 21,
    (0, 1, 1): 145,
    (1, 0, 0): 160,
    (1, 0, 1): 10,
    (1, 1, 0): 174,
    (1, 1, 1): 255,
}


def alternating_sum(values):
    return sum((-1) ** sum(v) * values[v] for v in VERTICES)


def main():
    bits = {v: HEIGHTS[v] % 2 for v in VERTICES}
    defects = {v: bits[v] * (2 * HEIGHTS[v] + 1) for v in VERTICES}

    assert min(HEIGHTS.values()) > 0
    assert len(set(HEIGHTS.values())) == len(VERTICES)
    assert alternating_sum(HEIGHTS) == 0
    assert alternating_sum(defects) == 0

    changes = []
    for direction in range(3):
        changes.append(any(
            bits[v] != bits[tuple(
                coordinate ^ (index == direction)
                for index, coordinate in enumerate(v)
            )]
            for v in VERTICES
            if v[direction] == 0
        ))
    assert changes == [True, True, True]

    print(
        "eight positive distinct heights; two mixed differences vanish; "
        "parity changes in all three directions"
    )


if __name__ == "__main__":
    main()
