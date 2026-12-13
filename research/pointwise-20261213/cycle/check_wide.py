"""PROPOSED replay for WIDE.md. Python 3.10+, gmpy2 2.3.x, python-flint 0.9.x."""

import sys
from bisect import bisect_left
from functools import lru_cache
from fractions import Fraction as F
from math import comb, gcd
from pathlib import Path
from gmpy2 import mpz
from check_finite import check_clocks, EPS, G, S

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "energy"))
from transfer import group, histogram
from lists import descend
from clock_bound import enclosure


def heights(stop):
    # H[a] lower-bounds p^2 for s >= 2^a. Default value 2^a.
    x, X, y = enclosure(stop + 256)
    H = {}
    a, b, c, d = x, y, X, y
    q0, q1, upper = 1, 0, False
    while q1 * q1 < 1 << stop:
        w, u = divmod(a, b)
        W, v = divmod(c, d)
        assert w == W and u > 0 and v > 0
        a, b, c, d = b, u, d, v
        q0, q1 = q1, q0 + w * q1
        if upper:
            i = (q1 * q1).bit_length()
            while i <= stop and 20 * v << i <= 7 * q1 * y:
                H[i] = min(H.get(i, 1 << i), q1 * q1)
                i += 1
        upper = not upper
    return H


def tags(k):
    # Negative length indicates a group permitting tag one only at its first one.
    return group(2 if k > 0 else 1, abs(k))


N = 24


@lru_cache(None)
def matrix(w, rev):
    if len(w) > 1:
        j = len(w) // 2
        A, B = matrix(w[:j], rev), matrix(w[j:], rev)
        return tuple(tuple(sum(r * x for r, x in zip(row, col)) for col in zip(*A)) for row in B)
    g = tags(w[0])
    d = histogram(g)
    D = 2 * max(d)
    h, m = 1 << sum(b for b, _ in g), 3 ** len(g)
    if rev:
        h, m = m, h

    def row(i):
        r = [0] * N
        for t in range((h * i - D) // m, (h * i + D) // m + 1):
            z = h * i - m * t
            r[abs(t) if abs(t) < N else 0] += sum(c * d[z - j] for j, c in d.items())
        return tuple(r)

    return tuple(row(i) for i in range(N))


@lru_cache(8192)
def energy(w, t):
    # t = 0 for equality, 1 modulo the odd power, 2 modulo the even power.
    rev = t == 2
    if rev:
        w = w[::-1]
    v = [1] * N if t else [1] + [0] * (N - 1)
    y = 0
    for i in range(0, len(w), 32):
        A = matrix(w[i : i + 32], rev)
        v = [sum(a * b for a, b in zip(row, v)) for row in A]
        d = v[0].bit_length() - 33
        if d > 0:
            v = [(x + (1 << d) - 1) >> d for x in v]
            y += d
    return mpz(v[0]) << y


@lru_cache(8192)
def diam(w):
    if len(w) == 1:
        return mpz(2 * max(histogram(tags(w[0]))))
    j = len(w) // 2
    return diam(w[:j]) * mpz(3) ** sum(map(abs, w[j:])) + (
        diam(w[j:]) << ((3 * sum(map(abs, w[:j])) + j) // 2)
    )


@lru_cache(4096)
def lattice(w, m, v, R):
    assert R > 0
    M = mpz(1) << m
    D = diam(w)
    r = pow(mpz(3), v, M)
    q, b, a, d = descend(M, r, (D.bit_length() + m - R.bit_length()) // 2)
    assert abs(q * d - a * b) == 1
    x, y = R * (q * r - M * a), D * q
    z, t = R * (b * r - M * d), D * b
    return (1 + 2 * ((abs(x) + abs(y)) >> m)) * (1 + 2 * ((abs(z) + abs(t)) >> m))


@lru_cache(None)
def calendar(a, q, t, limit):
    assert 0 <= t < 2 * a - 3 * q and gcd(a, q) == 1
    B = [2 + ((i - 1) * a + t) // q for i in range(56002)]
    W = [j - i for i, j in zip(B, B[1:])]
    assert B[0] == 0 and W[0] == 2
    T = [0] + [i for i in range(1, len(W)) if W[i - 1] == W[i] == 2]
    L = tuple(j - i for i, j in zip(T, T[1:]))
    assert all(k in (5, 7) and W[i : i + k] == [b for b, _ in group(2, k)] for i, k in zip(T, L))
    if limit:
        assert q == 665
        L = tuple(k if (((u + 2) * a + t) % q) < limit else -k for u, k in zip(T, L))
    return B, T, L


def slab(b, H, mode, limit, quota):
    A, q = (1054, 665) if b <= 15000 else (50508, 31867)
    B, T, L = calendar(A, q, mode, limit)
    base = bisect_left(T, 4 * b * S // (3 * G))
    for ofs in (0, -1, 1):
        f = base + ofs
        n = T[f]
        K = B[n] + 1
        assert 600 <= n <= 56000
        e = F(9, 100) if limit == 214 else F(0)
        w = (1 - e - F(64 * n, 1000000)) / q if q == 665 else F(1, 100000)
        m = n // 665 + 1 if q == 665 else 1
        for J in range(10):
            cap = w - EPS - F(m + 2 * J, quota * (J + 1))
            if cap > 0:
                break
        assert 0 <= J < n and cap > 0
        # Charge the possible marked positions and their original grades.
        cap /= sum(comb(n, j) * 4**j for j in range(J + 1))
        assert 0 < w < F(1, q) and 694 * (mode + 1) < 1000 * q
        assert cap > 0 and (e + q * w + n * (F(q * (G + 2), S) - A)) < 1 and q * G > A * S
        for k in (3, 6, 2, 5, 8, 4, 12, 16):
            W = F(8 * 694 * q, 3 * (1000 * q - 694 * (mode + 1))) * k * w * (1 << b)
            R = int(W)
            assert 2 * R + 2 < 1 << K
            l = bisect_left(T, (K - R.bit_length()) * S // G)
            while (R + 4 * T[l]) * 3 ** T[l] >= 1 << K:
                l -= 1
            j = bisect_left(T, R.bit_length() * S // G) - 1
            while (R >> B[T[j]]) > 0:
                j += 1
            assert 0 < l < l + 1 < j < f
            m = bisect_left(T, (T[l] + T[j]) // 2)
            for i in sorted([m, m - 1], key=lambda h: abs(T[l] + T[j] - 2 * T[h])):
                assert l < i < j
                N = energy(L[:l], 1) * energy(L[j:f], 2)
                for r, s in ((l, i), (i, j)):
                    u, v = T[r], T[s]
                    N *= energy(L[r:s], 0) * lattice(L[r:s], K - B[u], v, R >> B[u])
                num, den = N * (cap.denominator * k) ** 4, H**2 * (cap.numerator * (k - 1)) ** 4
                if num < den:
                    return True
    return False


def replay(H, a, stop, limit, quota, start, width):
    count = 0
    while a < stop:
        step = min(stop - a, max(1, (a - start) // width))
        while not any(slab(a + step, H.get(a, 1 << a), t, limit, quota) for t in (0, 21, 68, 45)):
            assert step > 1, a
            step //= 2
        count += 1
        a += step
        if count % 250 == 0:
            print("Slabs", count, "through", a, flush=True)
    print("Passed", count, "slabs through", a, flush=True)


def main():
    if not __debug__:
        raise SystemExit("Run without -O")
    check_clocks()
    assert (1 << (21409 + 2 * 66500)) > 5**66500
    assert min(min((i * G) % S, S - (i * G) % S) - 2 * i for i in range(1, 56001)) > S // 100000
    assert min(min((i * G) % S, S - (i * G) % S) - 2 * i for i in range(1, 665)) * 665 > 962 * S // 1000
    H = heights(65536)
    replay(H, 768, 8192, 163, 4096, 800, 70)
    replay(H, 2048, 4096, 214, 32768, 2250, 160)
    replay(H, 4096, 65536, 0, 131072, 4350, 220)


if __name__ == "__main__":
    main()
