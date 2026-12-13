"""Finite identities for the balanced conditional lists in TWO_LISTS and FRACTIONAL."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb, prod


def need(value):
    if not value:
        raise ArithmeticError("balanced clock mismatch")


def certificate():
    """Square the bound in (6) on [1/20,19/100] using convexity."""
    m, k = 512, 150
    upper = F(19, 100)
    def f(p):
        return (1 - p)**2 + 9 * p**2

    worst = max(f(F(1, 20)), f(upper))
    need((1 << m) * (1 + 2 * upper)**4 * ((m + 1) * worst**m)**k < 1)
    return m, k


def allocation(word, coin, m, j):
    n = len(word)
    h = sum(word[:2])
    grades = [sum(word[i:i + m]) for i in range(2, n, m)]
    sizes = [1] * j
    owners = [coin] * 2
    for u in grades:
        side = sizes.index(min(sizes))
        owners.extend([side] * m)
        sizes[side] *= comb(m, u)
    need(max(sizes) <= (1 << m) * min(sizes))
    digits = [0] * j
    total = 0
    grade = 0
    for i, bit in enumerate(word):
        if bit:
            digits[owners[i]] += (1 << (n - i - 1)) * 3**grade
            grade += 1
    for i, bit in enumerate(reversed(word)):
        total = 3**bit * total + (bit << i)
    need(sum(digits) == total)
    if h == 1 and word[0]:
        digits[coin] -= 1 << (n - 2)
    return (h, *grades, coin), tuple(sizes), tuple(digits)


def clock_check(m, k, j=2, r=1):
    n = 2 + m * k
    counts = defaultdict(Counter)
    expected = {}
    for word in product((0, 1), repeat=n):
        for coin in range(j):
            clock, sizes, digits = allocation(word, coin, m, j)
            expected[clock] = sizes
            counts[clock][digits] += 1
    for clock, entries in counts.items():
        digits = expected[clock]
        need(len(entries) == prod(digits))
        need(set(entries.values()) == {1 + (clock[0] == 1)})
        groups = [tuple((l + i) % j for i in range(r)) for l in range(j)]
        need(Counter(i for group in groups for i in group) == Counter({i: r for i in range(j)}))
        for group in groups:
            residues = {sum(x[i] for i in group) % (1 << n) for x in entries}
            size = prod(digits[i] for i in group)
            need(len(residues) == size)
            need((size << (r * m))**j >= prod(digits)**r)
    return len(counts)


def lifts(length, ranks):
    """Check the reverse clock path bijection, without floating point."""
    M = 1 << length
    terms = sum(ranks)
    ring = 3**terms
    seen = set()
    for freq in range(ring):
        if freq % 3**ranks[-1] == 0:
            continue
        old = 0
        vector = []
        for index in reversed(range(len(ranks))):
            x = freq * 3**sum(ranks[:index]) * pow(M, -index - 1, ring) % ring
            need((3**ranks[index] * x - M * old) % ring == 0)
            old = x
            vector.append(x)
        need(vector[0] != 0)
        seen.add(tuple(vector))
    need(len(seen) == ring - ring // 3**ranks[-1])
    return len(seen)


if __name__ == "__main__":
    print("Clock sizes in squared rational bound", certificate())
    print("Exact conditional products", clock_check(3, 3))
    print("Cyclic groups", clock_check(2, 5, 4, 3))
    print("Reverse lifts", sum(lifts(4, r) for r in product(range(3), repeat=4)))
