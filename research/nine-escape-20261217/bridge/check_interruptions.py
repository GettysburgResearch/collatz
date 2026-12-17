"""Exact finite identities and numerical mesh audit for INTERRUPTIONS.md.

Run python3 -B check_interruptions.py with assertions enabled.
This cannot test Evertse--Ferretti or an asymptotic conclusion.
"""
from collections import Counter
from fractions import Fraction
from math import floor, gcd, log2, prod
from random import Random


def valuation(q, p):
    assert q > 0
    result = 0
    while q % p == 0:
        result += 1
        q //= p
    return result


def core(q):
    return q // ((1 << valuation(q, 2)) * 3 ** valuation(q, 3))


def local_product(xs):
    """Coordinate forms at infinity and 3, replace the first at 2."""
    prod_inf = prod(xs)
    v2 = valuation(sum(xs), 2) + sum(valuation(x, 2) for x in xs[1:])
    v3 = sum(valuation(x, 3) for x in xs)
    return Fraction(prod_inf, (1 << v2) * 3 ** v3)


def mesh_audit(xs, n):
    # The underlying product and the height bounds are checked exactly.
    d = len(xs)
    h = max(xs)
    assert h ** 4 >= (1 << n) and h <= (1 << (7 * n))
    base = log2(h)
    m = 256 * d
    arrays = [
        [1 - log2(x) / base for x in xs],
        [valuation(x, 2) / base for x in [sum(xs), *xs[1:]]],
        [valuation(x, 3) * log2(3) / base for x in xs],
    ]
    total = 0
    for a in arrays:
        assert min(a) >= -1e-12 and max(a) <= 2 + 1e-12
        assert sum(abs(v - u) for u, v in zip(a[1:], a[2:])) <= 40
        z = [floor(m * x) for x in a]
        assert sum(abs(v - u) for u, v in zip(z[1:], z[2:])) <= 40 * m + d
        total += sum(z)
    assert total * 32 > m * (32 * d + 1)


def verify(y0, data, stats):
    n = sum(a for a, _, _ in data)
    big_b = sum(b for _, b, _ in data)
    assert n > 0 and y0 > 0
    y = y0
    aa = bb = 0
    xs = [3 ** big_b * y0]
    ds = []
    for a, b, delta in data:
        assert a > 0 and b >= 0 and delta >= 0
        y, rem = divmod((3 ** b) * y + delta, 1 << a)
        assert not rem and y > 0
        bb += b
        if delta:
            ds.append(delta)
            xs.append((1 << aa) * (3 ** (big_b - bb)) * delta)
        aa += a
    assert sum(xs) == y << n
    raw = local_product(xs)
    cost = y0 // (3 ** valuation(y0, 3)) * prod(map(core, ds))
    assert raw == Fraction(cost, 1 << (n + valuation(y, 2)))
    g = gcd(*xs)
    xx = [x // g for x in xs]
    reduced = local_product(xx)
    d = len(xs)
    assert reduced == raw / core(g) ** d
    assert reduced >= Fraction(1, d * max(xx))
    stats["products"] += 1
    if big_b <= 2 * n and y0 * prod(ds) <= (1 << (2 * n)) and cost ** 2 <= (1 << n):
        assert d >= 2 and reduced ** 2 <= Fraction(1, 1 << n)
        stats["eligible"] += 1
        if n >= 32:
            mesh_audit(xx, n)
            stats["meshes"] += 1
    return y


def test_companions(stats):
    for start in range(3, 2000, 2):
        xs = [start]
        gaps = []
        for _ in range(80):
            w = 3 * xs[-1] + 1
            a = valuation(w, 2)
            w >>= a
            if w == 1:
                break
            gaps.append(a)
            xs.append(w)
        if not gaps:
            continue
        ds = [1]
        for a in reversed(gaps):
            ds.append(((ds[-1] << a) + 1) // 3)
        ds.reverse()
        eps = [(v << a) - 3 * u for a, u, v in zip(gaps, ds, ds[1:])]
        assert all(abs(e) <= 1 for e in eps)
        assert all(0 < d <= x for x, d in zip(xs, ds))
        # Start after the last possible tie for strict positivity.
        lo = 1 + max((i for i, (x, d) in enumerate(zip(xs, ds)) if d == x), default=-1)
        if lo == len(gaps):
            continue
        for sign in [-1, 1]:
            data = [(a, 1, 1 + sign * e) for a, e in zip(gaps[lo:], eps[lo:])]
            y = verify(xs[lo] + sign * ds[lo], data, stats)
            assert y == xs[-1] + sign * ds[-1]
            stats["signed tracks"] += 1


def main():
    assert __debug__
    rng = Random(20261217)
    stats = Counter()
    for _ in range(256):
        y = y0 = rng.randrange(1, 1000)
        data = []
        for i in range(rng.randrange(20, 80)):
            a = rng.randrange(1, 4)
            b = rng.randrange(3)
            z = 3 ** b * y
            delta = (-z) % (1 << a)
            if i % 19 == 0:
                delta += rng.randrange(1, 8) << a
            y = (z + delta) >> a
            data.append((a, b, delta))
        assert verify(y0, data, stats) == y
    for n in range(32, 161):
        # The first positive perturbation absorbs a large power of 2.
        # Cost failure is intentional in the adjacent all-homogeneous test.
        short = [(1, 1, 1)] * n
        short[0] = (1, 1, (1 << (n // 2)) + 1)
        y = 1
        data = []
        for a, b, delta in short:
            delta = delta if y % 2 else 0
            data.append((a, b, delta))
            y = (3 * y + delta) // 2
        assert verify(1, data, stats) == y
        assert verify(1 << n, [(1, 1, 0)] * n, stats) == 3 ** n
    test_companions(stats)
    assert stats["meshes"] > 100 and stats["signed tracks"] > 500
    print(dict(sorted(stats.items())))


if __name__ == "__main__":
    main()
