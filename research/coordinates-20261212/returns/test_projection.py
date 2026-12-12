"""Exact controls for PROJECTION.md. No external dependencies."""

from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import gcd

from test_rational import factors, rational

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def moments():
    rows = [
        (2, 2, 2, 5, 73, 2528),
        (3, 2, 2, 3, 14, 6923),
        (2, 2, 1, 6, 55, 3313),
        (3, 2, 1, 11, 43, 7309),
        (2, 4, 2, 5, 91, 3487),
        (3, 4, 2, 11, 59, 13286),
    ]
    counts = 0
    for a, k, c, x, y, cap in rows:
        t = Fraction(x, y)
        r = Fraction(1, 30) if a == 2 else Fraction(4, 15)
        u = Fraction(1, a ** (c - 1))
        value = 0
        for tup in product(range(a), repeat=2 * k):
            z = (sum(tup[:k]) - sum(tup[k:])) % a
            value += t ** (2 * k - tup.count(0)) * (1 - u + a * u * (z == 0))
            counts += 1
        assert value == (1 + (a - 1) * t) ** (2 * k) + (a - 1) * u * (1 - t) ** (2 * k)
        w = int(3000 * r)
        estimate = (value**3000 / t**(2 * k * w)
                    * (r / (a - 1))**(k * w) * (1 - r)**(k * (3000 - w)))
        assert estimate < 2**cap
    print("Direct moment symbol tuples", counts)


def example(P, B, g):
    """A genuine rational cycle with separated periods in the tag rows."""
    parts = factors(g)
    rows = [j for j in range(P) if 2 * P // 3 < j * B % P < 4 * P // 5]
    assert len(rows) >= len(parts)
    row_mod = dict(zip(rows, parts))
    p = P * g
    w = [int(j in row_mod and k % row_mod[j] == 0)
         for k in range(g) for j in range(P)]
    b = [(i + 1) * B // P - i * B // P for i in range(p)]
    word = tuple(b[i] + w[(i + 1) % p] - w[i] for i in range(p))
    assert min(word) >= 1 and gcd(sum(word), p) == g
    _, n, q = rational(word)
    assert min(n) >= p * q and 100 * max(n) < 246 * min(n)
    Z = [z * (1 << bit) for z, bit in zip(n, w)]
    u = 3**P * pow(2, -B, q) % q
    assert len({pow(u, i, q) for i in range(g)}) == g
    assert pow(u, g, q) == 1
    for i in range(p):
        assert (Z[(i + 1) % p] << b[i]) == 3 * Z[i] + q * (1 + w[i])

    def differences(v, i, j):
        return tuple(v[(t + P * i) % p] - v[(t + P * j) % p] for t in range(p))

    pairs = defaultdict(list)
    for i in range(g):
        for j in range(g):
            if i != j:
                pairs[Z[P*i] - Z[P*j]].append((i, j))
    groups = defaultdict(list)
    count = 0
    for H, reps in pairs.items():
        if len(reps) < 2:
            continue
        count += 1
        i, j = reps[0]
        D = differences(Z, i, j)
        tags = differences(w, i, j)
        lags = defaultdict(list)
        for i, j in reps:
            assert D == differences(Z, i, j) and tags == differences(w, i, j)
            lags[(i-j) % g].append(j)
        assert len(lags) <= 2**len(parts)
        h = max(map(len, lags.values()))
        a = gcd(q, H)
        assert h <= a and all(gcd(q, z) == a for z in D)
        period = next(t for t in range(P, p + 1, P) if D[t:] + D[:t] == D)
        assert h * period <= p
        # A finite magnitude check, with a loose constant for these examples.
        assert max(map(abs, D)) * h <= 40 * p * q
        groups[a, len(reps).bit_length() - 1].append((tags, max(map(abs, D)) // a))
    assert count == {6: 8, 12: 18, 15: 26}[g]
    tested = 0
    for group in groups.values():
        # Exact sufficient length by the actual maximum scaled size.
        bound = 2 * max(v for _, v in group)
        length = 1
        while 2 ** (length * B // P) <= bound:
            length += 1
        assert length <= p
        # Distinct signed tag records give distinct symbolic differences.
        for t in [0, 1, P - 1, P, p - length, p - 1]:
            projections = {(v + v)[t:t+length] for v, _ in group}
            assert len(projections) == len(group)
            tested += len(group)
    print("Odd period, denominator bits, repeated values, projections",
          p, q.bit_length(), count, tested)


def projection_caps():
    # Pair a ternary side with a binary center and a reversed ternary side.
    # The group-difference caps are attained on both projections.
    def symbols(a):
        return [None] + [(i, j) for i in range(a) for j in range(a) if i != j]

    def lab(v, a):
        return 0 if v is None else (v[0] - v[1]) % a

    points = [(lab(u, 3), lab(v, 2), lab(z, 3))
              for u, z in zip(symbols(3), reversed(symbols(3))) for v in symbols(2)]
    for i in [0, 2]:
        for y in range(3):
            for z in range(2):
                assert sum(p[i] == y and p[1] == z for p in points) == (
                    (3 if y else 1) * (2 if z else 1)
                )
    tested = 0
    for K in [1, 2, 3, 6, 9, 18]:
        good = [(i, j, k) for i, j, k in points
                if (3 if i else 1) * (2 if j else 1) * (3 if k else 1) <= K]
        for values in product((0, 1, 3), repeat=8):
            a, b, c = values[:3], values[3:5], values[5:]
            lhs = sum(a[i] * b[j] * c[k] for i, j, k in good)**2
            side = lambda f: 3 * f[0]**2 + f[1]**2 + f[2]**2
            assert 9 * lhs <= K**2 * sum(b)**2 * side(a) * side(c)
            tested += 1
    print("Weighted projection tests", tested)


if __name__ == "__main__":
    moments()
    projection_caps()
    for g in (6, 12, 15):
        example(41, 65, g)
