"""Finite checks of LOCAL_NORMS.md. No asymptotic conclusions are tested."""

from cmath import exp
from collections import Counter, defaultdict
from itertools import product
from math import pi, sin
from random import Random

rng = Random(45153)


def require(ok, *info):
    if not ok:
        raise ValueError(info)


def e(x):
    return exp(2j * pi * (x % 1))


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def grade_state(x, k):
    q = 0
    for _ in range(k):
        q += x % 2
        x = step(x)
    return q, x


def mark(word):
    v = 0
    for j, b in enumerate(word):
        v = 3**b * v + b * 2**j
    return v


def word_groups(r):
    out = defaultdict(list)
    for word in product(range(2), repeat=r):
        out[sum(word)].append(mark(word))
    return out


def two_groups(m, r, q):
    X, k = 2**m, r + q
    table = {y: rng.randrange(-2, 3) / 2
             for y in range(1, 2 * X * 3**k // 2**k)}
    U, V = word_groups(r), word_groups(q)
    for t in (0, 1 / 7, -1 / 13, 1 / 2, 0.4752):
        direct = sum(table[grade_state(x, k)[1]] * e(t * x)
                     for x in range(X, 2 * X)) / X
        expanded = 0j
        for a, us in U.items():
            for b, vs in V.items():
                M = 3**(a + b)
                Y = X * M // 2**k
                for ell in range(M):
                    s = t + ell
                    A = sum(e(-s * u / 3**a) for u in us) / 2**r
                    B = sum(e(-s * 2**r * v / M) for v in vs) / 2**q
                    C = sum(table[y] * e(s * 2**k * y / M)
                            for y in range(Y, 2 * Y)) / Y
                    expanded += A * B * C
        # Full words, untruncated, dyadic box. Here there is no
        # endpoint loss since T^k of a low residue is in [0, M).
        require(abs(direct - expanded) < 1e-9, m, r, q, t, direct, expanded)


def quiet():
    triples = 0
    for _ in range(100):
        word = [rng.randrange(2) for _ in range(100)]
        num, den = rng.randrange(1, 100), rng.randrange(1, 100)
        rows = []
        for b in word:
            nearest = (2 * num + den) // (2 * den)
            rows.append((nearest, abs(num - nearest * den), den))
            num *= 2
            den *= 3**b
        for j in range(98):
            n, a, u = rows[j]
            k, b, v = rows[j + 1]
            l, c, w = rows[j + 2]
            if 10 * a < u and 10 * b < v:
                require(2 * n == k * 3**word[j], j)
            if 100 * a < u and 100 * c < w:
                require(4 * n == l * 3**sum(word[j:j + 2]) and 10 * b < v, j)
                triples += 1
    require(triples > 0, triples)


def cube():
    X, hs = 2**8, (1, 3)
    f = {x: rng.randrange(2) for x in range(X, 2 * X)}
    mass = Counter()
    for x in range(X, 2 * X, 2):
        for alt in product(*(range(2**h) for h in hs)):
            us = tuple(a - (x >> h) % 2**h for a, h in zip(alt, hs))
            ds = (1,) + tuple(u << h for u, h in zip(us, hs))
            for flags in product(range(2), repeat=len(ds)):
                y = x + sum(d * b for d, b in zip(ds, flags))
                require(X <= y < 2 * X and y % 2 == flags[0], y, flags)
                for h, a, b in zip(hs, alt, flags[1:]):
                    require((y >> h) % 2**h == (a if b else (x >> h) % 2**h))
            mass[(x, us)] += 1
    require(max(mass.values()) == 1)
    for ds in ((1, -2, 40), (1, 2, 24), (1, 0, -16)):
        cur = dict(f)
        for d in ds:
            support = cur.keys() | {x - d for x in cur}
            cur = {x: cur.get(x + d, 0) - cur.get(x, 0) for x in support}
        for t in (0, 0.3241, 1 / 17, 1 / 2):
            F = sum(y * e(x * t) for x, y in f.items())
            for d in ds:
                F *= e(-d * t) - 1
            direct = sum(y * e(x * t) for x, y in cur.items())
            require(abs(direct - F) < 1e-9, ds, t, direct, F)


def balanced(n, j):
    N, M = 2**n, 3**j
    mask = [int(3**grade_state(x, n)[0] > N) for x in range(N)]
    # Numerators grouped in physical order. Use the periodizing
    # piecewise linear tent phi(t) = max(0, 1 - |t - 2|).
    S = [0j] * M
    for k in range(N, 3 * N):
        t = k / N
        mark_weight = (1 - abs(t - 2)) * (e(-t) - 1)
        S[k % M] += mark_weight * sum(m * e(t * x)
                                       for x, m in enumerate(mask)) / N

    def h_periodic(a):
        # Sum h(a/M+Nz) over z in Z, h(u)=e(2u) sinc(pi*u)^2.
        if a % M == 0:
            return int(a % (M * N) == 0)
        u = a / M
        return e(2 * u) * (sin(pi * u) / (N * sin(pi * u / N)))**2

    for r in range(-5, 6):
        direct = sum(e(-r * t / M) * s for t, s in enumerate(S))
        transformed = sum(h_periodic(x * M - r * N)
                          * (mask[(x + 1) % N] - mask[x]) for x in range(N))
        require(abs(direct - transformed) < 1e-9, n, j, r, direct, transformed)


if __name__ == "__main__":
    for options in ((6, 1, 2), (7, 2, 2), (8, 2, 3)):
        two_groups(*options)
    quiet()
    cube()
    for n in range(1, 8):
        for j in range(1, 6):
            balanced(n, j)
    print("Two groups, inactive pairs, binary cubes, filters and trit traces passed.")
