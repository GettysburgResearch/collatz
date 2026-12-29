"""Finite trit and coefficient checks for Levels.md."""

from fractions import Fraction as F
from itertools import product


def main():
    units = [1, 2, 4, 5, 7, 8]
    for u, v in product(units, repeat=2):
        # The three patterns 00,10,11 after a common translation.
        items = [0, 3 * u, 3 * u + v]
        assert len({(x - y) % 9 for x in items for y in items if x != y}) == 6

    weights = [341, 85, 42, 20, 8, 16]

    def cost(n):
        terms = [n] + [n + j * n * (n - 1) for j in range(2, 7)]
        upper = sum(w * (x**10000).bit_length()
                    for w, x in zip(weights, terms))
        return F(upper - sum(weights), 1024 * 10000), F(upper, 1024 * 10000)

    p, q = cost(2), cost(3)
    low, high = 2 * p[0] - q[1], 2 * p[1] - q[0]
    assert 0 < low <= high and 3 * high <= 2 * p[0]
    assert 2**158496 < 3**100000 < 2**158497
    bound = (p[1] - low * F(41503, 100000)) / F(158496, 100000)
    print("p, q, upper rate", p, q, bound, float(bound))
    assert bound < F(415, 1000)


if __name__ == "__main__":
    main()
