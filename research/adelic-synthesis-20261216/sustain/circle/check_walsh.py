"""Finite checks for WALSH.md. No assumptions about unknown integer cycles."""
from fractions import Fraction
from itertools import combinations, product
from math import prod


def sign(index, vertex):
    return (-1) ** ((index & vertex).bit_count())


def walsh(values, index):
    return Fraction(sum(sign(index, s) * values[s] for s in range(8)), 8)


def order2(n):
    assert n
    return (n & -n).bit_length() - 1


def valuation(q):
    return order2(q.numerator) - order2(q.denominator)


def inverse_weight(word):
    return [Fraction(1, 3 ** sum((1 - e * sign(j, s)) // 2 for j, e in word))
            for s in range(8)]


def character_rules():
    # The zero of a complementary Walsh coefficient at both boundaries of a run.
    z = [2 * s + 1 for s in range(8)]
    for j in range(1, 7):
        for positive, negative in product(range(6), repeat=2):
            m = [Fraction(3 ** (positive if sign(j, s) > 0 else negative), 32)
                 for s in range(8)]
            a, b = walsh(m, 0), walsh(m, j)
            assert a > 0 and (b == 0) == (positive == negative)
            mz = [v * f for v, f in zip(z, m)]
            for k in range(8):
                assert walsh(mz, k) == a * walsh(z, k) + b * walsh(z, k ^ j)
    # First nonzero terms in the binary expansion for adjacent complements.
    for i in range(1, 7):
        for e, f in product((-1, 1), repeat=2):
            direct = [(i, e), (7 ^ i, f)]
            assert valuation(walsh(inverse_weight(direct), 7)) == 0
            for j in set(range(1, 7)) - {i, 7 ^ i}:
                for positive, negative in product(range(6), repeat=2):
                    middle = [(j, 1)] * positive + [(j, -1)] * negative
                    word = direct[:1] + middle + direct[1:]
                    assert walsh(inverse_weight(word[:-1]), 7) == 0
                    c = walsh(inverse_weight(word), 7)
                    assert valuation(c) == (len(middle) % 2)
                    if len(middle) % 2:
                        for k in range(7):
                            later = walsh(inverse_weight(word + [(k, -1)]), 7)
                            assert (later.numerator % 2 != 0) == (k == j)
    bases = []
    for triple in combinations(range(1, 7), 3):
        if triple[0] ^ triple[1] ^ triple[2] == 7:
            bases.append(triple)
            assert len({tuple(sign(i, s) for i in triple) for s in range(8)}) == 8
    assert bases == [(1, 2, 4), (1, 3, 5), (2, 3, 6), (4, 5, 6)]


def turn_checks():
    # Arbitrary exact turn data in (6) with odd C difference at the output.
    for length in range(1, 16):
        for r0, r1 in combinations(range(length + 1), 2):
            h = order2(3 ** (r1 - r0) - 1)
            for shift in range(4):
                del_a = [2 ** (length + shift) * 3 ** (r1 - r)
                         for r in (r0, r1)]
                del_c = [3 ** r * 7 for r in (r0, r1)]
                assert order2(del_a[0] - del_a[1]) == length + shift + h
                assert order2(del_c[0] - del_c[1]) == h


def rational_schedule(sizes, star):
    p, q, r = sizes
    blocks = prod(sizes)
    table = []
    for k in range(blocks):
        a, b, c = (int(k % m == 0) for m in sizes)
        if star:
            b ^= a
            c ^= a
        table.extend([a, 1 - a, b, 1 - b, c, 1 - c, 1, 1])
    total = len(table)
    intercept = 0
    for j, u in enumerate(table):
        intercept = 3 ** u * intercept + u * 2 ** j
    initial = Fraction(intercept, 2 ** total - 3 ** sum(table))
    x = [initial]
    for u in table:
        assert x[-1].denominator % 2 == 1
        assert x[-1].numerator % 2 == u
        x.append((3 ** u * x[-1] + u) / 2)
    assert x.pop() == initial
    assert len(set(x)) == total and min(x) > 1
    assert all(v.denominator > 1 for v in x)
    assert sum(table) % blocks == 0
    # All generator differences vanish, at all times, including between pairs.
    for t in range(total):
        assert sum((-1) ** sum(u) * x[(t + sum(total // m * i
                    for m, i in zip(sizes, u))) % total]
                   for u in product(range(2), repeat=3)) == 0
    # Equation (9) at every start of a full run.
    for t in (0, 2, 4):
        def state(a, b, c):
            return x[(t + total // p * a + total // q * b + total // r * c) % total]
        for a, b, c in product(range(p), range(q), range(r)):
            sig = (-1) ** a if star else 1
            assert state(a, b, c) == state(a, 0, 0) + sig * (
                state(0, b, 0) + state(0, 0, c) - 2 * state(0, 0, 0))


if __name__ == "__main__":
    character_rules()
    turn_checks()
    rational_schedule((3, 5, 7), False)
    rational_schedule((2, 3, 5), True)
    print("Walsh transitions, turn valuations, and two rational schedules passed")
