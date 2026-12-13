"""Finite identities in UPPER_TAIL. Run with python3 -B check_upper.py."""
from fractions import Fraction
from itertools import product
from math import comb


def forward(x, length):
    grade = 0
    high = True
    for i in range(1, length + 1):
        odd = x % 2
        grade += odd
        x = ((1 + 2 * odd) * x + odd) // 2
        high &= 20 * grade >= 11 * i
    return x, grade, high


def strict_prefixes(n):
    # Each word is affine, x -> (3**h*x+offset) / 2**m.
    yield 0, 0, 0
    for m in range(1, n + 1):
        for tape in product((0, 1), repeat=m):
            if any(11 * i <= 20 * sum(tape[-i:]) for i in range(1, m + 1)):
                continue
            offset = 0
            for i, odd in enumerate(tape):
                if odd:
                    offset = 3 * offset + 2**i
            yield m, sum(tape), offset


def verify(n):
    rows = list(strict_prefixes(n))
    # Exact fair decomposition from section 3.
    fair = 0
    for m, _, _ in rows:
        j = n - m
        fair += sum(forward(z, j)[2] for z in range(1, 2**j + 1))
    assert fair == 2**n

    # Check the displacement cutoff in (5) by generating inverse words.
    for d in range(1, n // 2 + 1):
        for exponent in (-d + 1, 0, d):
            X = Fraction(2**n, 3 ** (n // 2 - exponent))
            k = n // 2 + d
            found = set()
            for m, h, offset in rows:
                if h + n - m < k:
                    continue
                end = (X * 3**h + offset) / 2**m
                for z in range(1, int(end) + 1):
                    _, u, high = forward(z, n - m)
                    if not high or h + u < k:
                        continue
                    x, rem = divmod(2**m * z - offset, 3**h)
                    if rem or x <= 0:
                        continue
                    Y = X * 3**h / 2**m
                    assert Fraction(offset, 2**m) >= z - Y
                    assert 1 <= x <= X and x not in found
                    assert forward(x, m)[:2] == (z, h)
                    found.add(x)
            assert found == {
                x for x in range(1, int(X) + 1) if forward(x, n)[1] >= k
            }
            assert sum(
                forward(x, n)[1] >= k for x in range(1, 2**n + 1)
            ) == sum(comb(n, q) for q in range(k, n + 1))


if __name__ == "__main__":
    for length in range(2, 11, 2):
        verify(length)
    print("Upper-tail cut, displacement and fair normalization verified through n=10.")
