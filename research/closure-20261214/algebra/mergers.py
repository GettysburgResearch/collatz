"""Exact finite checks for MERGERS.md. Python 3.10+, standard library only."""
from fractions import Fraction
from functools import cache
from math import comb
import sys


def v2(n):
    return (n & -n).bit_length() - 1


def T(n):
    return (3*n + 1)//2 if n % 2 else n//2


def step(n):
    return (3*n - 1)//2 if n % 2 else n//2


def negative_estimates():
    base = Fraction(981, 1000)
    assert Fraction(3**3, 2**5) < base**5
    assert Fraction(5, 4)**5 * Fraction(2, 3)**3 < base**5
    total = sum(Fraction(sum(min(comb(h, b), 2*3**b) for b in range(h+1)), 2**h)
                for h in range(40, 500))
    assert total < Fraction(1095, 100) and total + 4*base**500/(1-base) < 11
    count = 0
    for m in range(2, 1 << 17):
        s = m
        seen = set()
        j = r = 0
        while s != 1 and s not in seen:
            seen.add(s)
            r += s % 2
            j += 1-s % 2
            s = step(s)
        if s == 1 and r >= 2:
            assert 9 * (1 << (j+r)) >= 128 * 3**r
            if m == 15:
                assert (j, r) == (5, 2)
            count += 1
    print("Checked the dyadic bound and", count, "eligible negative hits below 2^17.")


@cache
def r_if_member(j, m):
    r = 0
    while m != 1 and m <= (1 << j):
        if m % 2:
            r += 1
        else:
            j -= 1
        m = step(m)
    return r if m == 1 and j == 0 else None


def P(y):
    return (y >> v2(y)) * 3**v2(y)


def direct(y):
    keep = {}
    discard = 0
    n = y
    for i in range(1, v2(y)+1):
        n = 3*n//2
        for j in range(1, n.bit_length()):
            m = 1 + (-n) % (1 << j)
            d = (n + m - 1) >> j
            if d < 4 or d % 2 or d % 3 == 0:
                continue
            r = r_if_member(j, m)
            if r is None:
                continue
            if r > v2(d):
                assert 16*P(d) < P(y)
                discard += 1
                continue
            assert j not in keep
            keep[j] = (i, d, r)
            s = y-1
            for _ in range(i+j+r):
                s = T(s)
            assert s+1 == 3**r * (d >> r)
    return keep, discard


def physical(y):
    keep = {}
    w = y
    q = 0
    for j in range(1, P(y).bit_length()+1):
        q += v2(w)
        w = (P(w)+1)//2
        d = w
        r = 0
        while d % 3 == 0:
            r += 1
            d = 2*d//3
        if 1 <= q-r <= v2(y) and d % 2 == 0 and d > 2:
            keep[j] = (q-r, d, r)
    return keep


def main(limit):
    negative_estimates()
    kept = discarded = 0
    for y in range(4, limit+1, 2):
        if y % 3 == 0:
            continue
        edges, bad = direct(y)
        assert edges == physical(y)
        kept += len(edges)
        discarded += bad
    print("Checked", kept, "kept and", discarded, "discarded choices through", limit)


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 20000)
