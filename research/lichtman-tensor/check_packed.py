"""Verify the binary-field coefficient choice in Packed.md.

Bits encode polynomial coefficients from the constant term up.
Run python3 -B check_packed.py with assertions enabled.
"""
from functools import reduce
from itertools import combinations
from operator import xor

POLYNOMIAL = (1 << 31) + (1 << 3) + 1


def square(x):
    y = sum(((x >> i) & 1) << (2*i) for i in range(31))
    while y.bit_length() > 31:
        y ^= POLYNOMIAL << (y.bit_length()-32)
    return y


def orbit(x):
    out = []
    for _ in range(31):
        out.append(x)
        x = square(x)
    assert x == out[0]
    return out


def small_sums(x):
    values = orbit(x)
    assert len(set(values)) == 31
    assert reduce(xor, values) == 1
    out = {0, *values}
    out.update(a ^ b for a, b in combinations(values, 2))
    assert len(out) == 497
    return out


def verify(coefficients):
    # Degree 31 prime. The polynomial divides X^(2^31)-X and has no
    # linear factors, so all of its irreducible factors have degree 31.
    assert POLYNOMIAL & 1 and POLYNOMIAL.bit_count() % 2
    orbit(2)
    a, b, c = map(small_sums, coefficients)
    for i in a:
        for j in b:
            assert (i ^ j) not in c or (i == j == 0)
    print("Tested", len(a)*len(b), "pairs against", len(c), "sums")


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    verify((9, 11, 129))
