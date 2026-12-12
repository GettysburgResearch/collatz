"""Exact finite checks for LIFTS.md. Python 3.9+ with no dependencies."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from collections import Counter


def require(test, *info):
    if not test:
        raise ValueError(info)


def carry(w):
    z = 0
    for i, e in enumerate(w):
        z = z * 3**e + e * 2**i
    return z


C = [[] for _ in range(7)]
word = {}
for w in product(range(2), repeat=6):
    j = sum(w)
    z = carry(w)
    C[j].append(z)
    word[-z * pow(3**j, -1, 64) % 64] = (j, z)
require(len(word) == 64)
slopes = sorted({a-b for row in C for a in row for b in row if a > b})
single = {(a-b, a) for a in C[4] for b in C[4] if a > b}
require(len(slopes) == 94 and len(single) == 105)
for j, row in enumerate(C):
    require(Q(3)**min(1, 5-j) * max(row) <= 780)


@lru_cache(None)
def choices(t, R):
    # A branch is (child excess u, scaled first carry a).
    return [(u, 3**(R+u)*z)
            for u in range(t-2, min(1, t+4)+1) for z in C[4+t-u]]


def close_pairs(d, strong=True):
    """Construct a finite invariant under the four comparisons in §3."""
    L = 1 if d == 34 else 0
    R = L+2
    G = 3**R
    marks = {i: (3**(R+min(i, 0)) if strong else 1) for i in range(-R, 4)}
    types = range(-L, 4)
    P = {(0, 0, 0)}

    def ok(t, r, I):
        # The argument I is 64 times a scaled child difference.
        return (I % (64 * marks[min(t, r)]) == 0 and
                (min(t, r) < -L or (t, r, I//64) in P))

    while True:
        edges = {}
        for t in types:
            edges[t] = [(u, a, v, b)
                        for u, a in choices(t, R) for v, b in choices(t, R)
                        if ok(u, v, G*d-a+b)]
            require(t <= 1 or not edges[t], d, t)
        old = len(P)
        # Do not need to revisit edges until the next pass.
        for t in types:
            for r in types:
                M = marks[min(t, r)]
                for u, a, v, b in edges[t]:
                    for w, c, y, f in edges[r]:
                        # D = M*j. The first comparison requires
                        # 81*M*j == a-c (mod 64).
                        j = (a-c)*pow(81*M, -1, 64) % 64
                        limit = 118*G//M
                        lo = j-64*((limit+j)//64)
                        for k in range(lo, limit+1, 64):
                            D = k*M
                            if (ok(u, w, 81*D-a+c)
                                and ok(v, y, 81*D-b+f)
                                and ok(u, y, 81*D-a+f+d*G)
                                and ok(v, w, 81*D-b+c-d*G)):
                                P.add((t, r, D))
        if len(P) == old:
            return len(P)


def advance(d, t, r, e):
    x = (d*e-r)/(17*Q(3)**t)
    j, z = word[x.numerator * pow(x.denominator, -1, 64) % 64]
    u = t+4-j
    s = (81*r-17*(d*e+Q(3)**u*z))/64
    return u, s


def decide(d, c):
    start = frozenset([(0, Q(c))])
    S = start
    seen = set()
    while S not in seen:
        seen.add(S)
        S = frozenset(advance(d, t, r, e) for t, r in S for e in (0, 1))
        if any(t > 1 or r < d or r > 780 for t, r in S):
            return "out", len(seen)
        if S == start:
            return "return", len(seen)
    return "loop", len(seen)


def canonical(d, c):
    while d % 2 == 0:
        bit = c % 2
        d = 3**bit * d // 2
        c = (3**bit * c - 17*bit)//2
    return d, c


def main():
    counts = [close_pairs(d) for d in slopes]
    print("Pair invariants", len(counts), sum(counts), max(counts))
    # Also replay without the optional power-of-three divisibility
    # test for integral differences, as in Suffix.lean.
    sizes = [close_pairs(d, False) for d in slopes]
    print("Integral scaled differences", len(sizes), sum(sizes), max(sizes))
    results = Counter()
    yes = set()
    for d in slopes:
        for c in range(d, 781):
            stop, steps = decide(d, c)
            results[stop, steps] += 1
            if stop == "return":
                require(steps == 1)
                yes.add((d, c))
    require(yes == single)
    require({(d, c) for d, c in yes if d % 17 == 0 and c % 17} == {(187, 260)})
    print("Forward checks", sum(results.values()), sorted(results.items()))
    print("residue   positive lifts   different components")
    for r in range(17):
        valid = {(d, c) for d, c in yes if (d*r-c) % 17 == 0}
        groups = {canonical(d, c) for d, c in valid}
        print(f"{r:7d}   {len(valid):14d}   {len(groups):20d}")


if __name__ == "__main__":
    main()
