"""Finite arithmetic tests for DIFFERENCE.md. No positive-cycle assumption."""
from fractions import Fraction
from math import comb
from random import Random


def derivative(row):
    m = len(row) - 1
    return sum((-1) ** (m - i) * comb(m, i) * x for i, x in enumerate(row))


def main():
    rng = Random(37487)
    count = 0
    for m in (1, 3, 9, 27, 81):
        for _ in range(100):
            scale = rng.randrange(10**15)
            ratio = Fraction(rng.randrange(99, 102), 100)
            a = rng.choice((2, 4))
            tags = [rng.choice((1, 2)) for _ in range(m + 1)]
            ideal = [scale * ratio**j for j in range(m + 1)]
            x = [round(y) for y in ideal]
            x = [v + (-pow(3, -1, a) * c - v) % a for v, c in zip(x, tags)]
            y = [(3*v + c) // a for v, c in zip(x, tags)]
            error = max(abs(p - q) for p, q in zip(ideal, x))
            kx = derivative(x)
            ky = derivative(y)
            assert abs(kx - scale * (ratio - 1)**m) <= (2**m)*error
            assert a * ky == 3 * kx + derivative(tags)
            assert (a * ky + 1) % 3 - 1 == tags[-1] - tags[0]
            count += 1
    print(count, "finite arrays passed")


if __name__ == "__main__":
    main()
