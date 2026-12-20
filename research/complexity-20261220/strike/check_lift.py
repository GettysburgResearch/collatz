"""Exact finite replays of the affine and binary identities in LIFT.md.

The exponential estimates are proved in the note, not tested numerically.
Run with Python 3.9+ and assertions enabled.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product


def mod(x, m):
    return (x.numerator * pow(x.denominator, -1, m)) % m


def val2(x):
    if not x:
        return 10**6
    lo = lambda t: (t & -t).bit_length()
    return lo(x.numerator) - lo(x.denominator)


class Tape:
    def __init__(self, gaps):
        self.gaps = gaps
        self.n = len(gaps)
        self.bits = tuple(int(j == 0) for g in gaps[::-1] for j in range(g))
        self.u = len(self.bits)
        self.D = [F(0)] * (self.u + 1)
        for i in reversed(range(self.u)):
            e = self.bits[i]
            self.D[i] = (e + 2*self.D[i+1]) / 3**e
        self.C = 0
        for i, g in enumerate(gaps):
            self.C = 2**g * self.C + 3**i
        assert self.C == self.D[0] * 3**self.n
        self.Z = F(self.C, 2**self.u)
        self.R = mod(self.Z, 3**self.n)

    def affine(self, k):
        # Outer k complete gaps.
        gs = self.gaps[:k]
        i = self.u - sum(gs)
        slope = F(3**k, 2**sum(gs))
        return slope, slope*self.D[i]


def pair(w, v, a, b, counts):
    if v.u - w.u + val2(a) < 0:
        w, v, a, b = v, w, 1/a, -b/a
        counts["reversed"] += 1
    u, t, n = w.u, v.u, w.n
    l = t-u+val2(a)
    a0 = a / F(2)**val2(a)
    q = (2**l*a0*w.C + 2**t*b - v.C) / 3**n
    assert q.denominator % 3
    counts["pairs"] += 1
    if t + min(0, val2(b)) < l:
        return
    assert val2(q) >= 0
    y = F(mod(-v.D[0], 2**t))
    x = (y-q) / (2**l * a0)
    assert val2(x) >= 0
    assert (3**n * y + v.C) / 2**t == a*(3**n * x + w.C) / 2**u + b
    precision = min(u, t + min(0, val2(b)) - l)
    if precision < u:
        counts["partial precision"] += 1
    slope, c = 1/(a0*2**l), -q/(a0*2**l)
    kx = ky = n
    for e in v.bits[:l]:
        assert mod(y, 2) == e
        y = (3**e*y+e)/2
        slope *= F(2, 3**e)
        c -= slope*e/2
        ky -= e
    for i in range(precision):
        ex, ey = w.bits[i], v.bits[l+i]
        assert mod(x, 2) == ex and mod(y, 2) == ey
        assert slope == F(3)**(ky-kx)/a0
        assert x == slope*y+c and mod(c, 2) == (ex ^ ey)
        assert c == slope*v.D[l+i] - w.D[i] - (b/a)*F(2**(u-i), 3**kx)
        if slope == 1 and c == 0 and ex:
            assert kx == ky
            aw, bw = w.affine(kx)
            assert v.affine(ky) == (a*aw, a*bw+b)
            counts["exact rows"] += 1
        x, y = (3**ex*x + ex)/2, (3**ey*y + ey)/2
        kx, ky = kx-ex, ky-ey
        slope *= F(3)**(ex-ey)
        c = (3**ex*c + ex - slope*ey)/2
        counts["rows"] += 1


def replay():
    counts = Counter()
    maps = [(1, 0), (1, 1), (1, -3), (1, F(1, 4)), (2, 0),
            (F(1, 4), F(3, 8)), (F(5, 7), F(4, 11)),
            (F(-7, 2), F(3, 5)), (-1, 2)]
    for n in range(2, 6):
        words = [Tape(gs) for gs in product((1, 2, 3), repeat=n)]
        buckets = defaultdict(list)
        for w in words:
            buckets[w.R].append(w)
        for a, b in maps:
            a, b = F(a), F(b)
            for w in words:
                for v in buckets[mod(a*w.Z+b, 3**n)]:
                    if a == 1 and b.denominator == 1:
                        assert (w.u != v.u or (v.C - w.C) % 2**w.u
                                or (v.gaps == w.gaps and b == 0))
                    pair(w, v, a, b, counts)
    assert all(counts[key] for key in ("pairs", "reversed", "partial precision",
                                       "exact rows", "rows"))
    print(dict(counts))


if __name__ == "__main__":
    replay()
