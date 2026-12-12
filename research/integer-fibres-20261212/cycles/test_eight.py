"""Recompute the two-sheet transfer bound and grid counts of EightShifts.md."""

from collections import Counter
from fractions import Fraction as Q
from itertools import product


def two_sheets():
    # For each cut use a finer slope than in the Lean certificate.
    a, b = 15849625, 10**7
    for j in range(1, 20):
        q, r = divmod(2 * j * a, b)
        assert r and 2**q < 3 ** (2 * j) < 2 ** (q + 1)
    cuts = {(t - j * a) % b for j in range(20) for t in [0, b // 2]}
    assert len(cuts) == 40
    counts = []
    for x in cuts:
        # The shifted indices u_i = q_i + floor((x+i*a)/b)
        # form a strictly increasing sequence.
        ways = Counter({-100: 1})
        for i in range(20):
            y, r = divmod(x + i * a, b)
            choices = range(y, y + 2 + int(2 * r >= b))
            ways = Counter(
                {v: sum(n for u, n in ways.items() if u < v) for v in choices}
            )
        counts.append(sum(ways.values()))
    assert max(counts) ** 3 < 3**40
    print(f"20 dates, {len(cuts)} cuts, maximum words = {max(counts)}")


def enumerate_sheets(d):
    # Delta_j = j/d - R_j. Normalize min Delta_j to zero and
    # rotate the grid to put a minimum first. Delta_j - j/d is integral.
    # The spread bound 2 then gives at most two options per remaining point.
    for vector in product((0, 1), repeat=d - 1):
        cells = [0] + [j + d * v for j, v in enumerate(vector, 1)] + [0]
        span = Q(max(cells), d)
        jumps = Counter((a + 1 - b) // d for a, b in zip(cells, cells[1:]))
        yield span, jumps


def check_grid():
    gamma_hi = Q(65, 41)
    for d in [2, *range(3, 16, 2)]:
        for width, jumps in enumerate_sheets(d):
            assert sum(jumps.values()) == d
            assert sum(j * v for j, v in jumps.items()) == 1
            if width < 1:
                assert width == Q(d - 1, d) and jumps[1] == 1
                c = 1 + (gamma_hi - 1) * (1 - width)
            else:
                assert Q(d - jumps[0], d) <= width - 1 + Q(2, d)
                c = 2 - width
            if d == 2:
                if width < 1:
                    assert jumps[0] == jumps[1] == 1
                    continue  # separate transfer estimate of two_sheets()
                loss = c
            elif d == 3:
                loss = c * (1 - Q(jumps[0] * 17 + jumps[1] * 8, 25 * d))
            else:
                loss = c * Q(d - jumps[0], d)
            assert loss < Q(19, 36), (d, width, jumps, loss)
    print("configurations for order 2 and odd orders through 15 checked")


if __name__ == "__main__":
    two_sheets()
    check_grid()
