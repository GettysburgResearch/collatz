"""Independent affine alphabet constructions and exact orbit traces (AFFINE.md)."""
from collections import Counter
from functools import cache
from itertools import combinations
from math import lcm
from typing import NamedTuple


def clean(d):
    return Counter({x: k for x, k in d.items() if k})


def addprod(d, f, i, g, t):
    for r, a in f.items():
        for s, b in g.items():
            d[r + (s << i)] += t*a*b


def construct(n, mode):
    # E, L are stored by degree, F_j = W F_{j-1} + E_j.
    F, L, A = [Counter({0: 1})], [Counter({0: 1})], [Counter()]
    P = {1}
    for j in range(1, n+1):
        f = Counter({1+2*x: t for x, t in F[j-1].items()})
        a = f.copy()
        for i in range(1, j):
            addprod(a, L[i], i, A[j-i], -1)
        e = Counter()
        if mode == "tree":
            prev, P = P, set()
            for x in prev:
                m = 2*x
                P.add(m)
                while m % 3 == 1:
                    m = (2*m+1)//3
                    P.add(m)
            e = Counter({m-1: 1 for m in P if m % 2})
        elif mode == "clear":
            # Eliminate whole layers of decreasing powers of 3.
            for r in sorted([w for w in a if w % 3 == 0], reverse=True):
                w = r
                while w % 3 == 0:
                    w = 2*w//3
                    e[w] += a[r]
        elif mode == "oddphase":
            if j % 4 in (0, 2):
                e[2*((1 << j)-1)//3] = 1
        elif mode == "signed":
            if j % 2 == 0:
                e[2] = -1
        else:
            assert mode == "plain"
        ell = Counter({3*w//2: t for w, t in e.items()})
        f.update(e)
        a.update(e)
        a.subtract(ell)
        if mode in ("tree", "clear"):
            assert all(w % 3 for w in clean(a))
        assert sum(a.values()) == 1
        F.append(clean(f))
        L.append(clean(ell))
        A.append(clean(a))
    return A


@cache
def comp(n, k):
    if k == 1:
        return [(n,)]
    return [(a, *b) for a in range(1, n-k+2) for b in comp(n-a, k-1)]


def test(p, q, alphabets):
    n = p+q
    D = abs(2**n - 3**p)
    cache_orbits = {}

    def key(x):
        x %= D
        if x not in cache_orbits:
            seen, todo = {x}, [x]
            while todo:
                r = todo.pop()
                for z in (2*r % D, 3*r % D):
                    if z not in seen:
                        seen.add(z)
                        todo.append(z)
            k = min(seen)
            cache_orbits.update(dict.fromkeys(seen, k))
        return cache_orbits[x]

    den = lcm(n, *range(1, min(p, q)+1))
    raw = Counter()
    for W in combinations(range(n), q):
        c = 0
        for i in range(n):
            c = c + (1 << i) if i in W else 3*c
        raw[key(c)] += den//n

    for A in alphabets:
        select = Counter()
        for k in range(1, min(p, q)+1):
            for odds in comp(p, k):
                for evens in comp(q, k):
                    s = Counter({0: den//k})
                    t = 0
                    for i, j in zip(odds, evens):
                        r = Counter()
                        addprod(r, {c*3**i: v for c, v in s.items()},
                                t+i, A[j], 1)
                        s, t = r, t+i+j
                    for x, v in s.items():
                        select[key(x)] += v
        assert dict(clean(select)) == dict(raw), (p, q)
    return raw[0] // den if p == q == 1 else None


if __name__ == "__main__":
    A = construct(23, "tree")
    assert A == construct(23, "clear")
    assert A[23][750901] == -2
    print("Two constructions agree through grade 23.")
    alph = [A, construct(12, "plain"), construct(12, "oddphase"),
            construct(12, "signed")]
    count = 0
    for n in range(2, 14):
        for p in range(1, n):
            v = test(p, n-p, alph)
            if n == 2:
                assert v == 1
            count += 1
    print("Verified every orbit in", count, "clock pairs for", len(alph), "choices.")
