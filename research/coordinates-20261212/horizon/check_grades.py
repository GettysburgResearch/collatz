"""Finite exact checks for GRADES.md, OVERSHOOT.md and TWO_LISTS.md.

All loops here are finite. They do not establish limiting estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product


def step(x: int) -> int:
    return x // 2 if not x % 2 else (3 * x + 1) // 2


def first_hit(x: int, targets: set[int], n: int):
    j = 0
    for r in range(n + 1):
        if x in targets:
            return x, r, j
        j += x % 2
        x = step(x)
    return None


def check_rows(targets: set[int], n: int) -> int:
    weights = defaultdict(Fraction)
    discrepancy = defaultdict(Fraction)
    boundary = defaultdict(Fraction)
    for x in range(1, max(targets) * 2**n + 1):
        label = first_hit(x, targets, n)
        if label is None:
            continue
        y, r, j = label
        h = Fraction(2**r * y, 3**j)
        assert h >= x
        weights[label] += 1 / h
        discrepancy[label] += (3 * (x % 3 == 2) - 1) / h
    for x in targets:
        boundary[x, 0, 0] += Fraction(1, x)
        moved = first_hit(step(x), targets, n - 1)
        if moved is not None:
            y, r, j = moved
            boundary[y, r + 1, j + x % 2] -= Fraction(3**(j + x % 2), 2**(r + 1) * y)
    checked = 0
    for y, r in product(targets, range(n + 1)):
        for j in range(r + 1):
            rhs = boundary[y, r, j] + (weights[y, r - 1, j] + weights[y, r - 1, j - 1]
                                        + discrepancy[y, r - 1, j - 1]) / 2
            assert weights[y, r, j] == rhs
            checked += 1
    return checked


def word_num(bits: tuple[int, ...]) -> int:
    """Direct single-letter affine updates with no trit truncation."""
    numerator, den = 0, 1
    for e in reversed(bits):
        numerator = e * den + 3**e * numerator
        den *= 2
    return numerator


def check_counts(n: int, max_y: int) -> int:
    counts = Counter()
    for bits in product((0, 1), repeat=n):
        d = sum(bits)
        counts[d, word_num(bits) * pow(2, -n, 3**d) % 3**d] += 1
    checks = 0
    for y in range(1, max_y + 1):
        tree = {y: 0}
        for _ in range(n):
            new = {}
            for z, j in tree.items():
                for x in {2 * z, (2 * z - 1) // 3}:
                    if step(x) == z:
                        assert x > 0 and x not in new
                        new[x] = j + x % 2
            tree = new
        visits = Counter(tree.values())
        for d in range(n + 1):
            assert visits[d] == counts[d, y % 3**d]
            checks += 1
    return checks


def half_clock(bits: tuple[int, ...]) -> tuple[int, int]:
    return sum(bits), sum(bits[:2])


def split_convolution(n: int) -> int:
    """At every clock, compare directly enumerated words and a product of two lists."""
    m = n // 2
    lists = defaultdict(list)
    for half in product((0, 1), repeat=m):
        lists[half_clock(half)].append(word_num(half))
    for entries in lists.values():
        assert len(set(d % 2**m for d in entries)) == len(entries)
    counts = defaultdict(Counter)
    for bits in product((0, 1), repeat=n):
        key = half_clock(bits[:m]), half_clock(bits[m:])
        counts[key][word_num(bits)] += 1
    for (first, second), values in counts.items():
        assembled = Counter(a * 2**m + b * 3**first[0] for a in lists[first] for b in lists[second])
        assert values == assembled
    return len(counts)


def over_lifts(clocks: tuple[int, ...], k: int) -> int:
    """Pairs as blocks. Test primitive lifts starting at every nonzero remaining phase."""
    depth = sum(clocks) + k
    modulus = 3**depth
    initial_step = 3**sum(clocks)
    states = Counter({u * initial_step: 1 for u in range(3**k) if u % 3})
    for r in reversed(clocks):
        Q = 3**r
        new = Counter()
        for x, multiplicity in states.items():
            assert 4 * x % Q == 0
            for a in range(Q):
                y = ((4 * x + a * modulus) // Q) % modulus
                assert pow(4, -1, modulus) * Q * y % modulus == x
                new[y] += multiplicity
        states = new
    assert len(states) == 2 * modulus // 3
    assert all(u % 3 and count == 1 for u, count in states.items())
    return len(states)


if __name__ == "__main__":
    print("first-hit source labels", check_rows({1, 7, 8, 13, 17}, 12))
    print("exact arrival counts", sum(check_counts(n, 80) for n in range(13)))
    print("two-list clocks", sum(split_convolution(n) for n in (6, 8, 10, 12, 14)))
    print("extra-trit lifts", sum(over_lifts(t, k) for t in product(range(3), repeat=3)
                                    for k in range(1, 4)))
