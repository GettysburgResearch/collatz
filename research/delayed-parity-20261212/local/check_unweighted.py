"""Finite controls of the phase matching and circle rearrangement with exact arithmetic."""

from fractions import Fraction
from itertools import combinations


def check(condition):
    if not condition:
        raise AssertionError("phase control failed")


def reduced(z):
    # 3 ** (log_3(z) - ceil(log_3(z))), including the upper edge.
    while z > 1:
        z /= 3
    while 3 * z <= 1:
        z *= 3
    return z


def phases():
    checks = 0
    edges = 0
    for x in range(1, 80):
        states = [x]
        products = [Fraction(1)]
        for _ in range(14):
            y = states[-1]
            odd = y % 2
            states.append((3 ** odd * y + odd) // 2)
            products.append(products[-1] * Fraction(3 * y, 3 * y + odd))
        for j, y in enumerate(states[:12]):
            height = y * products[j] / products[-1]
            for shift in (Fraction(0), Fraction(1, 2)):
                v = products[-1] * (1 - shift / x)
                bound = 2 ** (14 - j) * (x - shift)
                for scale in (Fraction(137), bound, bound + Fraction(1, 97)):
                    left = reduced(bound / scale)
                    right = reduced((1 << 14) * height * v / scale)
                    check(left == right)
                    checks += 1
                    if left == 1:
                        edges += 1
    return checks, edges


def exchanges():
    # Increasing discrete weights with consecutive differences at least one.
    # Moving r of the selected sites from the cheapest k loses at least r^2.
    checks = 0
    for size in range(5, 15):
        k = (63 * size + 99) // 100
        weights = [i * i + 3 for i in range(size)]
        lowest = sum(weights[:k])
        for sites in combinations(range(size), k):
            excess = []
            for t in range(size):
                indices = [(i + t) % size for i in sites]
                r = sum(i >= k for i in indices)
                loss = sum(weights[i] for i in indices) - lowest
                check(loss >= r * r)
                excess.append(loss)
            for d in range(1, size):
                separation = min(d, size - d, size - k)
                check(2 * (excess[0] + excess[d]) >= separation ** 2)
                checks += 1
    return checks


def constants():
    check(3 ** 6309 < 2 ** 10000)
    check(10000 ** 10000 < 2 ** 9500 * 6309 ** 6309 * 3691 ** 3691)
    for y in range(100, 200):
        if y % 3:
            hits = [e for e in range(1, 7) if (1 << e) * y % 9 == 4]
            check(len(hits) == 1)
            e = hits[0]
            z = ((1 << e) * y - 1) // 3
            check(z % 2 == 1 and z % 3 == 1)
            check(Fraction(3 * z, 3 * z + 1) == 1 - Fraction(1, (1 << e) * y))


if __name__ == "__main__":
    constants()
    count, edge_count = phases()
    check(edge_count > 0)
    print("Matched phases", count)
    print("Exact upper edges", edge_count)
    print("Rearrangement comparisons", exchanges())
