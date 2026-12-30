"""Exact finite rank, padding and telescoping checks for Guesswork.md."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb, log


def by_gaps(a, n, h):
    """Independent enumeration, first gap outermost."""
    mod = a**h
    counts = Counter()
    for partial in combinations(range(1, n), h-1):
        clock = partial + (n,)
        address = sum(a**j * pow(2, -s, mod) for j, s in enumerate(clock))
        counts[address % mod] += 1
    return counts


def by_launch(a, n):
    table = Counter()
    odd = Counter()
    for x in range(2**n):
        y = x
        h = 0
        for _ in range(n):
            if y % 2:
                h += 1
                y = (a*y + 1)//2
            else:
                y //= 2
        assert 0 <= y < a**h
        table[h, y] += 1
        odd[h, y] += x % 2
    return table, +odd


def check(a, limit):
    p = Q(5, 8)
    old = Counter({(0, 0): 1})
    direct = Counter()
    sums = Counter()
    pairs = 0
    for n in range(1, limit+1):
        m, odd = by_launch(a, n)
        exact = Counter()
        for h in range(1, n+1):
            gaps = by_gaps(a, n, h)
            assert sum(gaps.values()) == comb(n-1, h-1)
            for z, count in gaps.items():
                exact[h, z] = count
        assert exact == odd
        assert m == old + exact
        boundary = Counter()
        for key, size in m.items():
            h, z = key
            if not h:
                continue
            pairs += 1
            w = p**h * (1-p)**(n-h)
            start = old[key]
            assert start + exact[key] == size
            for b in (0, 1, 2):
                # Conditional ranks run over the last tie block.
                direct[h, b] += w * sum(i**b for i in range(start+1, size+1))
                power = sum(i**b for i in range(1, size+1))
                sums[h, b] += w * power
                boundary[h, b] += w * power
        # Summation by parts with the finite terminal boundary restored.
        for key in sums:
            assert direct[key] == p*sums[key] + (1-p)*boundary[key]
        old = m
    print("a =", a, "max bits =", limit, "occupied positive-grade cells =", pairs)

def constants(a):
    p = log(2, a)
    lo, hi = 1., 10.
    for _ in range(70):
        q = (lo+hi)/2
        if (a*p)**(1/q)/a + (1-p)**(1/q) > 1:
            hi = q
        else:
            lo = q
    u = (a*p)**(1/q)/a
    d = -u*log(a*u)-(1-u)*log(1-u)
    assert 1/a < u < p and d > 0
    assert abs((1-u)**q - (1-p)) < 1e-13
    assert abs(a**(q-1)*u**q-p) < 1e-13
    base = max(1., p / (a*(1-(1-p)**.5)**2))
    if a == 3:
        assert abs(base-1.3652303186797294) < 1e-12
        assert abs(q-1-.1234383446159647) < 1e-12
    print("a =", a, "beta =", q-1, "mean base =", base)


if __name__ == "__main__":
    for a in (3, 5, 9, 15):
        check(a, 15 if a == 3 else 12)
        constants(a)
