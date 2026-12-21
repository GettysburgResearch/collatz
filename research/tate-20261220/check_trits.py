"""Exact replay for TRITS and small, literal checks of INTERSECTION."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb

from check_rank import miss


def masks(n):
    # Orthogonal exact-support energies by subset inversion from projection norms.
    U = list(product((1, 2), *([range(3)]*(n-1))))
    F = {x: miss(sum(d*3**i for i, d in enumerate(x)), n) for x in U}
    p = Fraction(sum(F.values()), len(U))
    V = p*(1-p)
    mass = {}
    projections = {}
    for s in range(n+1):
        for c in combinations(range(n), s):
            counts = Counter(tuple(x[j] for j in c) for x in U if F[x])
            copies = len(U)//(3**(len(c)-(0 in c))*(1+(0 in c)))
            val = Fraction(sum(v*v for v in counts.values()), copies*len(U))-p*p
            C = frozenset(c)
            projections[C] = val
            mass[C] = val - sum(v for B, v in mass.items() if B < C)
            assert mass[C] >= 0
    assert sum(mass.values()) == V
    for w in range(n):
        left = sum(projections[frozenset(set(range(n))-set(C))]
                   for C in combinations(range(1, n), w))/comb(n-1, w)
        right = sum(v*comb(n-1-len(B-{0}), w)
                    for B, v in mass.items())/comb(n-1, w)
        assert left == right
        if n <= 5:
            errors = total = 0
            for C in combinations(range(1, n), w):
                for x in U:
                    for z in product(range(3), repeat=w):
                        y = list(x)
                        for i, a in zip(C, z):
                            y[i] = a
                        errors += F[x] != F[tuple(y)]
                        total += 1
            assert Fraction(errors, total) == 2*(V-left)
    print("depth", n, "variance", V, "masks", len(mass), "OK")


def intersections():
    # All lines in F_3^3, and their pairwise sums give planes.
    zero = (0,)*3
    V = frozenset(product(range(3), repeat=3))
    lines = {frozenset((zero, v, tuple(-x % 3 for x in v))) for v in V-{zero}}
    add = lambda a, b: frozenset(tuple((x+y) % 3 for x, y in zip(u, v))
                                  for u, v in product(a, b))
    planes = {add(a, b) for a, b in combinations(lines, 2)}
    assert len(lines) == len(planes) == 13
    line = min(lines, key=sorted)
    for law in [list(lines), list(lines)+[line]*4, list(planes),
                [p for p in planes if line <= p]+[line]*3]:
        b = Fraction(sum({3: 1, 9: 2}[len(x)] for x in law), len(law))
        H = frozenset((zero,))
        while True:
            def violates(W):
                dim = lambda S: {1: 0, 3: 1, 9: 2, 27: 3}[len(S)]
                inc = sum(dim(S & W) - dim(S & H) for S in law)
                return inc > b/2*(dim(W)-dim(H))*len(law)
            nxt = next((W for W in lines|planes|{V} if H < W and violates(W)), None)
            if nxt is None:
                break
            H = nxt
        assert H < V
        for d in (2, 3, 4):
            count = sum(not frozenset.intersection(*xs) <= H
                        for xs in product(law, repeat=d))
            assert Fraction(count, len(law)**d) <= b**d / 2**(d-1)
    print("four laws on ternary subspaces, lengths 2 through 4 OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for n in range(2, 9):
        masks(n)
    intersections()
