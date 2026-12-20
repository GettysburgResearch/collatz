"""Finite arithmetic checks for PATCHES and the dyadic cutting argument."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import prod


def states(x, n):
    row = [x]
    for _ in range(n):
        x = (3*x + 1)//2 if x % 2 else x//2
        row.append(x)
    return row


@lru_cache(None)
def affine(w):
    a, b, d = 1, 0, 1
    for bit in w:
        m = 1 + 2*bit
        a, b, d = m*a, m*b + bit*d, 2*d
    return a, b, d


def apply(w, x):
    a, b, d = affine(w)
    return (a*x + b) / F(d)


def period(w):
    return next(h for h in range(1, len(w)+1) if w[h:] == w[:-h])


@lru_cache(None)
def anchor(prefix, w):
    p = period(w)
    a, b, d = affine(w[:p])
    c = F(b, d-a)
    assert apply(w[:p], c) == c
    m, h, r = affine(prefix)
    entry = (r*c - h) / m
    exit_value = apply(w[:len(w) % p], c)
    assert apply(prefix + w, entry) == exit_value
    return entry, exit_value


def valuation(a, p):
    assert a
    k = 0
    while a % p == 0:
        a //= p
        k += 1
    return k


def remove(a, p):
    return abs(a) // p**valuation(a, p)


def check(row, cuts):
    n = len(row)-1
    bits = tuple(x & 1 for x in row[:-1])
    q = sum(bits)
    anchors = []
    for i, j in zip(cuts, cuts[1:]):
        # Put one letter of each longer block into the short prefix.
        h = i + int(j-i > 2)
        z = anchor(bits[i:h], bits[h:j])
        assert apply(bits[i:j], row[i]) == row[j]
        anchors.append(z)
    d = prod(r.denominator for pair in anchors for r in pair)
    lead = d*(row[0] - anchors[0][0])
    coeffs = [d*(u[1] - v[0]) for u, v in zip(anchors, anchors[1:])]
    terms = [lead * 3**q] + [
        c * 2**i * 3**sum(bits[i:]) for c, i in zip(coeffs, cuts[1:-1])]
    total = 2**n * d*(row[-1] - anchors[-1][1])
    assert sum(terms) == total
    assert all(t.denominator == 1 for t in terms + [total])
    if len(set(row)) == len(row):
        assert total != 0
    if not (total and lead):
        return 0
    ts = [int(t) for t in terms if t]
    # Product using the coordinate forms at infinity and 3, and the sum
    # in place of the initial coordinate at 2. Check (4) after clearing 2^n.
    num = prod(remove(t, 3) for t in ts)
    loss = valuation(int(total), 2) + sum(valuation(t, 2) for t in ts[1:])
    bound = abs(lead)*prod(abs(c) for c in coeffs if c)
    assert (num << n) <= bound * 2**loss
    return 1


def run():
    seen = set()
    checks = products = 0
    for x in range(1, 257):
        row = states(x, 8)
        seen.add(tuple(t % 2 for t in row[:-1]))
        for m in (0, 1, 2):
            for parts in combinations(range(1, 8), m):
                products += check(row, (0, *parts, 8))
                checks += 1
    assert len(seen) == 256
    print(checks, "affine identities;", products, "nonzero product bounds")
    for x in range(1, 301):
        bits = [v % 2 for v in states(x, 256)[:-1]]
        for p in range(1, 33):
            counted = 0
            for j in range(8):
                lo, hi = 2**j, 2**(j+1)
                cuts = [lo] + [i for i in range(lo+p, hi) if bits[i] != bits[i-p]] + [hi]
                counted += len(cuts) - 2
                assert all(period(bits[a:b]) <= p for a, b in zip(cuts, cuts[1:]))
            assert counted <= sum(a != b for a, b in zip(bits, bits[p:]))
    print("9600 comparisons of shifts and dyadic cuts passed")


if __name__ == "__main__":
    run()
