"""PROPOSED finite check for 9/2 occupancy. Run with Python 3.10+ and NumPy.
No logarithm, root of unity or Fourier coefficient uses floating point.
See FINITE.md for the hypotheses, analytical argument and rounding bounds.
"""

from bisect import bisect_right
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import ceil, gcd, isqrt, prod


def require(ok, context):
    if not ok:
        raise ArithmeticError(context)


def atanh(b):
    u = (1 << 2200) // b
    j = a = 0
    while u:
        a += u // (2 * j + 1)
        u //= b * b
        j += 1
    return a, a + j + 2


x, X = atanh(2)
y, Y = atanh(3)
gamma, Gamma = F(x, Y), F(X, y)
S, G = 10**15, 1584962500721156
# Numerical phase grid and physical occupancy error.
GAP = 100000
EPS = F(1, 10**8)


def check_clocks():
    require(F(693, 1000) < F(2 * y, 1 << 2200) < F(2 * Y, 1 << 2200) < F(694, 1000), "ln 2")
    require(F(G, S) < gamma < Gamma < F(G + 1, S) and 3000 * 2 < GAP, "phase precision")
    p, q = 630138897, 397573379
    err = max(abs(q * g - p) for g in (gamma, Gamma)) + F(q, 1 << 72)
    require(gcd(p, q) == 1 and 2 * err + F(1, q) < EPS, "occupation discrepancy")
    a, b = F(693, 1000), F(694, 1000)
    L = (1 / b - 3 * EPS - F(17, 100) - F(2, 16 * 71)) / 4
    require(2 * Gamma - 3 < F(17, 100) and L * (1 - F(1, 1 << 71)) / (3 * b) > F(3, 20), "lower drift")
    require((1 / (2 * a) + EPS) / (3 * a) < F(7, 20), "upper drift")


def least_den(a, b):
    it = []
    while a.denominator != 1 and a // 1 == b // 1:
        j = a // 1
        it.append(j)
        a, b = 1 / (b - j), 1 / (a - j)
    p, q = ceil(a), 1
    for j in reversed(it):
        p, q = j * p + q, p
    return q


@lru_cache(None)
def clock(low, high):
    return least_den(gamma + F(3, 20 * high), Gamma + F(7, 20 * low))


@lru_cache(maxsize=10)
def phases(n):
    cuts = sorted((-i * G) % S for i in range(n + 1)) + [S]
    return sorted(
        ((i + GAP, j - GAP) for i, j in zip(cuts, cuts[1:]) if j - i > 2 * GAP), key=lambda x: x[0] - x[1]
    )


def diameter(hi, w, b):
    x = F(694 * b, 1000 * S)
    a = t = F(1)
    for j in range(1, 10):
        t *= x / j
        a += t
    return ceil(4 * hi * F(694, 1000) * w * (a + t * x / 9))


@lru_cache(maxsize=80)
def shell(n, rank):
    a, b = phases(n)[rank]
    w = F(b - a, S)
    ring = sorted((i * G) % S for i in range(n + 1))
    ext = ring + [S + x for x in ring]
    loss = max(bisect_right(ext, x + b - a + 2 * GAP) - i for i, x in enumerate(ring))
    B = [(a + i * G) // S for i in range(n + 1)]
    require(
        all(
            (b + i * G) // S == B[i] and (a + i * G) % S >= GAP and (b + i * G) % S <= S - GAP
            for i in range(n + 1)
        ),
        "calendar",
    )
    # Will any grade-one state fit at this phase?
    opts = [(1, 2, 4) if (a + i * G) % S <= 2 * G - 3 * S + GAP // 2 else (2, 4) for i in range(n + 1)]
    groups = []
    j = 0
    while j < n:
        v = j + 1
        while v < n and (B[v] - B[v - 1] == 1 or len(opts[v]) == 3):
            v += 1
        words = []
        for c in product(*opts[j:v]):
            if all(2 * c[i] <= c[i + 1] << (B[j + i + 1] - B[j + i]) for i in range(v - j - 1)):
                words.append(sum((u * 3 ** (v - j - i - 1)) << (B[j + i] - B[j]) for i, u in enumerate(c)))
        groups.append((j, v, tuple(words)))
        j = v
    K = B[-1] + (1 not in opts[-1])
    return B, K, groups, w, b, loss


def sample(lo, hi, n, rank):
    B, K, g, w, b, m = shell(n, rank)
    z = lo.bit_length() - 1
    cap = clock(lo, hi) * (w - EPS - F(m, min(16 * z, 4096)))
    d = diameter(hi, w, b)
    require(0 < cap and d < 1 << K and n < 3000, (z, n, rank))
    return B, K, g, d, cap


# Integer Fejer bound. A table cell contains all phases between
# j/J and (j+2)/J. Magnitudes are rounded up on a 16-bit grid.
J = 1 << 14
D = 1 << 16


def cos_up(a):
    x, y = 157 * a, 25 * J
    return 40320 * y**8 - 20160 * x**2 * y**6 + 1680 * x**4 * y**4 - 56 * x**6 * y * y + x**8


COS = [cos_up(i) for i in range(J // 2 + 1)]


@lru_cache(None)
def table(h):
    import numpy as np

    C = Counter(abs(x - y) for x in h for y in h)
    den = COS[0] * len(h) ** 2

    def upper(j):
        v = 0
        for a, c in C.items():
            r = (a * (j + 1)) % J
            v += c * COS[max(0, min(r, J - r) - a)]
        return min(D, 1 + isqrt(v * D * D // den))

    return np.array([upper(j) for j in range(J)], dtype=np.uint64)


def fejer(B, K, g, d, cap, H):
    import numpy as np

    require(H < 1 << 34 and H * d < 1 << K, "kernel width")
    M = 1 << K
    weights = [(table(h), (((pow(3, -v, M) << B[j]) % M) << 64) // M) for j, v, h in g]
    a = 1 << 46
    s = 0
    for u in range(1, H, 1 << 16):
        k = np.arange(u, min(H, u + (1 << 16)), dtype=np.uint64)
        w = np.full(k.size, a, dtype=np.uint64)
        for tab, c in weights:
            w = (w * tab[(k * np.uint64(c)) >> 50] + D - 1) >> 16
        s += int(w.sum())
    return (
        prod(len(h) for j, v, h in g)
        * F(a + 2 * s, a)
        / (H * (1 - F(103, 250) * F(H * d, M) ** 2) ** 2 * cap)
    )


@lru_cache(None)
def differences(h, e):
    C = Counter(sum(v) for v in product(h, repeat=e))
    D = Counter()
    for i, x in C.items():
        for j, y in C.items():
            D[i - j] += x * y
    return D


def lattice(m, v, B, L):
    # All (d,z) with d=2^m u - 3^v z, 0<=d<=L, |z|<=B.
    M = 1 << m
    if B == 0:
        return [(d, 0) for d in range(0, L + 1, M)]
    x, y = M * B, 0
    z, t = -(pow(3, v, M) * B), L
    while True:
        a = x * x + y * y
        if z * z + t * t < a:
            x, y, z, t = z, t, x, y
            continue
        h = (2 * (x * z + y * t) + a) // (2 * a)
        if h == 0:
            break
        z, t = z - h * x, t - h * y
    R = (abs(z) + abs(t)) // M
    T = (abs(x) + abs(y)) // M
    return [
        (a // B, abs(b) // L)
        for i in range(-R, R + 1)
        for j in range(-T, T + 1)
        if 0 <= (a := i * x + j * z) <= L * B and abs(b := i * y + j * t) <= B * L
    ]


def energy(B, K, g, powers, N):
    # Tent width N / 2^(K+1). All local powers are 2 or 4.
    a = g[0][0]
    L = 0
    data = []
    for (j, v, h), e in zip(g, powers):
        M = 3 ** (v - j)
        R = [[] for _ in range(M)]
        C = differences(h, e)
        Q = 1 << (B[j] - B[a])
        for d, c in C.items():
            R[d * Q % M].append((d * Q, c))
        data.append((M, R, L))
        L = L * M + max(C) * Q
    lst = lattice(K - B[a], g[-1][1], N >> (B[a] + 1), L)

    @lru_cache(maxsize=400000)
    def count(i, t):
        if i < 0:
            return int(t == 0)
        M, R, L = data[i]
        r = 0
        for u, c in R[t % M]:
            v = abs(t - u) // M
            if v <= L:
                r += c * count(i - 1, v)
        return r

    out = sum(count(len(g) - 1, d) * (2 if d else 1) * (N - (z << (1 + B[a]))) for d, z in lst)
    count.cache_clear()
    return F(out, N)


def mixed(B, K, g, d, cap, k, cuts):
    N = k * d
    require(N < 1 << K and k > 1, "tent width")
    delta = F(N, 2 << K)
    E = F(1)
    T = 1
    require(len(cuts) == 3, "three cuts")
    for piece, p in pieces(g, cuts):
        M = prod(len(h) ** (2 * e) for (j, w, h), e in zip(piece, p))
        A = energy(B, K, piece, p, N) - delta * M
        require(A >= 0, "nonnegative harmonic sum")
        E *= A
        T *= M
    total = prod(len(h) for j, v, h in g)
    require(T == total**4, "balanced product")
    bound = cap * (k - 1) / k - delta * total
    return bound > 0 and bound**4 > E


# Long cycles. Bound the number of signed quadruples for each D by
# decoding groups of two consecutive atoms modulo the local power of three.
@lru_cache(None)
def local(A, C, f, h, m):
    c = Counter((f * a + h * b) % m for a in A for b in C)
    q = Counter()
    for x, i in c.items():
        for y, j in c.items():
            q[(x + y) % m] += i * j
    return sum(t * t for t in q.values())


def floors(n, m, a, b):
    s = 0
    while True:
        q, a = divmod(a, m)
        r, b = divmod(b, m)
        s += q * n * (n - 1) // 2 + r * n
        n, b = divmod(a * n + b, m)
        if not n:
            return s
        m, a = a, m


def rough(B, K, g, d, cap, k=3):
    N = k * d
    require(N < 1 << K, "tent width")
    E = 1
    L = len(g)
    for s in range(4):
        h = g[L * s // 4 : L * (s + 1) // 4]
        W = [1]
        a = h[0][0]
        D = 0
        for i, (j, v, C) in enumerate(h):
            D = 3 ** (v - j) * D + ((2 * (max(C) - min(C))) << (B[j] - B[a]))
            w = W[-1] * local(C, (0,), 1, 1, 3 ** (v - j))
            if i:
                u, _, A = h[i - 1]
                w = min(w, W[-2] * local(A, C, 3 ** (v - j), 1 << (B[j] - B[u]), 3 ** (v - u)))
            W.append(w)
        R = N >> (B[a] + 1)
        M = 1 << (K - B[a])
        z = 3**v
        E *= W[-1] * (floors(2 * R + 1, M, z, D - R * z) - floors(2 * R + 1, M, z, -1 - D - R * z))
    return (cap * (k - 1) / k) ** 4 / E


# A cut (u,c) shares c whole atoms with midpoint at position u/2.
# The two adjacent pieces each take power 2 on a shared atom.
def pieces(g, cuts):
    I = [(0, 0), *cuts, (2 * len(g), 0)]
    for (u, c), (v, l) in zip(I, I[1:]):
        require(
            u % 2 == c % 2 and v % 2 == l % 2 and 0 <= u - c <= u + c <= v - l <= v + l <= 2 * len(g), "cuts"
        )
        yield g[(u - c) // 2 : (v + l) // 2], [1] * c + [2] * ((v - l - u - c) // 2) + [1] * l


def nearest(g, n, m):
    out = []
    for j in range(1, 4):
        i = min(
            range(len(g) - m + 1),
            key=lambda t: (
                abs(2 * ((g[t][0] if t < len(g) else n) + g[t + m - 1][1]) - n * j) if t + m else n * j
            ),
        )
        out.append((2 * i + m, m))
    return out


# Candidate selection only. All exclusions are tested by mixed, rough or fejer.
def picks(t, z):
    base = (4 * (z + 1) * 1000000 + 4754887) // 4754887
    out = []
    for off, r in product(range(-1, -10, -1), range(5)):
        n = base + off
        A = sample(1 << t, 2 << z, n, r)
        B, K, g, d, cap = A
        T = prod(len(h) for _, _, h in g)
        for m in range(3):
            cuts = nearest(g, n, m)
            E = 1
            M = 0
            for group, p in pieces(g, cuts):
                M = max(M, group[-1][1] - group[0][0])
                E *= prod(differences(h, e)[0] for (_, _, h), e in zip(group, p))
            for k in (2, 3, 4, 6):
                b = cap * (k - 1) / k - F(k * d * T, 2 << K)
                if b <= 0:
                    continue
                # Estimate for sorting only. Every retained record is checked exactly.
                cost = F(3**M * k * d * M, 1 << K)
                risk = E / b**4
                score = max(F(1), cost) * (1 + 32 * risk) ** 3
                out.append((score, n, r, k, cuts))
    return sorted(out)


def direct_choice(t0, z):
    out = []
    for n in range(3 * z // 4 - 4, 3 * z // 4 + 12):
        for rank in range(12):
            B, K, g, d, cap = sample(1 << t0, 2 << z, n, rank)
            T = prod(len(h) for j, w, h in g)
            t = F(T) / cap
            H = ceil(t * F(109, 100))
            while H * d < 7 * (1 << K) // 10 and H * (1 - F(103, 250) * F(H * d, 1 << K) ** 2) ** 2 < t * F(
                27, 25
            ):
                H = ceil(H * F(21, 20))
            if H * d < 7 * (1 << K) // 10:
                out.append((H, n, rank))
    return min(out)


def intervals(t, stop):
    while t < stop:
        z = t
        while z + 1 < stop and clock(1 << (z + 1), 2 << (z + 1)) <= clock(1 << z, 2 << z):
            z += 1
        yield t, z
        t = z + 1


def small(t, z):
    def args(n, r):
        return sample(1 << t, 2 << z, n, r)

    if z <= 96:
        H, n, r = direct_choice(t, z)
        return fejer(*args(n, r), H) < 1
    if z == 118:
        return mixed(*args(93, 3), 3, [(22, 2), (40, 2), (58, 2)])
    return any(mixed(*args(n, r), k, cuts) for _, n, r, k, cuts in picks(t, z)[:6])


def large(t, u):
    n = (4 * u * 1000000 + 4754887) // 4754887
    if t >= 700 and rough(*sample(1 << t, 1 << u, n + 1, 0)) > 1:
        return "block"
    A = sample(1 << t, 1 << u, n - 1, 0)
    return "mixed" if mixed(*A, 4, nearest(A[2], n - 1, 0)) else None


def verify():
    check_clocks()
    seen = Counter()
    end = 71
    for t, z in intervals(71, 250):
        require(t == end and small(t, z), ("lower band", t, z))
        seen["Fejer" if z <= 96 else "mixed"] += 1
        end = z + 1
    require(end == 250, "lower join")
    print("Checked exponents 71 through 249", dict(seen), flush=True)
    while end < 2048:
        w = end // 64 if end >= 600 else (end - 200) // 40 + 1
        while True:
            u = min(end + w, 2048)
            method = large(end, u)
            if method:
                break
            require(w > 1, ("higher band", end))
            w //= 2
        seen[method] += 1
        end = u
    require(end == 2048, "upper endpoint")
    print("Checked 2^71 <= s < 2^2048", dict(seen))


if __name__ == "__main__":
    verify()
