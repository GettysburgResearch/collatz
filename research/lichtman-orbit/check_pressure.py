"""Finite identities in PRESSURE and FILTERS. No asymptotic claims."""
from fractions import Fraction as R
from functools import lru_cache
from math import comb, isqrt


def pre(y):
    yield 0, 2 * y
    if y % 3 == 2:
        yield 1, (2 * y - 1) // 3


def source(x):
    return R(3 * int(x % 3 == 2), 2 * x - 1) - R(1, 2 * x)


def choose(n, k):
    return R(comb(n, k), 2**n) if 0 <= k <= n else R(0)


def kernel(s, k):
    return choose(s + 2, k + 1) - choose(s, k)


@lru_cache(None)
def past(n, y):
    if n == 0:
        return ((0, y),)
    return tuple((a + i, z) for a, x in pre(y)
                 for i, z in past(n - 1, x))


def H(n, k, y):
    return sum((R(1, x) for i, x in past(n, y) if i == k), R(0))


def G(n, k, y):
    return H(n + 2, k + 1, y) - H(n, k, y)


def expansion(n, k, y):
    return kernel(n, k) / y + sum(
        source(x) * kernel(n - 1 - j, k - 1 - i)
        for j in range(n + 2) for i, x in past(j, y)
    )


def U(n, k, y, h):
    return H(n + 2 * h, k + h, y) - H(n, k, y)


def V(n, k, y, h):
    m = isqrt(h)
    return sum(U(n + 2 * j, k + j + m, y, h)
               - U(n + 2 * j, k + j, y, h)
               for j in range(h)) / h


def composed(n, k, y, h):
    m = isqrt(h)
    return sum(G(n + 2 * j, k + j + m, y)
               - G(n + 2 * j, k + j, y)
               for a in range(h) for j in range(a, a + h)) / h


def check():
    count = filters = 0
    for n in range(8):
        for y in range(1, 25):
            for k in range(-2, n + 3):
                assert G(n, k, y) == expansion(n, k, y)
                count += 1
    for n in range(3):
        for y in (1, 4, 5, 17):
            for h in (1, 2, 4):
                for k in range(-h - isqrt(h), n + 2 * h + 1):
                    assert V(n, k, y, h) == composed(n, k, y, h)
                    filters += 1
    print(f"Checked {count} untruncated cells and {filters} filter cells.")


if __name__ == "__main__":
    check()
