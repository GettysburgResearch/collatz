"""Check the two-edit ternary law and strict gain in ThreeDensity.md."""

from fractions import Fraction
from functools import cache

from check_density import (D, POWER, R, compress, markers, require, residual,
                           small_union)


K, J = 80, 128
UNIT = 3**K * 4**J


def both(threshold=49):
    """Include the new signed data from paths on the 17 cycle."""
    out = markers()
    for m in range(1, 1 << (R - 1), 2):
        x, steps, odds = m, 0, 0
        seen = set()
        while x != 61 and x not in seen:
            require(steps < 200)
            seen.add(x)
            steps += 1
            odds += x % 2
            x = (3 * x - 1) // 2 if x % 2 else x // 2
        if x == 61:
            grade = 11 * odds - 7 * steps
            for e in range(R):
                if grade + 7 * e >= threshold:
                    out.append((e, m))
    require(len(out) == len(set(out)))
    require(all(m <= 2**e for e, m in out))
    return out


@cache
def terminal(j, d):
    """Upper bound after ignoring further residue overlaps, in units of 1/UNIT."""
    if 2**j < 3**d:
        return UNIT // 3**d
    if d == K:
        return 3**d * (UNIT // 4**j)
    tail = 3**d * (UNIT // 4**J)
    return tail + sum(terminal(i, d+1) for i in range(j+1, J+1))


def main():
    data = both()
    require(len(data) == 347)
    covered = small_union(data)
    require(sum(covered[D]) == 255645)
    cost = residual(data, covered, UNIT, terminal)
    upper = 1 - Fraction(255645, POWER[D])
    lower = upper - Fraction(cost, UNIT) - Fraction(1, 2**R)
    require(Fraction(63, 125) < lower < upper < Fraction(519, 1000))
    print(f"Two-edit survival bounds {float(lower):.9f}, {float(upper):.9f}")

    old = markers()
    first = small_union(old)
    cutoff = 17
    # A superset of possible one-edit signed data for intermediate E.
    old.extend((e, m) for e in range(R, cutoff) for m in range(1, 2**e, 2))
    # Include all one-edit markers on both sides. Every new marked class
    # therefore has to come from the signed 17 cycle.
    for delay, total, target, denom in [(0, covered, 34, 25000),
                                        (1, small_union(both(53)), 20, 50000)]:
        exclude = bytearray(not a or b for a, b in zip(total[D], first[D]))
        require(POWER[D] - sum(exclude) == target)
        cost = residual(old, compress(exclude), UNIT, terminal)
        gain = Fraction(target, POWER[D]) - Fraction(cost, UNIT) - Fraction(1, 2**cutoff)
        require(gain > Fraction(1, denom))
        print(f"Delay {delay}, lower bound on gain {float(gain):.9f}")


if __name__ == "__main__":
    main()
