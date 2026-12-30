"""Finite arithmetic checks for Conductors and Crossover. No asymptotic tests."""

from fractions import Fraction as F
from functools import lru_cache
from itertools import product


@lru_cache(None)
def kernel(modulus):
    """One inverse gap from y mod 3M to source mod M, with exact K weights."""
    order = 1
    while pow(2, order, 3 * modulus) != 1:
        order += 1
    rows = []
    for y in range(3 * modulus):
        row = {}
        for gap in range(1, order + 1):
            v = pow(2, gap, 3 * modulus) * y - 1
            if v % 3 == 0:
                x = v // 3 % modulus
                a = F(3 << (order - gap), (1 << order) - 1)
                row[x] = row.get(x, F()) + a
        rows.append(row)
    return rows


def push(mass):
    """Transport the finer target measure to a coarser source measure."""
    n = len(mass) // 3
    out = [F()] * n
    for a, row in zip(mass, kernel(n), strict=True):
        for x, w in row.items():
            out[x] += a * w
    return out


@lru_cache(None)
def trit_density(j):
    if not j:
        return [F(1)]
    w = trit_density(j - 1)
    return [sum((a * w[x] for x, a in row.items()), F()) for row in kernel(len(w))]


def integral(mass, j):
    w = trit_density(j)
    assert len(mass) % len(w) == 0
    return sum(a * w[i % len(w)] for i, a in enumerate(mass))


def check_transport():
    checked = 0
    for divisor, k_max in [(1, 5), (5, 3), (7, 3)]:
        for depth in range(1, k_max + 1):
            n = divisor * 3**depth
            haar = [F(1, n)] * n
            weight = [(j * j + 3 * j + 1) % 23 for j in range(n)]
            mass = [F(a, sum(weight)) for a in weight]
            for c in [F(0), F(1, 3), F(1)]:
                missing = [max(F(), c / n - a) for a in mass]
                for j in range(depth):
                    assert integral(missing, j + 1) == integral(push(missing), j)
                    assert integral(haar, j + 1) == 1
                    checked += 1
            assert push(haar) == [F(3, n)] * (n // 3)
    return checked


def check_clipping():
    checked = 0
    for r in range(1, 7):
        n = 3**r
        mass = [F(2 * i + 1, n * n) for i in range(n)]
        for j in range(r + 1):
            projected = [sum(mass[i::3**j]) for i in range(3**j)]
            assert integral(projected, j) == integral(mass, j)
            for c in [F(1, 9), F(2, 3), F(1)]:
                common = [min(F(1, n), c * a) for a in mass]
                excess = [max(F(), c * a - F(1, n)) for a in mass]
                left = integral(common, r)
                rhs = c * integral(projected, j) - integral(excess, j)
                err = sum(abs(y - trit_density(j)[i % (3**j)])
                          for i, y in enumerate(trit_density(r))) / n
                assert abs(left - rhs) <= err
                checked += 1
    return checked


def check_intercepts():
    checked = 0
    for r in range(1, 6):
        for word in product(range(1, 5), repeat=r):
            slopes = [F(1)]
            b = F()
            for g in word:
                slopes.append(3 * slopes[-1] / (1 << g))
                b = (3 * b + 1) / (1 << g)
            a = slopes[-1]
            assert b == sum(a / (3 * t) for t in slopes[:-1])
            assert sum(t <= 2 * a for t in slopes[:-1]) <= 6 * b
            t = F(17)
            source_defect = t
            for g in reversed(word):
                source_defect = ((1 << g) * source_defect + 1) / 3
            assert source_defect == (t + b) / a
            checked += 1
    return checked


if __name__ == "__main__":
    print("weighted transports", check_transport())
    print("clipping identities", check_clipping())
    print("intercept and defect identities", check_intercepts())
