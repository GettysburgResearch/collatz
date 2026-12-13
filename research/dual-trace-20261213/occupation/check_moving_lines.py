"""Finite checks for MOVING_LINES. All tests are exact rational comparisons."""

from collections import defaultdict
from fractions import Fraction
from math import comb, floor


def grade(x, n):
    q = 0
    for _ in range(n):
        odd = x % 2
        x = (3 * x + 1) // 2 if odd else x // 2
        q += odd
    return q


def words(n):
    result = [(1, 0, 0)]
    for i in range(n):
        result = [
            (d * (1 + 2 * b), c * (1 + 2 * b) + b * 2**i, q + b)
            for d, c, q in result
            for b in range(2)
        ]
    return result


def tile_count(all_words, m, h_t):
    # f_w(r)=(d r+c)/N. The ternary image contains y iff N y=c mod d.
    n2 = len(all_words)
    count = 0
    for d, c, _ in all_words:
        # The residue class has spacing d, the real window has width d/N.
        low = Fraction(d * m + c, n2) - h_t
        a = 0 if d == 1 else pow(n2, -1, d) * c % d
        y = a - d * floor((a - low) / d)
        if y < low + Fraction(d, n2):
            count += 1
    return count


def slice_count(n, m, h_t):
    return sum(
        grade(m - floor(h_t * 2**n / 3**q), n) == q
        for q in range(n + 1)
    )


def arrivals(limit):
    # Generating ordinary preimages and deleting the sole returning edge.
    layer = {1: (0, Fraction(1))}
    rows = []
    for k in range(limit + 1):
        odd = defaultdict(Fraction)
        actual = defaultdict(Fraction)
        children = {}
        for x, (q, a) in layer.items():
            assert a == Fraction(3**q, 2**k)
            u = a * x
            assert 0 < u <= 1
            actual[u] += a
            if x % 2:
                odd[u] += a
            children[2 * x] = q, a / 2
            if x % 3 == 2 and x != 2:
                children[(2 * x - 1) // 3] = q + 1, 3 * a / 2
        rows.append(odd)
        predicted = defaultdict(Fraction)
        for d, marks in enumerate(rows):
            for u, a in marks.items():
                predicted[u] += a / 2 ** (k - d)
        assert predicted == actual
        atom = sum(comb(k - 1, j - 1) for j in range(1, k + 1)) if k else 1
        assert Fraction(atom, 2**k) == (Fraction(1, 2) if k else 1)
        layer = children


def main():
    checks = 0
    for n in range(11):
        grid = words(n)
        for m in (-11, -2, -1, 0, 1, 3, 27, 108):
            for h_t in map(Fraction, ("-5", "-7/3", "-1/7", "0", "1/5", "1", "3/2")):
                x = slice_count(n, m, h_t)
                y = tile_count(grid, m, h_t)
                assert x == y, (n, m, h_t, x, y)
                assert x == slice_count(n, m + 2**n, h_t + 3**n)
                checks += 1
    arrivals(26)
    print(f"Checked {checks} tile and slice comparisons and first-hit rows 0 through 26.")


if __name__ == "__main__":
    main()
