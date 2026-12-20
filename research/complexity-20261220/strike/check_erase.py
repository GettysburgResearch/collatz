"""Exact finite algebra for BANDS, ERASE, ISOLATION and STOP, Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import log, log2


def shortcut(x):
    return (x if x % 2 == 0 else 3*x + 1) // 2


def coefficient(w):
    q = d = 0
    for i, b in enumerate(w):
        if b:
            q += 1
            d = 3*d + (1 << i)
    return q, d


def grouped_images(l, a):
    # Compare (6) calculated from all words with direct forward iteration.
    # For fixed q the empirical law on the low q trits is independent of b.
    M, A = 2**l, 3**a
    actual = [Counter() for _ in range(A)]
    byword = defaultdict(set)
    for x in range(M*A):
        y, q = x, 0
        for _ in range(l):
            q += y % 2
            y = shortcut(y)
        actual[x % A][q, y % (A * 3**q)] += 1
    predicted = [Counter() for _ in range(A)]
    for w in product((0, 1), repeat=l):
        q, d = coefficient(w)
        assert d % M not in byword[q]
        byword[q].add(d % M)
        Q = A * 3**q
        for b in range(A):
            y = (d + b*3**q)*pow(M, -1, Q) % Q
            predicted[b][q, y] += 1
        p = l//2
        q0, d0 = coefficient(w[:p])
        q1, d1 = coefficient(w[p:])
        assert q0 + q1 == q and d == 3**q1 * d0 + 2**p * d1
    assert predicted == actual
    projected = []
    for row in actual:
        small = Counter()
        for (q,y), f in row.items():
            small[q,y % 3**q] += f
        projected.append(small)
    assert all(h == projected[0] for h in projected)
    return M*A


def phases(h):
    tested = 0
    for m, j in ((1, 0), (-23, 2), (502, 3), (1, 6), (3**12+1, 0)):
        alpha = F(m, 3**j)
        for sums in product((0, 1, 2), repeat=h):
            q = prev = 0
            for i, b in enumerate(sums):
                z = alpha * (4**i) / 3**(q+1)
                k = round(z)
                if abs(z-k) * 100 <= 1:
                    u = F(3**(1+q)*k, 4**i)
                    if prev:
                        assert prev[0] == u and 3**prev[2]*k == 4*prev[1]
                        tested += 1
                    prev = u,k,b
                else:
                    prev = None
                q += b
    assert tested > 0
    return tested


def score(z, depth):
    # H_0=1, H_{d+1}=3/4 + weighted one-bit pullback of H_d.
    if not depth:
        return F(1)
    h = F(3,4) + score(2*z, depth-1)/4
    if z % 3 == 2:
        h += 9*score((2*z-1)//3, depth-1)/4
    return h


def transport():
    for y in range(1, 130):
        for j in range(1, 7):
            z, q = y, 0
            for _ in range(j):
                q += z % 2
                z = shortcut(z)
            total = F(0)
            seen = 0
            for length in range(j+1):
                for w in product((0, 1), repeat=length):
                    r, d = coefficient(w)
                    v, rem = divmod((z << length) - d, 3**r)
                    if rem:
                        continue
                    assert v > 0
                    if length == j and v == y:
                        assert r == q
                        seen += 1
                    total += F(9**r,4**length) * (score(v, 2) if length == j else F(3,4))
            assert seen == 1 and total == score(z, j+2)
            assert total >= F(9**q,4**j) * score(y, 2)
    return 129*6


def stopping():
    # Group iid gap words at first crossing. Cemetery event is retained.
    for barrier in (F(3,2), F(2), F(8), F(16)):
        law = Counter()
        for w in product((1, 2, 3), repeat=8):
            value = F(1)
            prefix = ()
            for i,g in enumerate(w):
                value *= F(9, 4**g)
                if value >= barrier:
                    assert value < barrier * F(9,4)
                    prefix = w[:i+1]
                    break
            law[prefix] += F(4**(24-sum(w)),21**8)
        assert sum(law.values()) == 1
        for w,p in law.items():
            if w:
                assert p == F(4**(3*len(w)-sum(w)),21**len(w))
                assert all(w[:i] not in law for i in range(1,len(w)))
    return 4*3**8


if __name__ == "__main__":
    print("Grouped images", sum(grouped_images(l, a) for l in range(1, 11) for a in range(1, 4)))
    print("Equal dyadic approximants", phases(7))
    print("Inverse transports", transport())
    print("Stopped words (truncated alphabet)", stopping())
    gamma = log2(3)
    theta = 1/gamma - .5
    eta = gamma*theta**2/(1+gamma*theta)
    assert .033/gamma/.95 < .022 < eta
    assert .01*log(2)/(log(9)-4*log(4)/3) < .0200
    assert .0203/(.95-.0003) < .022
    print("eta, theta", eta, theta)
