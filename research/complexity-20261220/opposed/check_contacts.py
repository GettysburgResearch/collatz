"""Exact finite checks for CONTACT.md and COUNTS.md, using no external packages."""
from itertools import combinations
from functools import lru_cache


def unit_floor():
    """Lower bounds for all lifts modulo 3^6, with no cap or rounding."""
    p = 729
    edge = [(i, ((2 * i - 1) // 3) % (p // 3)) for i in range(2, p, 3)]
    doubled = [2 * i % p for i in range(p)]
    rows = [[0] * p for _ in range(181)]
    rows[0] = [int(i % 3 != 0) for i in range(p)]
    for _ in range(100):
        new = []
        for e, suffix in enumerate(rows):
            row = [new[-1][i] for i in doubled] if e else [0] * p
            for i, k in edge:
                row[i] += min(suffix[k], suffix[k + 243], suffix[k + 486])
            new.append(row)
        rows = new
    bound = min(rows[180][i] for i in range(p) if i % 3)
    assert bound == 3806956269900081827224439
    assert bound * bound > 1 << 163
    print("100-gap, total-280 lower bound:", bound)


def forward(y, n):
    gaps = []
    for _ in range(n):
        u = 3 * y + 1
        g = (u & -u).bit_length() - 1
        gaps.append(g)
        y = u >> g
    return tuple(gaps), y


def padding_and_small():
    assert 385**200 < 2 * 384**200
    for x in range(1, 129, 2):
        assert forward(x, 512)[1] == 1
    for y in range(1, 55, 2):
        if not y % 3:
            continue
        parity = int(y % 3 == 2)
        for t in range(13, 67):
            g = next(g for g in range(1, 7)
                     if ((y << g) - 1 - 3 * (-1)**(t-parity)) % 9 == 0)
            found = False
            for a in (g, g + 6):
                z, rem = divmod((y << a) - 1, 3)
                assert rem == 0 and z % 3
                w, rem = divmod((z << (t-a)) - 1, 3)
                assert rem == 0
                assert forward(w, 2) == ((t - a, a), y)
                found |= bool(w % 3)
            assert found
    print("two-gap padding and convergence through 128 checked")


@lru_cache(None)
def words(n, t):
    powers = [3**k for k in range(n)]
    out = []
    for cuts in combinations(range(1, t), n-1):
        points = (0,) + cuts + (t,)
        gaps = tuple(b-a for a, b in zip(points, points[1:]))
        c = sum(powers[n-j-1] << points[j] for j in range(n))
        out.append((gaps, c))
    return out


def backward(y, n, t):
    if not n:
        return {y} if not t else set()
    out = set()
    for g in range(1, t-n+2):
        x, rem = divmod((y << g) - 1, 3)
        if not rem:
            out.update(backward(x, n-1, t-g))
    return out


def compare():
    pairs = hits = 0
    for x in range(1, 32, 2):
        for n in range(1, 6):
            p = 3**n
            admissible = [(v, c) for t in range(n, 2*n+x.bit_length()+1)
                          for v, c in words(n, t)
                          if (p*x+c) % (2 << t) == 1 << t]
            assert len(admissible) == 1
            v, cv = admissible[0]
            v0, y = forward(x, n)
            assert v == v0
            for m in (0, 1, 2, 161*n//200):
                s = sum(v) + m
                starts = set()
                for w, c in words(n, s):
                    pairs += 1
                    if (c - (cv << m)) % p:
                        continue
                    z = ((y << s) - c) // p
                    assert z > 0 and z % 2 and z not in starts
                    assert forward(z, n) == (w, y)
                    starts.add(z)
                    hits += 1
                    # CONTACT (2). The relative height in a finite path
                    # is determined by the common endpoint and clocks.
                    for b in range(n+1):
                        a = sum(w[b:])
                        target = forward(z, b)[1]
                        assert target in backward(y, n-b, a)
                        assert a - sum(v) == m - sum(w[:b])
                assert starts == backward(y, n, s)
    print("residue-pair tests:", pairs, "accepted:", hits)


if __name__ == "__main__":
    assert __debug__
    unit_floor()
    padding_and_small()
    compare()
