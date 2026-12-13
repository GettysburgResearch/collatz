"""Finite checks for ALL_SEEDS, including the prefix grid and suffix fusion."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb, exp, log


def tilted_constants():
    left, right = 0.5, log(2) / log(3)
    for _ in range(50):
        p = (left + right) / 2
        entropy = -p * log(p) - (1 - p) * log(1 - p)
        if entropy > p * log(3):
            left = p
        else:
            right = p
    theta = log(p / (1 - p)) / log(3)
    c = log(2) - p * log(3)
    assert 0.609089 < p < 0.609090
    for length in range(1, 10):
        for grade in range(length + 1):
            weight = p**grade * (1 - p)**(length - grade)
            shift = (grade - p * length) * log(3)
            assert abs(weight * exp(-c * length - theta * shift)
                       - 2**(-length)) < 1e-12


def words(n):
    pairs = [(0, 0)]
    for k in range(n):
        pairs = [(q + bit, 3**bit * c + bit * 2**k)
                 for q, c in pairs for bit in range(2)]
    return pairs


def grid(n, a):
    return {x for q, c in words(n) for v in range(a + 1)
            if (x := 3**q * v + c) % 2}


def shortcut(x, n):
    grade, intercept = 0, 0
    for k in range(n):
        bit = x % 2
        x = (3**bit * x + bit) // 2
        grade += bit
        intercept = 3**bit * intercept + bit * 2**k
    return x, grade, intercept


def control(t, length, a):
    prefix = grid(t, a)
    outputs = grid(t + length, a)
    pairs = words(t)
    covered = 0
    for m in range(1, 2**t, 2):
        x = Fraction(m, 2**t)
        unit = False
        for j in (1, 2):
            z = x + j
            y = m + j * 2**t
            unit |= y % 3 != 0
            # The exact inverse criterion also handles grade zero.
            good = any((y - c) % 3**q == 0 and 0 <= y - c <= 3**q * a
                       for q, c in pairs)
            assert good == (y in prefix)
            if not good:
                continue
            for u in range(2**length):
                v, p, d = shortcut(u, length)
                w, q, c = shortcut(u + j, length)
                if v == w and p == q:
                    left = 3**p * x + d
                    right = 3**q * z + c
                    assert left == right
                    assert left * 2**t in outputs
                    covered += 1
        assert unit
    return covered


def subset_counts(n, a, size):
    """Check the exact covering and collision formulas by enumerating subsets."""
    pairs = words(n)
    trits = Counter((q, c % 3**q) for q, c in pairs)
    support = defaultdict(set)
    retained = [[] for _ in range(a + 1)]
    all_outputs = [[] for _ in range(a + 1)]
    for seed in range(a + 1):
        for q, c in pairs:
            y = 3**q * seed + c
            if y % 2 == 0:
                continue
            all_outputs[seed].append(y)
            if 3**q * seed <= n * 2**n or c > n * 2**n:
                continue
            if trits[q, y % 3**q] * 3**q > n * comb(n, q):
                continue
            assert seed not in support[y]
            support[y].add(seed)
            retained[seed].append(y)
        assert len(all_outputs[seed]) == 2**(n - 1)

    covered = collisions = 0
    for chosen in combinations(range(a + 1), size):
        histogram = Counter(y for seed in chosen for y in retained[seed])
        covered += len(histogram)
        collisions += sum(v * (v - 1) for v in histogram.values())
    assert covered == sum(comb(a + 1, size) - comb(a + 1 - len(v), size)
                          for v in support.values())
    assert collisions == comb(a - 1, size - 2) * sum(
        len(v) * (len(v) - 1) for v in support.values())
    return collisions


if __name__ == "__main__":
    tilted_constants()
    total = sum(control(t, length, 19)
                for t in range(1, 7) for length in range(1, 8 - t))
    assert total > 0
    print(f"ALL_SEEDS threshold identities and {total} fused pairs passed")
    collisions = sum(subset_counts(n, 15, 3) for n in range(2, 9))
    assert collisions > 0
    print(f"SPARSE_SEEDS and SEED_WINDOW subset identities with {collisions} collisions passed")
