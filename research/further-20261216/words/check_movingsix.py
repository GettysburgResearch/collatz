"""Exact verification of the three combinations in MOVINGSIX.md."""
from itertools import combinations_with_replacement

intervals = (
    (63, 90, (17, 2, 2, 5, 3, 14, 2, 5, 18, 25, 35, 37, 0)),
    (90, 93, (0, 9, 9, 18, 9, 45, 9, 15, 61, 82, 120, 131, 60)),
    (93, 94, (0, 32, 32, 64, 32, 126, 32, 46, 180, 228, 343, 368, 170)),
)
indices = range(6)
zero = (0,) * 6


def forms(d, e, low, high):
    m = [x - y for x, y in zip(d, e)]
    yield 100 * e[5] - 40 * (d[5] - d[4])
    for i, j in ((1, 4), (2, 4), (3, 4), (3, 5), (4, 5)):
        yield 100 * (max(0, d[i] + d[j] - 1) - e[i] - e[j])
    support = int(d[0] > 0 or sum(d[1:5]) != d[5])
    yield 100 * (m[0] + m[1] - support)
    yield 63 * d[0] - high * m[0]
    for i in range(1, 6):
        yield low * e[i] + (100 - high) * m[i - 1] - 37 * (d[i] - d[i - 1])


def evaluate(d, e, low, high, weights):
    values = tuple(forms(d, e, low, high))
    if len(values) != len(weights) or min(weights) < 0:
        raise ValueError("Invalid coefficient list")
    return sum(a * b for a, b in zip(values, weights))


def check():
    start = 63
    for low, high, weights in intervals:
        if low != start or high <= low:
            raise ValueError("Missing interval")
        start = high
        for i in indices:
            e = tuple(int(i == j) for j in indices)
            if evaluate(zero, e, low, high, weights) < 0:
                raise ValueError(("e", i, low))
        for n in (2, 3):
            for labels in combinations_with_replacement(indices, n):
                d = tuple(labels.count(j) for j in indices)
                if evaluate(d, zero, low, high, weights) < d[5]:
                    raise ValueError(("orders", labels, low))
    if start != 94:
        raise ValueError("Missing final endpoint")
    print("Verified 3 intervals, 18 degree columns, and 231 order columns.")


if __name__ == "__main__":
    check()
