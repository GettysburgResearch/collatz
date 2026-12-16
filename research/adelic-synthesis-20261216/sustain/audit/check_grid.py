"""Exact finite controls for GRID §§2–4. No trajectory or all-scale claim."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random


def require(condition, label):
    if not condition:
        raise AssertionError(label)


def box(lo, hi):
    return product(range(lo, hi + 1), repeat=3)


def dot(q, v):
    return q[0] * v[0] + q[1] * v[1] + q[2] * v[2]


def assignment_checks():
    tested = 0
    for side in range(2, 14):
        indices = set(box(0, side - 1))
        left, right = Counter(), Counter()
        for v in box(0, 2 * side - 2):
            a = tuple(x // 2 for x in v)
            b = tuple(x - y for x, y in zip(v, a))
            require(a in indices and b in indices, "out-of-range half")
            left[a] += 1
            right[b] += 1
            tested += 1
        require(max(left.values()) == max(right.values()) == 8, "half-sum load")
    return tested


def rank2(vectors):
    basis = {}
    for value in vectors:
        while value:
            pivot = value.bit_length() - 1
            if pivot not in basis:
                basis[pivot] = value
                break
            value ^= basis[pivot]
    return len(basis)


def poly_product(p, q):
    out = 0
    while q:
        if q & 1:
            out ^= p
        p <<= 1
        q >>= 1
    return out


def product_checks():
    # Random echelon bases over F_2, including entries below every pivot.
    rng = Random(20261216)
    tested = 0
    for side in range(2, 6):
        base = 2 * side - 1
        q = (1, base, base**2)
        lag = sorted(dot(q, a) for a in box(0, side - 1))
        sums = {u + v for u in lag for v in lag}
        require(len(sums) == base**3, "injective sum classes")

        def basis(lost):
            drop = set(rng.sample(lag, lost))
            out = []
            for i, value in enumerate(lag):
                if value not in drop:
                    lower = sum(1 << v for v in lag[:i] if rng.getrandbits(1))
                    out.append((1 << value) | lower)
            return out

        for loss_a, loss_b in [(0, 0), (1, 0), (0, 2), (2, 3), (4, 1)]:
            u, v = basis(loss_a), basis(loss_b)
            dimension = rank2(poly_product(a, b) for a in u for b in v)
            require(0 <= len(sums) - dimension <= 8 * (loss_a + loss_b),
                    "product codimension")
            tested += 1
    return tested


def direction_checks():
    tested = 0
    for side, width in [(2, 10), (3, 11), (4, 13)]:
        steps = tuple(box(1, width))
        total = Fraction()
        for d in box(-2 * side, 2 * side):
            norm = max(map(abs, d))
            if not norm:
                continue
            m = norm // gcd(*d)
            histogram = Counter(dot(q, d) for q in steps)
            require(max(histogram.values()) * m <= 4 * width**2,
                    "a fixed date has too many preimages")
            total += Fraction(4, width * m)
            tested += 1
        # There are at most 24m^2 + 2 lattice directions of norm m.
        require(total * width <= 416 * side**2, "summed incidence bound")
    return tested


def visit_checks():
    # Count every hit, including colliding grids, before any conditioning.
    # For a fixed initial date t the only extra factor in a cell probability
    # is the reciprocal of the number of eligible triples of that date.
    side, width = 2, 11
    indices, steps = tuple(box(0, side - 1)), tuple(box(1, width))
    n = len(indices)
    displacements = Counter(
        tuple(a[j] + b[j] - 2 * e[j] for j in range(3))
        for a, b, e in product(indices, repeat=3)
    )
    require(sum(displacements.values()) == n**3, "all list positions")
    require(max(displacements.values()) <= n**2, "displacement multiplicity")
    zero = (0, 0, 0)
    dates = [(31, 1), (37, 1), (55, -1), (68, -1), (77, -1)]
    noncentral, central = Counter(), Counter()
    injective = 0
    for q in steps:
        offsets = {dot(q, v) for v in box(0, 2 * side - 2)}
        injective += len(offsets) == (2 * side - 1)**3
        for d, count in displacements.items():
            change = dot(q, d)
            hits = central if d == zero else noncentral
            for t, sign in dates:
                hits[t + sign * change] += count
    require(0 < injective < len(steps), "keep both collision cases")
    require(max(central.values()) <= n**2 * len(steps), "central part")
    pointwise = sum(Fraction(4 * gcd(*d), width * max(map(abs, d)))
                    for d in displacements if d != zero)
    require(max(noncentral.values()) <= n**2 * len(steps) * len(dates) * pointwise,
            "noncentral part")
    require(sum(central.values()) + sum(noncentral.values())
            == n**3 * len(steps) * len(dates), "all visits")
    return injective, len(steps), n**3 * len(steps) * len(dates)


if __name__ == "__main__":
    print("half-sums", assignment_checks())
    print("binary product spaces", product_checks())
    print("direction histograms", direction_checks())
    print("injective grids, grids, signed visits", visit_checks())
