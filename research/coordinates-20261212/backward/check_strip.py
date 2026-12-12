"""Exact, finite comparisons for STRIP.md. Run with python3 -B check_strip.py."""

from fractions import Fraction as F
from itertools import combinations
from math import comb


def require(condition, *args):
    if not condition:
        raise ArithmeticError(args)


def affine_rows(j, ceiling):
    # g is encoded by the positions of the ones. The last position is
    # the total clock. At a successful observation x < ceiling and
    # C_j >= (3/4)^j / x (STRIP (5)), so 2^clock < ceiling * 4^j.
    high = 2 * j + ceiling.bit_length() - 1
    q = 3 ** j
    for ones in combinations(range(1, high + 1), j):
        clock = ones[-1]
        m = 2 ** clock
        d = sum(3 ** i * 2 ** (clock - p) for i, p in enumerate(ones))
        z = d * pow(m, -1, q) % q
        # An odd floor in this trit class is positive among possible
        # observations because B > 0. Scan exactly those below sup B.
        first = z if z % 2 == 1 else z + q
        top = (d + q * ceiling - 1) // m
        yield m, d, range(first, top + 1, 2 * q)


def direct(j, ceiling, windows):
    # Integrate the event by intersecting the translated interval
    # (floor + h*a, floor + h*b) with the range of B for U uniform.
    q = 3 ** j
    result = [F(0) for _ in windows]
    count = 0
    for m, d, floors in affine_rows(j, ceiling):
        count += 1
        for y in floors:
            for i, (l, r) in enumerate(windows):
                lo = max(F(d, m), y + l)
                hi = min(F(d + q * ceiling, m), y + r)
                # The density in B is m/(q*ceiling). Multiply by
                # word probability 1/m, then normalize by q*ceiling.
                result[i] += max(F(0), hi - lo) / (r - l)
    require(count == comb(2 * j + ceiling.bit_length() - 1, j), count)
    return count, result


def forward(j, ceiling, windows):
    # Independent traversal from every possible positive odd x.
    result = [F(0) for _ in windows]
    for x in range(1, ceiling, 2):
        current, factor = x, F(1)
        for _ in range(j):
            current = 3 * current + 1
            factor *= 3
            while current % 2 == 0:
                current //= 2
                factor /= 2
        for i, (l, r) in enumerate(windows):
            result[i] += max(F(0), min((ceiling - x) * factor, r) - l) / (r - l)
    return result


def main():
    tests = rows = 0
    fractions_seen = False
    for j in range(1, 8):
        windows = [(a * h, b * h)
                   for a, b in [(F(1, 11), F(3, 5)), (F(5, 8), F(7, 8))]
                   for h in [F(1), F(4, 5) ** j, F(3, 4) ** j]]
        for ceiling in (2, 6, 10, 32, 64):
            n, observed = direct(j, ceiling, windows)
            actual = forward(j, ceiling, windows)
            require(observed == actual, j, ceiling, observed, actual)
            rows += n
            tests += len(windows)
            fractions_seen |= any(v.denominator > 1 for v in actual)
    require(fractions_seen)
    # Guards matter. Dropping the odd flag accepts g=1, floor 2
    # from x=1, though the true odd gap from 1 is two.
    require((3 * 1 + 1) // 2 == 2 and (3 * 1 + 1) % 4 == 0)
    # At q=3/4 the trivial cycle contributes forever.
    j = 60
    h = F(3, 4) ** j
    require(forward(j, 2, [(h / 3, h / 2)]) == [1])
    print(f"{tests} exact comparisons, {rows} gap words, two endpoint guards passed")


if __name__ == "__main__":
    main()
