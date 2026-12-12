"""Integer checks of finite statements in SPACING.md. No external packages."""

from itertools import product
from math import gcd


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def trajectories():
    cases = hits = 0
    long_starts = [837799, 8400511, 63728127, 670617279, 4890328815]
    for x in list(range(1, 1000, 2)) + long_starts:
        b = x.bit_length()
        vals, states = [], [x]
        while states[-1] != 1:
            y = 3 * states[-1] + 1
            a = (y & -y).bit_length() - 1
            vals.append(a)
            states.append(y >> a)
        vals += [2] * 16
        states += [1] * 16
        N = len(vals) - 16
        for d in range(1, 17):
            n, off = max(b, d), 0
            bad = []
            for i in range(N):
                assert states[i] != states[i + d]
                if vals[i] != vals[i + d]:
                    bad.append(i)
                    off = i + 1
                else:
                    length = i - off + 1
                    assert (states[off] - states[off + d]) % (2**length) == 0
                    assert 2**(length + off + d) < 2**b * 3**(off + d)
            k = 0
            while 8 * n <= N:
                assert any(4 * n <= i < 8 * n for i in bad)
                n *= 2
                k += 1
                assert sum(i < 4 * n for i in bad) >= k
                hits += 1
            cases += 1
    print("Path and lag pairs", cases, "qualifying annuli", hits)
    assert hits > 0


def spacings(p, h):
    D = d0 = D0 = p
    for m in range(1, p // gcd(p, h)):
        z = m * h % p
        d = min(z, p-z)
        if d < d0:
            d0, D0 = d, D
        assert 0 < d0 <= d and 2*m*D0 >= p
        assert m*D <= p
        yield m, d, D
        D = min(D, d)


def rotations():
    lifts = triples = 0
    for p in range(2, 161):
        for h in range(1, p):
            triples += sum(1 for _ in spacings(p, h))
    for p in range(2, 11):
        for h in range(1, p):
            data = list(spacings(p, h))
            for word in product(range(2), repeat=p):
                w = word + word
                k = sum(w[i] != w[i + h] for i in range(p))
                for m, d, D in data:
                    s = 0 if m*h % p == d else d
                    used = set()
                    for u in range(D):
                        if w[u] == w[u+d]:
                            continue
                        z = next(a for j in range(m)
                                 if w[a := (u+s+j*h) % p] != w[a+h])
                        assert z not in used
                        used.add(z)
                    assert len(used) <= k
                    lifts += 1
    print("Multiplier triples", triples, "binary word transfers", lifts)


if __name__ == "__main__":
    trajectories()
    rotations()
