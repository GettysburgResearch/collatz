"""One bit of a positive launch next to a supplied expanding departure tape."""
from functools import lru_cache
from itertools import combinations

K = 18
B, M = 2**18, 3**12
INV = pow(-M, -1, B)


def run(x, steps):
    word = 0
    for i in range(steps):
        word |= (x & 1) << i
        x = (3 * x + 1) // 2 if x & 1 else x // 2
    return word, x


def build():
    cols = {}
    for pos in combinations(range(K), 12):
        p = 0
        for i in pos:
            p = 3 * p + (1 << i)
        cols[p * INV % B] = p
    assert len(cols) == 18564
    return cols


COL = build()
SUPPORT = set(COL.values())


def survives(x, j=0):
    w, _ = run(x, K)
    return all(3**(12*j + (w % (1 << h)).bit_count()) > 2**(K*j + h)
               for h in range(1, K+1))


def entrances():
    for a, c in COL.items():
        if a % 2 or a + 1 not in COL or not survives(a+1):
            continue
        if M + COL[a+1] - c == -6*B:
            yield a, (M*a+c)//B


PORTS = list(entrances())


def gap(H):
    inv = pow(2, -(H + 1), M)
    pos = sorted(y * inv % M for _, y in PORTS)
    return max(b-a for a, b in zip(pos, pos[1:] + [pos[0]+M]))


@lru_cache(None)
def short():
    paths = {-6: ()}
    for _ in range(3):
        nxt = {}
        for e, path in paths.items():
            for x, c in COL.items():
                y = (x + e) % B
                if y in COL:
                    d, r = divmod(M*e + COL[y] - c, B)
                    assert not r
                    if d not in nxt:
                        nxt[d] = path + (x,)
        paths = nxt
    assert all(d in paths for d in range(-400, 401))
    return paths


@lru_cache(65536)
def witness(v):
    for c in SUPPORT:
        if c + v in SUPPORT:
            return c * INV % B
    return None


@lru_cache(32768)
def good(v, row):
    # Compute one 9-element row or column on demand.
    u, idx = v
    a, b = (B, -M) if row else (-M, B)
    return tuple(j for j in range(9) if witness(u + b * idx + a * j) is not None)


def route(d, m):
    # Endpoint d is a multiple of M. Use the two-step band construction.
    assert d % M == 0 and m % 2 == 0
    ym = B * (d // M)
    y = [ym * B**j // M**j for j in range(m, -1, -1)]
    assert abs(y[0]) <= 1
    u = [None] + [B*y[j] - M*y[j-1] for j in range(1, m+1)]
    idx = [0]*(m+1)
    for j in range(0, m+1, 2):
        idx[j] = next(i for i in range(9)
                      if (j == 0 or len(good((u[j], i), False)) >= 5)
                      and (j == m or len(good((u[j+1], i), True)) >= 5))
    for j in range(1, m, 2):
        rows = good((u[j], idx[j-1]), True)
        cols = good((u[j+1], idx[j+1]), False)
        idx[j] = min(set(rows).intersection(cols))
    path = [a+b for a, b in zip(y, idx)] + [d]
    labels = [witness(B*b - M*a) for a, b in zip(path, path[1:])]
    assert None not in labels
    return list(short()[path[0]]) + labels


def compile_neighbor(x, t):
    # x is an arbitrary residue mod 2^(t+1). The encoder never runs T on x.
    assert t >= 0
    L = ((t+17)//18)*18 or 18
    P = 2**(L+1)
    tail = (1 << 12) - 1  # departure word, not initial low digits
    c = 3**12 - 2**12
    R = 0
    for _ in range(L//18):
        R = (B*R - c)*pow(M, -1, P) % P
    d = M * (((x << (L-t)) - R)*pow(M, -1, P) % P)
    m = 2*L+24
    routes = route(d, m)
    loops = 5
    H = K*(loops + len(routes)) + L
    if gap(H) >= M//4-1:
        loops += 1
        H += K
    assert gap(H) < M//4-1
    routes = [72359]*loops + routes
    low, mod = R, P
    for a in reversed(routes):
        mod *= B
        low = (B*low - COL[a])*pow(M, -1, mod) % mod
    assert mod == 2**(H+1)
    for a, y in PORTS:
        q = (low-y)*pow(M, -1, mod) % mod
        if mod//4 <= q < mod//2:
            base = a + B*q
            words = [run(i, K)[0] for i in [a] + routes] + [tail]*(L//K)
            return base, words, L
    raise AssertionError("no length adjustment")


def test(x, t):
    ref, words, L = compile_neighbor(x, t)
    N = K*len(words)
    assert ref % 2 == 0 and ref.bit_length() == (ref+1).bit_length() == N
    anchor = ref
    for w in words:
        actual, anchor = run(anchor, K)
        assert actual == w and w.bit_count() == 12
    assert anchor % 2 == 0
    z = ref + 1
    for _ in range((N-L)//K):
        w, z = run(z, K)
        assert w.bit_count() == 12
    assert z % 2**(L+1) == (x << (L-t)) % 2**(L+1)
    assert z >= (ref+1)*2**(2*L)
    v = ref+1
    for _ in range(N):
        v = (3*v+1)//2 if v % 2 else v//2
        assert v > ref+1
    assert v % 2 == run(x, t)[1] % 2
    return N


if __name__ == "__main__":
    assert __debug__
    assert len(PORTS) == 30
    assert survives(72359 - 6, 1)
    print("short paths", len(short()), "ports", len(PORTS), flush=True)
    print("replay", [(t, x, test(x, t)) for t, x in
                     [(0, 1), (4, 27), (16, 98765), (19, 0), (37, 2**37-1),
                      (100, 2**89+201), (200, 3**101)]], flush=True)
    print("small words", sum(test(x, t) > 0 for t in range(5)
                              for x in range(1 << (t+1))))
