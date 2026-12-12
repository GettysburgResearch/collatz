"""Exact direct checks of CLOCK_ATOM (1), (4), (5) and their odd multiples.

The test seed has finite support, with each successive pair of positive
integers carrying equal half-binomial weights. Linear interpolation again
gives periodization one on the unit lattice and one half on the odd lattice.
"""

from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb

M = 6
H = 2 * M + 3


def value(x):
    """Integer seed value with common denominator 2**(M+1)."""
    return comb(M, (x - 1) // 2) if 0 < x < H else 0


def seed_num(m, q):
    """Interpolated value at m/q with denominator q * 2**(M+1)."""
    a, b = divmod(m, q)
    return (q - b) * value(a) + b * value(a + 1)


@lru_cache(None)
def residues(d, length):
    """Invert each affine numerator once, including terminal odd parity."""
    modulus = 1 << (length + 1)
    a = pow(3**d, -1, modulus)
    result = []
    for cuts in combinations(range(1, length), d - 1):
        i = sum(3 ** (d - 1 - j) * (1 << r) for j, r in enumerate((0,) + cuts))
        result.append((((1 << length) - i) * a) % modulus)
    assert len(set(result)) == comb(length - 1, d - 1)
    assert all(m % 2 == 1 for m in result)
    return result


def direct(d, q, k):
    """Sum over words using all images of the n-grid in the seed interval."""
    n = q * 2 ** (k + 1)
    top = max(0, k) + (q * H * (3 + q) ** d).bit_length()
    # A nonzero term has positive seed numerator m < qH after stripping
    # the dyadic grid factor. Its first length-k parities use at most d
    # ones, so 2**(length-k) <= m (3+q)**d, or the whole length for k=-1.
    table = [0] + [seed_num(m, n) for m in range(1, n * H)]
    total = 0
    for length in range(d, top + 1):
        weights = defaultdict(int)
        modulus = 1 << (length + 1)
        for m, w in enumerate(table):
            weights[m % modulus] += w
        layer = sum(weights[(n * r) % modulus] for r in residues(d, length))
        assert length < top or layer == 0
        total += layer
    return Fraction(2 * total, n * n * 2 ** (M + 1))


def gaps(m, q, count):
    for _ in range(count):
        v = 3 * m + q
        g = (v & -v).bit_length() - 1
        assert g >= 1
        m = v >> g
        yield g


def sample(d, q, k):
    if k == -1:
        return Fraction(1)
    correction = 0
    for m in range(1, H * q, 2):
        for i, g in enumerate(gaps(m, q, d), 1):
            correction += seed_num(m, q) * comb(k, d - i) * (g - 2)
    return 1 + Fraction(correction, q * q * 2 ** (M + k + 1))


def main():
    count = 0
    for d in range(1, 5):
        for q in (1, 3, 5, 9):
            for k in range(-1, 2 * d + 2):
                a, b = direct(d, q, k), sample(d, q, k)
                assert a == b, (d, q, k, a, b)
                count += 1
    distinct = sum(
        len(residues(d, length))
        for d in range(1, 5)
        for length in range(d, 2 * d + 2 + (9 * H * 12**d).bit_length())
    )
    print(f"{count} exact comparisons, {distinct} distinct words")


if __name__ == "__main__":
    main()
