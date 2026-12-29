"""Construct and verify word pairs from UniversalOffsets.md."""


def v2(z):
    assert z
    return (z & -z).bit_length()-1


def words(d, c):
    assert d >= 0 and c % 2 == (d > 0)
    suffix = []
    forced = None
    while True:
        if d == 1 and abs(c) == 1:
            p, q = ([3, 1], [1, 2]) if c > 0 else ([1, 4], [3, 1])
            break
        U = 3*c + 1 - (1 << d)
        if U == 0:
            p, q = [d+1], [1]
            break
        r = v2(U)
        b = U >> r
        e = max(1, d-r+1)
        if forced is not None:
            e, forced = forced, None
        elif d == 1 and r == 1:
            if (3*b+1) % 8 == 6:
                e = 2
                forced = v2(3*((3*b-3)//2)+1)
            else:
                e = v2(3*b+1)
        elif d >= 2 and c == (1 << d)-1:
            e = d+1
        assert r > 0 and r+e > d
        suffix.append((r, r+e-d))
        d, c = e, b
    for g, h in reversed(suffix):
        p.append(g)
        q.append(h)
    return p, q


def numerator(word):
    u = K = 0
    for g in reversed(word):
        K = 3*K + (1 << u)
        u += g
    return K


def forward(x, word):
    assert x >= 1 and x % 2
    for g in reversed(word):
        x = 3*x+1
        assert v2(x) == g
        x >>= g
    return x


def check(d, c):
    p, q = words(d, c)
    n, u, kp, kq = len(q), sum(q), numerator(p), numerator(q)
    assert len(p) == n and sum(p) == u+d
    assert 3**n * c + kp == kq << d
    mod = 1 << (u+1)
    x0 = (((1 << u)-kq) * pow(3**n, -1, mod)) % mod
    for shift in [1+abs(c), 101+abs(c)]:
        x = x0 + shift * mod
        assert forward((x << d)+c, p) == forward(x, q)
    return n, u+d


if __name__ == "__main__":
    cases = [(d, c) for d in range(13) for c in range(-501, 502)
             if c % 2 == (d > 0)]
    cases += [(d, (1 << d)-1) for d in (13, 20, 25, 50, 100)]
    cases += [(1, (1 << n)+5) for n in (64, 256, 512)]
    data = [check(d, c) for d, c in cases]
    print(len(data), "verified pairs, largest depth and total",
          max(t[0] for t in data), max(t[1] for t in data))
