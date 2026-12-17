#!/usr/bin/env python3
"""Exact finite checks for SHORTCUT.md. All phase tests use rational powers."""

from fractions import Fraction as Q
from math import factorial


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def qlog(l):
    q = 0
    while 3 ** (q + 1) <= 2**l:
        q += 1
    return q


def chart(x, cap=90):
    X = [x]
    W, V = [Q(1)], [Q(4 * x + 1)]
    w = [Q(x)]
    # sigma = 2/5. Use the condition max w / min w < 3^(7/5).
    for _ in range(cap):
        u = W[-1] * 2 / (3 if X[-1] % 2 else 1)
        y = shortcut(X[-1])
        z = x / u
        assert (4 * y + 1) * u == V[-1] + W[-1]
        if y in X or max(max(w), z) ** 5 >= 3**7 * min(min(w), z) ** 5:
            break
        W.append(u)
        V.append((4 * y + 1) * u)
        w.append(z)
        X.append(y)
    base = min(w)
    marks = [3 if z < 3 * base else 1 for z in w]
    ph = [b * z / (3 * base) for b, z in zip(marks, w)]  # 3^theta
    assert all(1 <= t < 3 for t in ph)
    n = len(w)
    checked = 0
    for l in range(1, n):
        q = qlog(l)
        eta = Q(2**l, 3**q)
        if eta**5 >= 3**3:
            continue
        P, R = [], []
        for i in range(n - l):
            m = Q(marks[i + l], 3 if ph[i] < eta else 1)
            assert m in (1, 3)
            assert m == marks[i] * W[i + l] / (W[i] * eta)
            if ph[i] < eta:
                assert m == 1
            if (ph[i] / eta) ** 5 > 3**2:
                assert m == 3
            R.append(m)
            P.append(m * (4 * X[i + l] + 1))
            assert P[-1] == marks[i] * V[i + l] / (W[i] * eta)
            assert (P[-1] - m) % 4 == 0
            if i:
                ratio = 3 if ph[i - 1] < 2 else 1
                assert 2 * P[i] == ratio * (P[i - 1] + R[i - 1])
            checked += 1
    return n, checked


def thresholds():
    # Near the upper cut, take v equal to the stated limiting width
    # in the theorem. Strictly smaller v suffices for each conclusion.
    # Tuple entries are h, 3^v, direction and k.
    cases = [(0, Q(2), "back", 2),
             (1, Q(3, 2), "forward", 3),
             (1, Q(4, 3), "back", 8),
             (7, Q(9, 8), "forward", 255)]
    for h, width, direction, k in cases:
        for j in range(1, h + 1):
            alpha = Q(2**j, 3 ** qlog(j))
            assert width <= min(alpha, 3 / alpha)
        power = (3 / width) * 2 ** (h + 1)
        a = 0
        while 3 ** (a + 1) <= power:
            a += 1
        radix = 2 ** (h + 1) if direction == "forward" else 3**a
        assert k == radix - 1
        for E in range(-k, k + 1):
            if direction == "back" and (2 * E) % radix == 0:
                assert E == 0
            if direction == "forward":
                for b in range(h + 2):
                    if (2 * E * 3**b) % (2 * radix) == 0:
                        assert E == 0


def rank_check(x, n=28, d=6):
    # A nonzero determinant modulo a prime establishes the corresponding
    # lower bound over Q. Return the actual rank on this reduction.
    p = 1000003
    w = 1
    seq = [w]
    for _ in range(n + d - 2):
        w = (2 * w * (pow(3, -1, p) if x & 1 else 1)) % p
        x = shortcut(x)
        seq.append(w)
    a = [seq[i:i + d] for i in range(n)]
    pivot = 0
    for j in range(d):
        k = next((k for k in range(pivot, n) if a[k][j]), None)
        if k is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        inv = pow(a[pivot][j], -1, p)
        for k in range(pivot + 1, n):
            mul = a[k][j] * inv % p
            for t in range(j, d):
                a[k][t] = (a[k][t] - mul * a[pivot][t]) % p
        pivot += 1
    return pivot


def determinant_check():
    for r in range(1, 100):
        assert factorial(r) * 6 ** (2 * r * r) <= 2 ** (7 * r * r)
        for X in [1, 17, 2**100 + 1]:
            L = 30 * (r + 1)**2 + (4 * X + 1).bit_length()
            assert ((r + 1) * 2 ** (7 * r * r) * 3**r
                    * (4 * X + 1 + 2**r)) < 2 ** (L - 1)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    samples = [chart(x) for x in range(1, 2049)]
    print("Charts, longest, shifted entries:", len(samples),
          max(n for n, _ in samples), sum(v for _, v in samples))
    thresholds()
    determinant_check()
    ranks = [rank_check(x) for x in [1, 2, 3, 27, 97, 871, 6171]]
    assert ranks[0] == ranks[1] == 2 and ranks[-1] == 6
    print("Sample clock ranks modulo 1000003:", ranks)
