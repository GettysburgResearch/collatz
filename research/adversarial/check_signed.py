"""Bounded exact tests of (1), (6), (8) and (9) in Signed.md."""
from fractions import Fraction as F
from itertools import product


def check(g, e, z):
    k = len(g)
    m = [z]
    for a, b in zip(g, e):
        y, r = divmod(3 * m[-1] + b, 1 << a)
        assert r == 0 and y * z > 0
        m.append(y)
    assert m[0] == m[-1]
    for i in range(k):
        if m[i] < 0:
            continue
        a, b, y = g[i:] + g[:i], e[i:] + e[:i], m[i]
        h = y.bit_length()
        w = 0
        u = 0
        for j in range(h):
            w -= b[j % k] * (1 << u) * pow(3, -1-j, 1 << h)
            u += a[j % k]
        assert w % (1 << h) == y
        u = w = 0
        for j, (v, t) in enumerate(zip(a, b), 1):
            w = 3*w + t * (1 << u)
            u += v
            assert 3**j*y + w == (1 << u) * m[(i+j) % k]
            if m[(i+j) % k] == y:
                gain = F(3**j, 1 << u)
                s = sum(b[r] * F(1 << sum(a[:r]), 3**(r+1)) for r in range(j))
                assert y*(1/gain - 1) == s
                assert y*(1-gain) == gain*s


tested = closed = 0
for k in range(1, 6):
    for g in product(range(1, 4), repeat=k):
        D = 2**sum(g) - 3**k
        if D <= 0:
            continue
        W = [2**sum(g[:j])*3**(k-1-j) for j in range(k)]
        for e in product(range(-2, 3), repeat=k):
            if not any(e):
                continue
            tested += 1
            z, r = divmod(sum(x*y for x, y in zip(W, e)), D)
            if r == 0:
                closed += 1
                check(g, e, z)
print(tested, "signed schedules,", closed, "nonzero closing relations")
