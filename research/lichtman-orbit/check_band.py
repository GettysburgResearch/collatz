"""Exact finite controls for BAND.md, using only Python's standard library."""
from collections import Counter
from fractions import Fraction as R
from functools import lru_cache
from itertools import product
from math import comb


@lru_cache(None)
def words(n, k):
    counts = Counter()
    if 0 <= k <= n:
        m = 3**k
        u = pow(2, -1, m)
        for w in product(range(2), repeat=n):
            if sum(w) == k:
                y = 0
                for b in w:
                    y = ((3**b * y + b) * u) % m
                counts[y] += 1
    return counts


def N(n, k, y):
    return words(n, k)[y % 3**k] if 0 <= k <= n else 0


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def forward(n, x):
    q = 0
    for _ in range(n):
        q += x % 2
        x = T(x)
    return q, x


def D(x):
    return R(3 * int(x % 3 == 2) - 1, 2 * x)


@lru_cache(None)
def past(n, y):
    if not n:
        return ((0, y),)
    p = [(0, 2 * y)]
    if y % 3 == 2:
        p.append((1, (2 * y - 1) // 3))
    return tuple((a + b, x) for b, v in p for a, x in past(n - 1, v))


def pi(n, k):
    return R(comb(n, k), 2**n) if 0 <= k <= n else R(0)


def kernel(mask, s, t):
    return sum(c * pi(s + a, t + b) for a, b, c in mask)


def on_words(mask, n, k, y):
    return sum(c * R(3)**(k+b) * N(n+a, k+b, y) / (2**(n+a) * y)
               for a, b, c in mask)


def on_sources(mask, n, k, y):
    ans = kernel(mask, n, k) / y
    for j in range(n + max(a for a, b, c in mask)):
        for q, x in past(j, y):
            u = R(x * 3**q, y * 2**j)
            ans += D(x) * u * kernel(mask, n-1-j, k-1-q)
    return ans


def cells(n, X, B):
    for k in range(-1, n + 2):
        first = R(X) * R(3)**k / 2**n
        for y in range(1, int(B * first) + 1):
            if first <= y < B * first:
                yield k, y


def check():
    masks = (
        ((0, 0, 1),),
        ((0, 0, 1), (0, 1, -1)),
        ((0, 0, -4), (2, 1, 4)),
        ((0, 0, -1), (0, -1, -1), (1, 0, 2)),
    )
    assert [kernel(masks[2], 0, k) for k in (-1, 0, 1)] == [1, -2, 1]
    assert not any(kernel(masks[3], 0, k) for k in (-1, 0, 1, 2))
    nc = nw = 0
    for n in range(7):
        for y in range(1, 12):
            for k in range(-1, n + 2):
                for mask in masks:
                    assert on_words(mask, n, k, y) == on_sources(mask, n, k, y)
                    nc += 1
    for n in range(9):
        for X in (1, 3, 7, 20):
            for B in (R(3, 2), R(3)):
                F = Counter(forward(n, x) for x in range(1, int(B * X) + 1))
                G = Counter(forward(n+2, x) for x in range(1, int(B * X * 4 / 3) + 1))
                seen = set()
                for k, y in cells(n, X, B):
                    assert y not in seen
                    seen.add(y)
                    left = 3*N(n+2, k+1, y) - 4*N(n, k, y)
                    assert left == 3*G[k+1, y] - 4*F[k, y]
                    assert left == on_words(masks[2], n, k, y) * 2**n * y / R(3)**k
                    nw += 1
    print(f"Checked {nc} translated expansions and {nw} band cells.")


if __name__ == "__main__":
    check()
