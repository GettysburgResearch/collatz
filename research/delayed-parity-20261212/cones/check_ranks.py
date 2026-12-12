"""Exact small shifted-dyadic collision tests for RANKS.md, Section 2."""

from itertools import combinations

from check_siblings import negative_output


def require(condition):
    if not condition:
        raise AssertionError


def output(depth, excess_cap, positions):
    """Compute (F_w(-1)+1) times 2**(depth + excess_cap)."""
    gaps = [1] * depth
    for a in positions:
        gaps[-1-a] += 1
    v, n = negative_output(gaps)
    return ((1 << n) + v) << (excess_cap-len(positions))


def representations(z, depth, excess_cap):
    """All nondecreasing extra-position lists for an exact dyadic target."""
    unit = 1 << (depth+excess_cap)

    def invert(v, left, remaining):
        if v == 0:
            yield ()
            return
        if left == 0 or v < 0:
            return
        # Undo the last gap with e extra halvings. Express the shifted
        # previous value with the same common binary denominator.
        for e in range(remaining+1):
            prev, rem = divmod(((v-unit) << e) + unit, 3)
            if rem or prev < 0:
                continue
            for positions in invert(2*prev, left-1, remaining-e):
                yield (depth-left,)*e + positions

    return sorted(invert(z, depth, excess_cap))


def check(depth, excess_cap):
    unit = 1 << (depth+excess_cap)
    spacing = 7
    tested = ties = 0
    for r in range(1, min(depth//spacing+1, excess_cap)):
        for positions in combinations(range(spacing, depth), r):
            if any(y-x < spacing for x, y in zip(positions, positions[1:])):
                continue
            v = output(depth, excess_cap, positions)
            for d in range(4):
                for offset in range(-4, 5):
                    candidate = (v << d) + offset*unit
                    actual = representations(candidate, depth, excess_cap)
                    expected = []
                    if d == 0 and offset == 0:
                        a = positions[-1]
                        expected = sorted([positions, positions[:-1]+(a-1, a-1)])
                        ties += 1
                    require(actual == expected)
                    for w in actual:
                        require(output(depth, excess_cap, w) == candidate)
                    tested += 1
    # A small isolated position does admit a different collision.
    # This also checks that the search sees the shifted alternatives.
    v = output(depth, excess_cap, (6,))
    require(representations(v-4*unit, depth, excess_cap)
            == [(0, 2, 3, 3), (0, 2, 4)])
    return tested, ties


if __name__ == "__main__":
    for depth, cap in [(21, 7), (28, 8), (35, 9)]:
        print("depth, cap, shifted tests, pairs", depth, cap, *check(depth, cap))
