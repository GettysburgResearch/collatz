"""Finite checks for Spectral and Mutual. Python 3.9+, assertions enabled.

These do not test the limiting map theorem, Gaussian arguments, or
the Subspace Theorem. The first experiment checks just the product
projection and avoidance computation on finite data.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def projection_checks(m):
    """Independent maps of signs in reverse time, terminal bin tests."""
    tapes = list(product((-1, 1), repeat=m))

    def endpoint(tape):
        x = 2
        for j, z in enumerate(tape):
            # Nondecreasing maps with a plateau
            x = (x + j % 3) // 2 + z
        return x

    final = [endpoint(t) for t in tapes]
    bins = set(final)
    weight = {k: F(k * k + 1, 20) for k in bins}
    assert min(weight.values()) > 0
    projections = []
    for mask in range(2**m):
        coef = Counter()
        for word, f in zip(tapes, final):
            sign = 1
            for j in range(m):
                if (mask >> j) & 1:
                    sign *= word[j]
            coef[f] += sign
        projections.append({k: F(coef[k] ** 2, 4**m) for k in bins})
    for deleted in range(2**m):
        matched = Counter()
        for u, a in zip(tapes, final):
            for v, b in zip(tapes, final):
                if a == b and all(
                    ((deleted >> j) & 1) or u[j] == v[j] for j in range(m)
                ):
                    matched[a] += 1
        denom = 2 ** (m + bin(deleted).count("1"))
        for k in bins:
            mass = sum(
                vec[k] for mask, vec in enumerate(projections) if not mask & deleted
            )
            assert mass == F(matched[k], denom)
    for vec in projections:
        assert sum(weight[k] * vec[k] for k in bins) <= max(weight.values()) * sum(
            vec.values()
        )
    return 2**m * len(bins)


def history(x):
    path = {}
    t = q = 0
    while x not in path:
        assert t < 1024
        path[x] = (q, t)
        e = x % 2
        x = (3**e * x + e) // 2
        t += 1
        q += e
    return path


def aligned_checks():
    """Real affine partners and effective clocks, keeping exact integers."""
    m = 10
    floor = 2**m
    hits = positive = negative = 0
    paths = {x: history(x) for x in range(floor, 2 * floor)}
    for x, left in paths.items():
        real = F(7 * x + 1, 7)
        for n in range(-10, 11):
            target, h = real * F(3) ** n, 0
            while target >= 2 * floor:
                target /= 2
                h += 1
            while target < floor:
                target *= 2
                h -= 1
            y = int(target)
            right = paths[y]
            common = [
                t
                for u, (q, t) in left.items()
                if u in right and right[u] == (q - n, t - h)
            ]
            if not common:
                continue
            meeting = min(common)
            l = {b: qt for b, qt in left.items() if b % 6 in (1, 5) and qt[1] > meeting}
            r = {
                c: qt
                for c, qt in right.items()
                if c % 6 in (1, 5) and qt[1] + h > meeting
            }
            if not l or not r:
                continue
            # Choose the first available left and last right target.
            b, c = next(iter(l)), next(reversed(r))
            qb, tb = l[b]
            qc, tc = r[c]
            k, j = qb - qc, tb - tc
            d, a = n - k, j - h
            assert left[c] == (n + qc, h + tc)
            rho = F(2) ** a * F(3) ** d
            assert target == real * rho * F(3) ** k * F(2) ** (-j)
            assert rho == F(3) ** (left[c][0] - qb) * F(2) ** (tb - left[c][1])
            hits += 1
            positive += n > 0
            negative += n < 0
    assert min(hits, positive, negative) > 0
    return hits, positive, negative


if __name__ == "__main__":
    assert __debug__
    print("Avoidance identities", projection_checks(6))
    print("Aligned identities (all, n>0, n<0)", aligned_checks())
