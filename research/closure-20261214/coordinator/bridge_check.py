"""Finite identities behind the two local-limit decompositions in BRIDGE.md."""
from collections import Counter
from fractions import Fraction
from itertools import accumulate


def paths(y, length, word=(), sites=None):
    if sites is None:
        sites = (y,)
    if not length:
        yield word, sites
        return
    yield from paths(2*y, length-1, word+(0,), sites+(2*y,))
    if y % 3 == 2:
        z = (2*y-1)//3
        yield from paths(z, length-1, word+(1,), sites+(z,))


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def scores(word):
    return list(accumulate((22-35*b for b in word), initial=0))


def last_min(seq):
    return len(seq)-1-seq[::-1].index(min(seq))


def check(path, points, a):
    D = scores(path)
    L = last_min(D)
    Q = list(accumulate(path, initial=0))
    A = [Fraction(3**k, 2**i) for i, k in enumerate(Q)]
    h = A.index(max(A))
    assert h <= L and D[h] == min(D[:h+1])
    r = A[h]/A[-1]
    assert 0 <= points[h]-points[-1]/r <= Fraction(len(path)-h, 2)
    b = max(a, L)
    j = b + last_min(D[b:])
    assert all(d > D[L] for d in D[L+1:j+1])
    assert D[j] == min(D[b:j+1]) and all(d > D[j] for d in D[j+1:])
    if j > b:
        assert path[j-1] == 1 and points[j-1] % 3
    assert [(u, v) for u in range(len(path)+1)
            if D[u] == min(D[:u+1]) and all(z > D[u] for z in D[u+1:])
            for v in range(max(u, a), len(path)+1)
            if D[v] == min(D[max(u, a):v+1])
            and all(z > D[v] for z in D[v+1:])] == [(L, j)]
    return L


def replay():
    total = 0
    nonunits = 0
    for n in range(2, 13, 2):
        q = n//2
        expected = Counter()
        direct = Counter()
        for y in range(1, 41):
            if y % 3 == 0:
                continue
            for w, p in paths(y, n):
                for a in {0, n//2, n}:
                    L = check(w, p, a)
                    total += 1
                    nonunits += int(p[-1] % 3 == 0)
                    if sum(w) == q:
                        expected[y, w[:a], L, p[-1] % 9] += 1
        for x in range(1, 40*2**n//3**q+1):
            z, bits = x, []
            for _ in range(n):
                bits.append(z % 2)
                z = step(z)
            if z > 40 or sum(bits) != q:
                continue
            parity = tuple(reversed(bits))
            first_peak = n-scores(bits).index(max(scores(bits)))
            for a in {0, n//2, n}:
                direct[z, parity[:a], first_peak, x % 9] += 1
        assert expected == direct
    assert nonunits
    print(total, "prefix and cut checks including", nonunits, "nonunit endpoints")


if __name__ == "__main__":
    replay()
