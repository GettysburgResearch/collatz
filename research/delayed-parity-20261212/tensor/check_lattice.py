"""Exact finite controls for LATTICE and PLACEMENT, Python 3.11+.

Enumerate a skew lattice, compare full-rank cell labels and group differences,
and check signed intercept transitions on a small parity example. No estimate
on the numerical constants of the asymptotic arguments is intended.
"""

from collections import Counter
from itertools import product


def require(condition):
    if not condition:
        raise ValueError("lattice control failed")


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def congruence_box(xb, yb, modulus):
    return [(x, y) for x in range(-xb, xb + 1) for y in range(-yb, yb + 1)
            if (x + 2 * y) % modulus == 0]


def cells(xb, yb, modulus, p):
    # Full rank case of (6) with a genuine nontrivial quotient.
    small = congruence_box(xb // p, yb // p, modulus)
    area, a, b = max((det(a, b), a, b) for a, b in product(small, repeat=2))
    require(area > modulus and area % modulus == 0)

    def key(z):
        return det(a, z) % area, det(z, b) % area

    def in_domain(z):
        return abs(z[0]) * p <= 2 * xb and abs(z[1]) * p <= 2 * yb

    # The least center corresponds to the lexicographically largest remainder.
    wide = congruence_box(2 * xb, 2 * yb, modulus)
    centers = [v for v in wide if key(v) == (0, 0)]
    domain = {key(v): v for v in wide if in_domain(v)}
    require(len(domain) * modulus == area)
    all_points = set(congruence_box(xb, yb, modulus))
    labels = {}
    for z in all_points:
        c = min(v for v in centers if in_domain(sub(z, v)))
        require(sub(z, c) == domain[key(z)])
        labels[z] = c
    full = {c for c in labels.values()
            if all(add(c, d) in all_points for d in domain.values())}
    require(sum(v in full for v in labels.values()) == len(full) * len(domain))

    # (8) uses a bijection from chains to the first word and freely varying
    # differences. Each coordinate pair enters the group through its key.
    words = list(domain.values())
    diff = {}
    for u, v in product(words, repeat=2):
        d = sub(v, u)
        c = min(k for k in centers if in_domain(sub(d, k)))
        require(sub(d, c) == domain[key(d)])
        diff[u, v] = sub(d, c)
    chains = set()
    for u, v, w in product(words, repeat=3):
        left, right = diff[u, v], diff[v, w]
        require(domain[key(add(u, add(left, right)))] == w)
        chains.add((u, left, right))
    require(len(chains) == len(words)**3)

    # The exact mean of the translations in PLACEMENT (4).
    wide_set = set(wide)
    require(all(sub(z, u) in wide_set for z, u in product(all_points, repeat=2)))
    return len(all_points), area // modulus, len(full), len(chains)


def parity(widths, grades):
    n, k = sum(widths), sum(grades)
    coeffs = [(1 << sum(widths[:j])) * 3**sum(grades[j + 1:])
              for j in range(len(widths))]
    bounds = [1 << h for h in widths]
    lattice = []
    frequencies = Counter()
    for u in product(*(range(-b, b + 1) for b in bounds)):
        z = 0
        for label, width, grade in zip(reversed(u), reversed(widths),
                                       reversed(grades)):
            z, rem = divmod((z << width) - label, 3**grade)
            if rem:
                break
        total = sum(b * v for b, v in zip(coeffs, u))
        require((rem == 0) == (total % 3**k == 0))
        if not rem:
            require(z * 3**k == -total)
            lattice.append(u)
        if min(u) >= 0:
            frequencies[total % 3**k] += 1
    require(len(lattice) >= max(frequencies.values()))
    require(len(lattice) * 3**k >= 1 << n)
    return len(lattice), max(frequencies.values())


if __name__ == "__main__":
    print("Points, quotient size, full cells, chains", cells(41, 35, 7, 4))
    print("Signed lattice and largest positive fibre", parity((2, 4, 2), (1, 2, 1)))
