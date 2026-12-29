"""Finite certificates for Cubes.md, using integer and rational arithmetic."""

from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


def alphabet(r):
    """One singleton followed by r pairs. The first two permit height two."""
    a = [2] + [1, 2] * r
    heights = [1] + [2, 1] * 2 + [1, 1] * (r - 2)
    alphabet_out = set()
    modulus = 2 ** sum(a)
    for h in product(*(range(m + 1) for m in heights)):
        if any(h[i + 1] > h[i] + a[i] - 1 for i in range(len(h) - 1)):
            continue
        z, scale = 0, 1
        for b, level in zip(a, h):
            z = 3 * z + scale * (4 >> level)
            scale *= 2**b
        assert scale == modulus
        assert z % modulus not in alphabet_out
        alphabet_out.add(z % modulus)
    return tuple(sorted(alphabet_out)), modulus


@lru_cache(None)
def cubes(a, m, d):
    if d == 1:
        return len(a) ** 2
    subsets = defaultdict(list)
    for x in a:
        for y in a:
            subsets[(x - y) % m].append(x)
    return sum(cubes(tuple(b), m, d - 1) for b in subsets.values())


def log_upper(x):
    """Upper bound for log_2(x) on the mesh of step 1/10000."""
    return F((x**10000).bit_length(), 10000)


def main():
    lo, hi = F(158496, 100000), F(158497, 100000)
    assert 2**158496 < 3**100000 < 2**158497
    # u = 2-gamma, d = 2gamma-3, a = u - 2d
    assert 0 < 8 - 5 * hi < 8 - 5 * lo < 2 * lo - 3
    coeffs = [F(1)]
    for _ in range(5):
        first = coeffs[0]
        tau = first / 2 + sum(coeffs[1:])
        assert 0 < tau < 1
        coeffs = [(1 - tau) / 2, first / 4] + [x / 2 for x in coeffs[1:]]
    assert [x * 1024 for x in coeffs] == [341, 85, 42, 20, 8, 16]
    total = F(0)
    for r, freq in ((2, 7 * hi - 11), (3, 8 - 5 * lo)):
        a, m = alphabet(r)
        counts = [len(a)] + [cubes(a, m, d) for d in range(2, 7)]
        print(r, m, counts)
        total += freq * sum(w * log_upper(c) for w, c in zip(coeffs, counts))
    print("upper bound", total / lo)
    assert total / lo < F(4985, 10000)


if __name__ == "__main__":
    main()
