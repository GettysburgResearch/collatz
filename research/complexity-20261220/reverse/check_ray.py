"""Exact finite checks of the changes of variables in RAY.md, Python 3.10+."""
from collections import Counter
from fractions import Fraction
from math import ceil, comb, isqrt

F = Fraction


def path(v, n):
    odd = 0
    for _ in range(n):
        if v & 1:
            v = (3*v + 1)//2
            odd += 1
        else:
            v //= 2
    return odd, v


def check(launch, j_offset):
    # Exact rational endpoints. Exercise the same algebra at small sizes
    # with a prescribed range of prefix lengths and the true binomial law.
    lo, hi = launch
    direct = Counter()
    grouped = Counter()
    envelope = {}
    times = range(4, 13)
    prefixes = range(1, 8)
    for m in times:
        j = 3*m + j_offset(m)
        scale = F(2**(5*m), 3**j)
        for s in prefixes:
            l = 5*m-s
            for q in range(s+1):
                conditional = F(3**q, 2**s)*scale
                left, stop = ceil(lo*conditional), ceil(hi*conditional)
                for v in range(left, stop):
                    if path(v, l)[0] == j-q:
                        direct[v, l] += F(comb(s, q), 2**s * v)
                if l not in envelope:
                    envelope[l] = left, stop
                a, b = envelope[l]
                envelope[l] = min(left, a), max(stop, b)
    for l, (left, stop) in envelope.items():
        for v in range(left, stop):
            k = path(v, l)[0]
            if not lo <= F(v*3**k, 2**l) < hi:
                continue
            for m in times:
                s = 5*m-l
                q = 3*m+j_offset(m)-k
                if s in prefixes and 0 <= q <= s:
                    assert 2*q-s == m-(2*k-l)+2*j_offset(m)
                    grouped[v, l] += F(comb(s, q), 2**s * v)
    assert direct == grouped
    return len(direct)


def cycle_laps():
    # The ordinary 1,2 cycle is useful for testing the phase identity
    # even though it cannot give a hit for the interval in the theorem.
    seen = 0
    for start in range(1, 65):
        prev = {}
        for l in range(1, 100):
            q, y = path(start, l)
            if y not in (1, 2):
                continue
            w = F(start*3**q, 2**l)
            if y in prev:
                old_date, old_linear = prev[y]
                assert l == old_date+2 and w == old_linear*F(3, 4)
                seen += 1
            prev[y] = l, w
    assert seen > 100


if __name__ == "__main__":
    cycle_laps()
    n = 0
    for limits in [(F(21, 10), F(23, 10)), (F(1, 16), F(2)), (F(2), F(8))]:
        for shift in [lambda m: 0, lambda m: -(isqrt(m)//2), lambda m: m % 3 - 1]:
            n += check(limits, shift)
    assert n > 50
    print("ray regrouping and lap tests passed with", n, "active grouped terms")

