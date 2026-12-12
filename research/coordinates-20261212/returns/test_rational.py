"""Exact finite controls for RATIONAL.md, including repeated differences."""

from collections import defaultdict
from itertools import product
from math import gcd


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def factors(g):
    parts = []
    for ell in range(2, g + 1):
        if not g % ell:
            e = 1
            while not g % ell:
                g //= ell
                e *= ell
            parts.append(e)
    return parts


def check_differences(P, g, positions, val):
    """val(i) is an integer tuple, possibly a one-entry label."""
    counts = defaultdict(list)
    for i in positions:
        v = val[i]
        for j in positions:
            if i != j:
                diff = tuple(a - b for a, b in zip(v, val[j]))
                assert any(diff)
                counts[diff].append((i, j))
    repeated = 0
    parts = factors(g)
    for pairs in counts.values():
        if len(pairs) < 2:
            continue
        repeated += 1
        i = pairs[0][0]
        assert all((u - i) % P == 0 for pair in pairs for u in pair)
        assert len({u for pair in pairs for u in pair}) == 2 * len(pairs)
        for a, b in pairs:
            d = abs(a - b) // P
            assert len(pairs) <= 2 ** len(parts) * gcd(g, d)
    return repeated


def rational(w):
    p, A = len(w), sum(w)
    D = 2**A - 3**p
    if D <= 0:
        return None
    E = [0]
    for a in w:
        E.append(E[-1] + a)
    M = sum(3 ** (p - 1 - i) * 2**E[i] for i in range(p))
    u = gcd(D, M)
    q, n = D // u, [M // u]
    for a in w:
        y, rem = divmod(3 * n[-1] + q, 2**a)
        assert not rem and y % 2 == 1 and gcd(q, y) == 1
        n.append(y)
    assert n.pop() == n[0]
    if len(set(n)) < p or max(n) >= 4 * min(n):
        return None
    return E + [A + v for v in E[1:]], n, q


def packet_test(w, data):
    p, A = len(w), sum(w)
    E, n, q = data
    g = gcd(A, p)
    P = p // g
    packets = checked = repeats = 0
    for a in range(0, p, g):
        I = [i for i in range(p) if a <= (i * A) % p and 2 * ((i * A) % p - a) < p]
        if len(I) < 2:
            continue
        rows = [{i: E[t + i] - (i * A // p) for i in I} for t in range(p)]
        if any(max(row.values()) - min(row.values()) > 1 for row in rows):
            continue
        packets += 1
        checked += len(I)
        B = [min(row.values()) for row in rows]
        c = [{i: 2 ** (u - b) for i, u in row.items()} for row, b in zip(rows, B)]
        Z = [{i: row[i] * n[(t + i) % p] for i in I} for t, row in enumerate(c)]
        for t in range(p):
            b = B[(t + 1) % p] - B[t] + (A if t + 1 == p else 0)
            for i in I:
                assert b >= 1
                assert 2**b * Z[(t + 1) % p][i] == 3 * Z[t][i] + q * c[t][i]
        pair_data = {}
        for i in I:
            for j in I:
                if i > j:
                    continue
                key = Z[0][i] + Z[0][j]
                totals = tuple((z[i] + z[j], ct[i] + ct[j]) for z, ct in zip(Z, c))
                assert pair_data.setdefault(key, totals) == totals
        repeats += check_differences(P, g, I, {i: (Z[0][i],) for i in I})
    return packets, checked, repeats


def check_words():
    words = packets = checked = repeats = 0
    for p in range(2, 10):
        for w in product((1, 2, 3), repeat=p):
            if any(w >= w[j:] + w[:j] for j in range(1, p)):
                continue
            data = rational(w)
            if data is None:
                continue
            words += 1
            a, b, c = packet_test(w, data)
            packets += a
            checked += b
            repeats += c
    assert words > 20 and packets > 20
    print("Bounded primitive words, packets, labels, repeated differences",
          words, packets, checked, repeats)


def periodic_test():
    # Components supported on different rows can have different periods.
    # Within rank zero, compare full translate vectors of the signal Y.
    P = 5
    for g in (6, 12, 15, 18, 20, 24, 30, 36, 60):
        p = g * P
        mods = factors(g)
        Y = [1 + int(r < len(mods) and k % mods[r] == 0)
             for k in range(g) for r in range(P)]
        assert all(Y != Y[i:] + Y[:i] for i in range(1, p))
        I = range(0, p, P)
        nrep = check_differences(P, g, I, {i: Y[i:] + Y[:i] for i in I})
        assert nrep > 0
        print("Synthetic period, repeated ordered differences", p, nrep)


if __name__ == "__main__":
    check_words()
    periodic_test()
