"""Finite support balancing and arbitrary-phase lift identities."""
from fractions import Fraction
from itertools import product
from math import prod


def allocate(sizes, a, b):
    bins = [1]*b
    supports = [[] for j in bins]
    for pos, d in enumerate(sizes):
        for j in sorted(range(b), key=lambda k: bins[k])[:a]:
            supports[j].append(pos)
            bins[j] *= d
        assert max(bins) <= max(sizes)*min(bins)
    for k in range(len(sizes)):
        assert sum(k in support for support in supports) == a
    assert all((x*max(sizes))**b >= prod(sizes)**a for x in bins)


def check_lifts(grades, s):
    M, n = 4, len(grades)
    Q = [3**g for g in grades]
    P = prod(Q)
    final = set()
    for v in range(P):
        theta = s/M**n + Fraction(pow(M**n, -1, P)*v, P)
        x = P*s/M**(n+1)
        for i in range(n):
            y = M**i * prod(Q[i+1:]) * theta
            assert (Q[i]*y - M*x) % 1 == 0
            x = y
        final.add(x % 1)
    assert len(final) == P


if __name__ == "__main__":
    for sizes in product((1, 2, 3, 6), repeat=5):
        for a, b in [(1, 2), (2, 3), (3, 4), (3, 5)]:
            allocate(sizes, a, b)
    for grades in product(range(3), repeat=3):
        for s in (Fraction(0), Fraction(22, 7), Fraction(-39, 13)):
            check_lifts(grades, s)
    print("Balanced supports and shifted lift enumeration passed.")

