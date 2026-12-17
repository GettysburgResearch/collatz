#!/usr/bin/env python3
"""Exact finite audits for RESIDENCE.md. Uses rational phase comparisons."""

from fractions import Fraction as Q
from math import gcd


def odd_step(x):
    y = 3 * x + 1
    a = (y & -y).bit_length() - 1
    return y >> a, a


def chart(x0, limit=90):
    # Use sigma = 2/5. The chart only needs max w / min w < 2^(7/5).
    xs, w, A = [x0], [Q(x0)], [0]
    for _ in range(limit):
        y, a = odd_step(xs[-1])
        v = w[-1] * 3 / 2**a
        if y in xs or max(max(w), v)**5 >= 128 * min(min(w), v)**5:
            break
        xs.append(y)
        w.append(v)
        A.append(A[-1] + a)
    n = len(xs)
    base = min(w)
    r = [2 if v < 2 * base else 1 for v in w]
    z = [a * b for a, b in zip(r, xs)]
    # ph = 2^theta. The threshold for 2^s = 4 is 4/3.
    ph = [v * a / (2 * base) for v, a in zip(w, r)]
    assert all(1 <= t < 2 for t in ph)
    rad = [4 if 3 * t >= 4 else 2 for t in ph]
    for i in range(n - 1):
        assert rad[i] * z[i + 1] == 3 * z[i] + r[i]

    checked = 0
    for h in range(1, n):
        k = (3**h).bit_length() - 1
        b = Q(3**h, 2**k)
        if 4 < b**5 < 8:  # 2/5 < fractional part < 3/5
            assert all(A[i + h] - A[i] in (k, k + 1) for i in range(n - h))
        q = k + 1
        eta = Q(2**q, 3**h)  # 2^eta
        if eta**5 >= 8:
            continue
        K, M = [], []
        for i in range(n - h):
            divisor = 2 if ph[i] < eta else 1
            assert r[i + h] % divisor == 0
            K.append(z[i + h] // divisor)
            M.append(r[i + h] // divisor)
            y = M[-1]
            assert y in (1, 2)
            assert y * 2**(q + A[i]) == r[i] * 2 ** A[i + h]
            assert K[-1] == y * xs[i + h]
            if eta**10 < 2 and ph[i]**2 >= 2:
                assert y == 2
            if eta**2 > 2 and ph[i]**2 < 2:
                assert y == 1
            if i:
                assert rad[i - 1] * K[i] == 3 * K[i - 1] + M[i - 1]
            checked += 1
    return n, checked


def trim(p):
    while p and p[-1] == 0:
        p.pop()
    return p


def divpoly(p, q):
    p = list(map(Q, p))
    q = list(map(Q, q))
    out = [Q(0)] * max(0, len(p) + 1 - len(q))
    while len(p) >= len(q):
        j = len(p) - len(q)
        out[j] = p[-1] / q[-1]
        for i, c in enumerate(q):
            p[i + j] -= out[j] * c
        trim(p)
    return trim(out), p


def gcdpoly(p, q):
    while q:
        p, q = q, divpoly(p, q)[1]
    return [Q(v) / p[-1] for v in p]


def periodic(gaps):
    P, A = len(gaps), sum(gaps)
    g = gcd(P, A)
    a, b = A // g, P // g
    U = [1]
    for c in gaps * 3:
        U.append(U[-1] << c)
    V = [Q(sum(U[i + j] * 3**(P - 1 - j) for j in range(P)), 2**A - 3**P)
         for i in range(2 * P)]
    for i in range(P):
        assert V[i + P] == V[i] * 2**A
        assert V[i + 1] == 3 * V[i] + U[i]
    # Frequency R*zeta occurs iff sum_i U_i * (R*zeta)^(-i) is nonzero.
    poly = [-2**A] + [0] * (P - 1) + [1]
    support, rem = divpoly(poly, gcdpoly(poly, U[:P][::-1]))
    assert not rem
    d = len(support) - 1
    assert b <= d
    for i in range(P):
        assert not sum(c * U[i + j] for j, c in enumerate(support))
        assert not sum(c * V[i + j] for j, c in enumerate(support))

    sizes, cost = {}, 0
    for m in range(1, g + 1):
        if g % m:
            continue
        # zeta^(b*m)=1. Subtract smaller orders to obtain exact order m.
        f = [-2 ** (a * m)] + [0] * (b * m - 1) + [1]
        sizes[m] = (len(gcdpoly(support, f)) - 1
                    - sum(v for k, v in sizes.items() if m % k == 0))
        if sizes[m]:
            phi = sum(gcd(k, m) == 1 for k in range(1, m + 1))
            assert 2 * sizes[m] >= b * phi
            cost += b * phi
    assert sum(sizes.values()) == d and cost <= 2 * d
    for i in range(P):
        for j in range(i, P, b):
            # U_j/R^j divided by U_i/R^i is an integral power of two.
            ratio = Q(U[j], U[i]) / 2 ** (a * ((j - i) // b))
            for term in (ratio.numerator, ratio.denominator):
                assert term & (term - 1) == 0
    return d


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    tests = [chart(x) for x in range(1, 4096, 2)]
    assert max(n for n, _ in tests) >= 10
    print("Ordinary charts, longest, shifted entries:", len(tests),
          max(n for n, _ in tests), sum(v for _, v in tests))
    words = [[1, 2], [1, 2] * 6, [1, 1, 3] * 4, [1, 1, 2, 3],
             [2, 2, 1, 1, 2, 1, 1, 2, 3, 1, 1, 1],
             [1] * 8 + [2] * 8, [2, 1, 1, 1] * 3 + [3, 1, 1, 2]]
    print("Dimensions of periodic spectral supports:", [periodic(g) for g in words])
