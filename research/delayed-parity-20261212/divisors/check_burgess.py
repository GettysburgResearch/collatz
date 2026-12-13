"""Exact checks of combinatorial steps in BURGESS.md."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod


def legendre(x, p):
    c = pow(x % p, (p - 1) // 2, p)
    return c if c <= 1 else -1


def incidence(q, lo, length, limit):
    assert 2 * length * limit < q
    a_values = [a for a in range(1, limit + 1) if gcd(a, q) == 1]
    counts = Counter(x * pow(a, -1, q) % q
                     for a in a_values for x in range(lo, lo + length))
    bound = sum(1 + Fraction(length * gcd(a, b), max(a, b))
                for a in a_values for b in a_values)
    assert sum(n * n for n in counts.values()) <= bound
    return sum(counts.values())


def complete():
    primes = (3, 5, 7)
    q = prod(primes)
    values = [prod(legendre(x, p) for p in primes) for x in range(q)]
    total = 0
    collisions = 0
    for shifts in product(range(1, 7), repeat=4):
        counts = Counter(shifts)
        single = next((b for b in counts if counts[b] == 1), None)
        if single is None:
            continue
        xsum = sum(prod(values[(x + b) % q] for b in shifts) for x in range(q))
        local = []
        for p in primes:
            punctures = {b % p for b in shifts}
            bound = len(punctures) - 1
            repeated = sum((single - b) % p == 0 for b in shifts) > 1
            local_sum = sum(prod(legendre(x + b, p) for b in shifts)
                            for x in range(p))
            if not repeated:
                assert local_sum ** 2 <= p * bound ** 2
            local.append(local_sum)
        factor = prod(gcd(q, abs(b - single)) for b in shifts if b != single)
        assert xsum == prod(local)
        assert xsum ** 2 <= q * 3 ** (2 * len(primes)) * factor
        total += 1
        collisions += (factor > 1)
    assert collisions > 0
    return total, collisions


def words(first, length):
    x = first
    row = [x]
    for _ in range(length):
        x = (3 * x + 1) // 2 if x % 2 else x // 2
        row.append(x)
    return row


def tree(first, k):
    row = words(first, k)
    root = (7, k)
    children = {1: (5, k - 1), -1: (11, 1)}
    leaves = 0
    failures = {()}
    for sign in (1, -1):
        failures.add((sign,))
        leaf = (root, children[sign])
        q = prod(p for p, _ in leaf)
        slopes = [2 ** (k - j) * 3 ** sum(y % 2 for y in row[:j]) for _, j in leaf]
        shift = next(t for t in range(q) if all((a * t - row[j]) % p == 0
                     for a, (p, j) in zip(slopes, leaf)))
        count = Counter()
        for z in range(q):
            actual_row = words(first + 2 ** k * z, k)
            labels = tuple(legendre(actual_row[j], p) for p, j in leaf)
            count[labels] += 1
            assert all(actual_row[j] == row[j] + a * z for a, (_, j) in zip(slopes, leaf))
            assert prod(labels) == prod(legendre(a * (z + shift), p)
                                         for a, (p, _) in zip(slopes, leaf))
        for second in (1, -1):
            assert count[sign, second] == prod((p - 1) // 2 for p, _ in leaf)
            leaves += 1
    assert len(failures) < leaves and leaves * Fraction(1, 4) == 1
    return leaves


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    pairs = sum(incidence(385, lo, 19, 10) for lo in range(-300, 301, 7))
    leaves = sum(tree(x, 5) for x in range(1, 33))
    print("Checked", pairs, "incidences, complete tuples and collisions", complete(),
          "and", leaves, "adaptive leaves")


if __name__ == "__main__":
    main()
