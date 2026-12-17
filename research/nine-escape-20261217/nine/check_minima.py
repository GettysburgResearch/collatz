"""Exact finite controls for MINIMA.md. Run with python3 -B check_minima.py."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from check_flux import next_mass
from check_transfer import require, words, numerator


def critical_clock(depth):
    # Smallest positive-power binary exponent with 2^k >= 3^depth.
    return (3**depth - 1).bit_length()


def failures(n, y):
    """Direct enumeration of inverse words at their first strict expansion."""
    result = []
    for d in range(1, n + 1):
        m = 3**d
        for total in range(d, critical_clock(d)):
            for positions in words(d, total):
                if any(value < critical_clock(j)
                       for j, value in enumerate(positions[:-1], 1)):
                    continue
                delta = (y << total) - numerator(positions, total)
                if delta % m:
                    continue
                x = delta // m
                require(0 < x < y and x % 2, x, y, positions)
                require(2 * m <= 3 * (1 << total), x, y, total)
                result.append((x, d, total))
    return sorted(result)


def forward(n, cutoff):
    """Enumerate trajectories once, checking candidate successors directly."""
    result = defaultdict(list)
    for x in range(1, cutoff, 2):
        y = x
        powers = [F(1)]
        clock = 0
        for d in range(1, n + 1):
            v = 3*y + 1
            gap = (v & -v).bit_length() - 1
            clock += gap
            y = v >> gap
            multiplier = F(3**d, 1 << clock)
            if multiplier > 1 and all(a > multiplier for a in powers[1:]):
                require(y > x)
                if y <= cutoff:
                    result[y].append((x, d, clock))
            powers.append(multiplier)
    return result


def check():
    rows = [[F(1)]]
    tests = words_checked = occupied = 0
    for n in range(1, 6):
        vals = next_mass(rows[-1])
        rows.append(vals)
        top = critical_clock(n)

        @lru_cache(maxsize=None)
        def restricted(depth, total, y):
            """Normalize by 3^(n-depth), summing geometric tails exactly."""
            remain = n - depth
            if total >= top:
                return rows[remain][y % (3**remain)]
            require(remain > 0)
            modulus = 3**remain
            period = 2 * (modulus // 3)
            bound = top - total
            lower = max(1, critical_clock(depth + 1) - total)
            value = F(0)
            for g in range(lower, bound + period):
                shifted = (y << g) - 1
                if shifted % 3:
                    continue
                target = (shifted // 3) % (modulus // 3)
                weight = F(3, 1 << g)
                if g >= bound:
                    # The next trit repeats with period 2*3^(remain-1).
                    weight /= 1 - F(1, 1 << period)
                value += weight * restricted(depth+1, min(total+g, top), target)
            return value

        cutoff = 2*len(vals) - 1
        by_target = forward(n, cutoff)
        for y in range(1, cutoff + 1, 2):
            terms = failures(n, y)
            require(terms == sorted(by_target[y]), n, y, terms, by_target[y])
            first_failure = sum(
                F(3**d, 1 << s) * rows[n-d][x % (3**(n-d))]
                for x, d, s in terms
            )
            base = restricted(0, 0, y % (3**n))
            require(base + first_failure == vals[y % (3**n)], n, y)
            tests += 1
            words_checked += len(terms)
            occupied += int(base > 0)
    return tests, words_checked, occupied


if __name__ == "__main__":
    print("Full trit cells, crossing words, nonzero restricted cells", *check())
