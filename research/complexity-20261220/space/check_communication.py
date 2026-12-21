"""Integer replay for STREAM.md and FIRST.md, Python 3.10+.

Finite entries, rank witnesses, covariance identities and selected words only.
The asymptotic proofs do not depend on numerical tests.
"""
from random import Random
from math import comb


def step(x):
    return (3*x + 1)//2 if x & 1 else x//2


def run(x, t):
    s = 0
    for _ in range(t):
        s += x & 1
        x = step(x)
    return x, s


def rank_mod(a, p):
    a = [row[:] for row in a]
    pivot = 0
    for j in range(len(a[0])):
        hit = next((i for i in range(pivot, len(a)) if a[i][j] % p), None)
        if hit is None:
            continue
        a[pivot], a[hit] = a[hit], a[pivot]
        lead = pow(a[pivot][j], -1, p)
        for i in range(pivot+1, len(a)):
            if a[i][j] % p:
                mul = a[i][j] * lead % p
                for l in range(j, len(a[i])):
                    a[i][l] = (a[i][l] - a[pivot][l] * mul) % p
        pivot += 1
    return pivot


def lift(v, s, k):
    assert v % 3 and 4*s <= k
    y = v
    steps = 0
    for _ in range(s):
        e = next(j for j in range(4)
                 if ((y << (j+1))-1) % 9 in (3, 6))
        y = ((y << (e+1))-1)//3
        steps += e+1
    a = y << (k-steps)
    assert run(a, k) == (v, s)
    return a


def check_pred(h):
    M = 1 << h
    ell = h
    s = 0
    while 3**s < 4*M << ell:
        s += 1
    k = 4*s
    n = k+h
    N = 2*M
    f = [1 - 2*(run(z, h)[0] & 1) for z in range(N)]
    assert f[:M] == [-u for u in f[M:]]
    K = [[f[(r+z) % N] for z in range(N)] for r in range(N)]
    # The upper bound is by opposite columns. A single good prime
    # witnesses the rational lower bound.
    assert any(rank_mod(K, p) == M for p in (101, 103, 107, 109))
    low = [lift(r if r % 3 else r+N, s, k) for r in range(N)]
    assert max(low) < 1 << (k-ell)
    for z in range(N):
        q = M//2 + (z*pow(3, -s, M//2)) % (M//2)
        m, rem = divmod((3**s*q-z) % N, M//2)
        assert 0 <= m <= 3 and rem == 0
        for r in range(N):
            a = low[(r - m*(M//2)) % N]
            x = a + (q << k)
            assert x.bit_length() == n
            assert 1 - 2*(run(x, n)[0] & 1) == K[r][z]
    return N*N


def check_disagreement(t):
    # Eq. (6), summing over complete parity cylinders.
    N = 1 << t
    path = [run(x, t)[1] for x in range(N)]
    for c in (1, 3, 9, 27, N-1):
        sq = sum((path[(x+c) % N] - path[x])**2 for x in range(N))
        mix = 0
        for j in range(t):
            size = 1 << (j+1)
            f = [run(x, j)[0] & 1 for x in range(size)]
            mix += (N//size)*sum(f[x] != f[(x+c) % size] for x in range(size))
        assert sq == mix


def clock(n):
    m = 0
    while 3**(m+1) <= 1 << (n-1):
        m += 1
    for s in (m, m-1, m-2):
        t = (3**s).bit_length()
        if 2*3**(2*s) <= 1 << (2*t):
            assert 1 <= n-t <= 5
            assert 2*3**s > 1 << t
            return s, t
    raise AssertionError("Clock failed")


def balanced(n, rng):
    word = [0, 1]*(n//2)
    rng.shuffle(word)
    return word


def numerator(word):
    c = 0
    for i, e in enumerate(word):
        if e:
            c = 3*c + (1 << i)
    return c


def check_first(n, rng):
    s, t = clock(n)
    D = 192*(n//1536)
    h = 2*D
    k = t-h
    b = n-t
    assert D and t-s > (5*D)//2
    assert 2*3**D < 1 << h
    assert 3**(5*D//6) > 1 << (5*D//4)
    assert comb(64, 32) > 1 << 60
    factor = -pow(3, -s, 1 << k)
    total = 0
    for kind in ("A", "B"):
        rows = {}
        c_values = set()
        for _ in range(18):
            w = (sum((balanced(64, rng) for _ in range(D//64)), [])
                 if kind == "A" else balanced(D//6, rng) + [1]*(5*D//6))
            u = sum(w)
            full = [1]*(s-u) + [0]*(k-D-(s-u)) + w
            c = numerator(w)
            assert len(full) == k and sum(full) == s
            a = factor * numerator(full) % (1 << k)
            v, p = run(a, k)
            assert p == s
            z0 = run(a % (1 << (k-D)), k-D)[0]
            assert v << D == 3**u*z0 + 3**s*(a >> (k-D)) + c
            c_values.add(c)
            r = v % (1 << h)
            if all(run((sign*(r-r0)) % (1 << h), h)[1] >= 4
                   for sign in (-1, 1) for r0 in rows):
                rows[r] = a
        if kind == "B":
            ordered = sorted(c_values)
            assert all(v-u >= 3**(5*D//6) for u, v in zip(ordered, ordered[1:]))
        assert len(rows) >= 12
        for r, a in rows.items():
            for r0 in rows:
                q = (1 << (h+b-1)) + (factor*r0) % (1 << h)
                x = a + (q << k)
                assert x.bit_length() == n
                y = x
                for clock_step in range(1, n+1):
                    y = step(y)
                    if clock_step == t and r == r0:
                        assert y < x
                        break
                    assert y > x
                total += 1
    return total


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    print("Full translate entries and modular ranks", sum(check_pred(h) for h in range(1, 7)))
    for t in range(1, 13):
        check_disagreement(t)
    print("Disagreement identities", 60)
    for n in range(16, 256):
        clock(n)
    rng = Random(20261220)
    cases = (1536, 1537, 1541, 3073)
    print("First descent entries", sum(check_first(n, rng) for n in cases))
