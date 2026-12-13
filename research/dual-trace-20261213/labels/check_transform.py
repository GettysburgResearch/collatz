"""Rational certificate for WEIGHTS.md and separate bounded checks of TRANSFORM.md.

No asserts, randomness, external modules, or floating-point comparisons.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb


def require(ok, value):
    if not ok:
        raise ArithmeticError(value)


def advance(nodes):
    children = {2 * m: r for m, r in nodes.items()}
    stack = list(children)
    while stack:
        m = stack.pop()
        if m % 3 != 1:
            continue
        child = (2 * m + 1) // 3
        require(1 < child < m and child not in children, (child, m))
        children[child] = 1 + children[m]
        stack.append(child)
    return children


def mass_certificate():
    level = {1: 0}
    s = Q(0)
    for j in range(1, 31):
        level = advance(level)
        s += Q(sum(m % 2 for m in level), 2**j)
    counts = Counter(r for m, r in level.items() if m % 3)
    require(sum(counts.values()) == 64102, counts)
    mid = Q(0)
    for i in range(1, 201):
        j = 30 + i
        h, cutoff = (i - 1) // 2, 21 + i // 3
        small = sum(c * comb(h + cutoff - 1 - r, h + 1)
                    for r, c in counts.items() if r + 1 < cutoff)
        mid += Q(small + 1, 2**j) + Q(3, 4)**cutoff / 2
    z = Q(47, 50)
    require((Q(5, 8)**4 * 5 < z**4) and Q(3, 4) < z**4, z)
    tail = Q(9, 4) * z**231 / (1 - z)
    require(Q(462, 1000) < s < Q(463, 1000), s)
    require(mid < Q(24, 1000), mid)
    require(tail < Q(1, 1000), tail)
    total = s + mid + tail
    require(total < Q(488, 1000), total)
    print("prefix", s, "eligible", sum(counts.values()),
          "weighted bound below", Q(488, 1000))


def polynomial_checks():
    # G supported on exponents 1,...,9. H = G^2 + sigma G has no
    # terms beyond exponent 27. Compare the resulting two series
    # over their entire common range of odd-rule tests.
    top = 2**12
    powers = []
    level = {1: 0}
    for j in range(top.bit_length()):
        powers.append(tuple(level))
        level = advance(level)

    def transform(indices):
        result = set()
        for j, nodes in enumerate(powers):
            for m in nodes:
                for d in indices:
                    n = (d << j) - m
                    if n <= top:
                        result.symmetric_difference_update((n,))
        return result

    rows = 0
    for mask in range(1 << 9):
        g = {a for a in range(1, 10) if (mask >> (a - 1)) & 1}
        g2, g3 = {2*a for a in g}, {3*a for a in g}
        f = transform(g2)
        residual = transform(g2 ^ g3)
        for n in range(1, top // 2 + 1):
            require((n in f) == (2*n in f), (mask, n, "even"))
        for n in range((top - 2) // 3 + 1):
            require((3*n+2 in residual) ==
                    ((2*n+1 in f) != (3*n+2 in f)), (mask, n, "odd"))
            rows += 1
    print("finite transform checks:", 1 << 9, "inputs,", rows, "odd rows")


def resonance_checks():
    # Build the full triangular kernel on a prefix by independently
    # specifying coefficients away from multiples of three.
    top = 2**17
    transfers = [[] for _ in range(top+1)]
    level = {1: 0}
    for j in range(1, top.bit_length()):
        level = advance(level)
        for m in level:
            for d in range(2, (top + m - 1) // 2**j + 1):
                n = (d << j) - m + 1
                if n % 3 == 0:
                    require(2 <= d < n, (n, d))
                    transfers[n].append((j, m, d))
    total = 0
    for n in range(3, top+1, 3):
        terms = transfers[n]
        if not terms:
            continue
        require(len(terms) == len({j for j, _, _ in terms}), n)
        J = (n & -n).bit_length() - 1
        for j, m, d in terms:
            require(n > 3**J and j > J, (n, j, m))
            require((m-1) % 2**J == 0 and (m-1) % 2**(J+1) != 0, m)
            if d * 2**J <= 3**J:
                require(all(k <= j for k, _, _ in terms), (j, n))
            total += 1
    print("isolation checks:", total, "terms through", top)


if __name__ == "__main__":
    mass_certificate()
    polynomial_checks()
    resonance_checks()
