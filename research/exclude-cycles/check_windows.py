"""Finite checks for Windows.md. No assertion about any asymptotic bound."""

from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def rank(rows):
    pivots = {}
    for row in rows:
        row = list(map(F, row))
        for j in range(len(row)):
            entry = row[j]
            if not entry:
                continue
            if j not in pivots:
                pivots[j] = [x / entry for x in row]
                break
            row = [x - entry * y for x, y in zip(row, pivots[j])]
    return len(pivots)


def greedy(rows, order):
    basis = []
    for i in order:
        if rank(rows[j] for j in basis + [i]) > len(basis):
            basis.append(i)
    return basis


def greedy_check(rows, left, right):
    r = range(len(rows))
    lo = greedy(rows, sorted(r, key=lambda i: left[i]))
    hi = greedy(rows, sorted(r, key=lambda i: -right[i]))
    difference = sum(right[i] for i in hi) - sum(left[i] for i in lo)
    active_rank = sum(
        rank(rows[i] for i in r if left[i] <= s < right[i])
        for s in range(min(left), max(right))
    )
    assert difference >= active_rank


def p(t):
    return ((3**t).bit_length() - 1 if t >= 0
            else -(3**(-t)).bit_length())


def y(t, x):
    c = F(3)**t / F(2)**p(t)
    assert 1 <= c < 2
    return int((c * x) // 1)


def offset(a, b, x):
    return (1 << (p(b) - p(a))) * y(b, x) - 3**(b-a) * y(a, x)


def cut_check(a, b, c, x):
    lhs = offset(a, c, x)
    rhs = 3**(c-b) * offset(a, b, x) + (1 << (p(b) - p(a))) * offset(b, c, x)
    assert lhs == rhs
    assert abs(lhs) <= 3 * 3**(c-a)
    m = 1 << (p(c) - p(a))
    n = 3**(c-a)
    assert -lhs * pow(n, -1, m) % m == y(a, x) % m
    assert lhs * pow(m, -1, n) % n == y(c, x) % n


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    rng = Random(29)
    count = 0
    choices = tuple((a, b) for a in range(3) for b in range(a, 4))
    for rows in combinations(list(product(range(2), repeat=2)), 3):
        for intervals in product(choices, repeat=3):
            left, right = zip(*intervals)
            greedy_check(rows, left, right)
            count += 1
    for _ in range(300):
        r, d = rng.randrange(1, 10), rng.randrange(1, 6)
        rows = [[rng.randrange(-2, 3) for _ in range(d)] for _ in range(r)]
        left = [rng.randrange(-12, 12) for _ in range(r)]
        right = [u + rng.randrange(12) for u in left]
        greedy_check(rows, left, right)
        count += 1
    cuts = 0
    for a, b, c in product(range(-5, 6), repeat=3):
        if a <= b <= c:
            for x in [-10**100, -47, -1, 0, 15, 2**100 + 1]:
                cut_check(a, b, c, x)
                cuts += 1
    print(f"{count} greedy rank and {cuts} signed cut checks passed")


if __name__ == "__main__":
    main()
