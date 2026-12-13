"""Finite normalizations in EDGE. Run with python3 -B check_edge.py."""
from cmath import exp
from math import comb, pi


def binomial_row(l):
    return [comb(l, i) for i in range(l + 1)]


def check_diagonal(l):
    # Scale all the probabilities in (9) by 4**l.
    row = binomial_row(l)

    def mass(i):
        return row[i] if 0 <= i <= l else 0

    total = 0
    for gap in range(l + 2):
        for i in range(l + 1):
            first = mass(i) * 2**l - sum(
                mass(i) * mass(j - gap) - mass(j) * mass(i - gap)
                for j in range(i + 1, l + gap + 1)
            )
            second = mass(i - gap) * 2**l - sum(
                mass(j) * mass(i - gap) - mass(i) * mass(j - gap)
                for j in range(i)
            )
            assert first == second
            assert 0 <= first <= 2**l * min(mass(i), mass(i - gap))
            total += (1 + int(bool(gap))) * first
    assert total == sum(
        mass(i) * mass(j) * (2 * abs(i - j) + int(i == j))
        for i in range(l + 1) for j in range(l + 1)
    )


def check_parseval(n):
    size = 2 ** (n + 1)
    f = [[0] * size for _ in range(n + 1)]
    for x in range(size):
        y = x
        q = 0
        for _ in range(n):
            bit = y % 2
            q += bit
            y = ((1 + 2 * bit) * y + bit) // 2
        f[q][x] = 1 - 2 * (y % 2)
    roots = [exp(-2j * pi * h / size) for h in range(size)]
    for width in (1, 3, size // 2):
        for values in f + [[sum(v) for v in zip(*f)]]:
            means = [
                sum(values[(x + i) % size] for i in range(width))
                for x in range(size)
            ]
            lhs = sum(v * v for v in means) / (size * width**2)
            rhs = 0.0
            for h in range(1, size, 2):
                k = sum(roots[(i * h) % size] for i in range(width)) / width
                coeff = sum(
                    v * roots[(x * h) % size] for x, v in enumerate(values)
                ) / size
                rhs += abs(k * coeff) ** 2
            assert abs(lhs - rhs) < 1e-12


if __name__ == "__main__":
    for length in range(21):
        check_diagonal(length)
    for length in range(1, 7):
        check_parseval(length)
    print("Edge diagonal mass through l=20 and Fourier normalization through n=6.")
