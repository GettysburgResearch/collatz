"""Exact finite second-moment check of WIRES (6)-(7), standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod

bits = (0, 1)
quad = list(product(bits, repeat=4))
points = list(product(bits, repeat=3))


def empirical(k, shared):
    # Each vector is the signed histogram of k iid draws on two points.
    # Coordinates of an outer square are ordered B, E, B, E.
    hist = Counter()
    for outcomes in product(product(bits, (-1, 1)), repeat=k):
        val = [0, 0]
        for x, sign in outcomes:
            val[x] += sign
        hist[tuple(val)] += 1
    result = Counter()
    for a, m in hist.items():
        for b, n in ([(a, 1)] if shared else hist.items()):
            for u in quad:
                result[u] += m*n*prod(row[i] for row, i in zip((a, b, a, b), u))
    scale = k**2 * 4**(k if shared else 2*k)
    return {u: F(result[u], scale) for u in quad}


def partitions(shared):
    yield (0, 1, 0, 1)
    if shared:
        yield (0, 0, 1, 1)
        yield (0, 1, 1, 0)


def paired(k, shared):
    ans = Counter()
    for labels in partitions(shared):
        for values in product(bits, repeat=2):
            ans[tuple(values[i] for i in labels)] += F(k-shared, 4*k)
    if shared:
        for v in bits:
            ans[(v,)*4] += F(1, 2*k)
    return ans


def z_hist(k):
    ans = Counter()
    for z in product(bits, repeat=k):
        for p in product(z, repeat=2):
            ans[p] += F(1, 2**k*k*k)
    for i, j in product(bits, repeat=2):
        assert ans[i, j] == F(k-1, 4*k) + (i == j)*F(1, 2*k)
    return ans


def contraction(xpat, ypat, B, E):
    # Trace z and any coordinate with within-copy pairing.
    pats = [xpat, ypat, (0, 0, 1, 1)]
    traced = [i for i, p in enumerate(pats) if p == (0, 0, 1, 1)]
    c = Counter()
    for u, v in product(points, repeat=2):
        if all(u[i] == v[i] for i in traced):
            c[tuple((u[i], v[i]) for i in range(3) if i not in traced)] += (
                F(B[u]*E[v], 2**len(traced)))
    ans = sum(t*c[tuple(pair[::-1] if pat == (0, 1, 1, 0) else pair
                        for pair, pat in zip(key, (p for i, p in enumerate(pats)
                                                   if i not in traced)))]
              for key, t in list(c.items()))
    return ans / 4**(3-len(traced))


def directly(xpat, ypat, B, E):
    ans = 0
    for x, y, z in product(product(bits, repeat=2), repeat=3):
        ans += prod(arr[x[xpat[t]], y[ypat[t]], z[t//2]]
                    for t, arr in enumerate((B, E, B, E)))
    return F(ans, 64)


def main():
    for k in range(1, 6):
        z_hist(k)
        for shared in (False, True):
            moment = empirical(k, shared)
            prediction = paired(k, shared)
            assert all(moment[u] == prediction[u] for u in quad)
    count = 0
    for j in range(6):
        B = {u: ((i+3*j)**3 % 11)-5 for i, u in enumerate(points)}
        E = {u: ((i+j+1)**2 % 7)-2 for i, u in enumerate(points)}
        for same_x, same_y in product(bits, repeat=2):
            for px, py in product(partitions(same_x), partitions(same_y)):
                assert directly(px, py, B, E) == contraction(px, py, B, E)
                count += 1
    print("K=1..5 exact slot weights, paired contractions:", count)


if __name__ == "__main__":
    main()
