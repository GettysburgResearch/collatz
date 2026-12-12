"""Independent exact arithmetic checks for Fourfold.md. Uses Python 3.10+."""

from collections import Counter
from itertools import product
from math import comb


def verify_scalar():
    # Difference of degree-130 forms at (u,1), then substitute u = 1+t.
    a = [0] * 131
    for i in range(14):
        a[i * 10] += comb(13, i)
    for i in range(6):
        for j in range(6 - i):
            a[26 * i + 13 * j] -= comb(5, i) * comb(5 - i, j) * 4**j
    coefficients = [
        sum(comb(k, j) * z for k, z in enumerate(a)) for j in range(131)
    ]
    assert min(coefficients) >= 0
    print("degree 130, nonnegative coefficients =", len(coefficients))


def sizes(word):
    a, b = 1, 1
    x, y, z = 1, 4, 1
    for bit in word:
        if bit == 1:
            a, b = a, a + b
            x, y, z = x, 4 * x + y, x + y + z
        else:
            assert bit == 2
            a, b = a + b, b
            x, y, z = x + y + z, y + 4 * z, z
    return a + b, x + y + z


def verify_recursion():
    for word in product((1, 2), repeat=6):
        points = [
            v
            for v in product((0, 1), repeat=7)
            if all(
                x <= y if b == 1 else x >= y
                for x, y, b in zip(v, v[1:], word)
            )
        ]
        differences = Counter(
            tuple(x - y for x, y in zip(v, w)) for v in points for w in points
        )
        assert sizes(word) == (len(points), sum(f * f for f in differences.values()))
    print("recursion checked by signed differences on all 64 six-edge calendars")


def verify_long(n=1024):
    # A rational slope inducing exactly the same cuts through date n-1.
    a, b = 15849625, 10**7
    for j in range(1, n):
        q, r = divmod(j * a, b)
        assert r and 2**q < 3**j < 2 ** (q + 1)
    cuts = {(-i * a) % b for i in range(n)}
    assert len(cuts) == n
    worst = 0
    for u in cuts:
        word = [((i + 1) * a + u) // b - (i * a + u) // b for i in range(n - 1)]
        count, energy = sizes(word)
        worst = max(worst, count**7 * energy**5)
    assert worst**50 < 3 ** (399 * n)
    print(f"all {n} calendars satisfy (size^7 energy^5)^50 < 3^(399 n)")


if __name__ == "__main__":
    verify_scalar()
    verify_recursion()
    verify_long()
