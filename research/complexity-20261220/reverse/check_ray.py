"""Exact finite checks of the changes of variables in RAY.md, Python 3.10+."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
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


def selected_visit():
    # Every converging x has one visit in the half-open annulus.
    left, right = F(3, 8), F(1, 2)
    for x in range(1, 129):
        sel = []
        v, lin = x, F(x)
        for t in range(1024):
            if v == 1:
                if lin < left:
                    break
                if lin < right:
                    sel.append(t)
            if v & 1:
                lin *= F(3, 2)
                v = (3*v+1)//2
            else:
                lin /= 2
                v //= 2
        assert len(sel) == 1 and v == 1 and lin < left

    # Every phase on the ordinary cycle contributes r terms to a window
    # covering exactly r log-mesh spacings as in (12).
    for x in range(1, 129):
        v, lin = x, F(x)
        selected = Counter()
        for t in range(1024):
            if v in (1, 2) and lin < right:
                if lin >= right*F(3, 4)**7:
                    selected[v] += 1
                elif v == 2:
                    # Only stop at two. The next value from one can rise.
                    break
            if v & 1:
                lin *= F(3, 2)
                v = (3*v+1)//2
            else:
                lin /= 2
                v //= 2
        assert selected == {1: 7, 2: 7}

    hits = 0
    for m in range(1, 11):
        scale = F(4**m, 3**m)
        brute = {x for x in range(ceil(scale*left), ceil(scale*right))
                 if path(x, 2*m) == (m, 1)}
        words = set()
        for pos in combinations(range(2*m), m):
            num = sum((1 << i)*3**(m-r-1) for r, i in enumerate(pos))
            x, rem = divmod(4**m-num, 3**m)
            if not rem and 4*4**m < 8*num <= 5*4**m:
                assert x not in words
                words.add(x)
        assert brute == words
        hits += len(words)
    return hits


def localized_prefix():
    # Synthetic suffix data test only the arithmetic that centres the
    # remaining length and count. They are not assumed to form a cycle.
    length = 20_000
    a = 0
    pow3 = 1
    while pow3*3*25_000 <= 2**length:
        a += 1
        pow3 *= 3
    v = ceil(F(11*2**length, 5*pow3))
    v += (4-v) % 6
    scale = F(2**length, pow3)
    b = v/scale
    assert 12_000 < v < length**2 and F(215, 100) <= b <= F(225, 100)
    mid = 2*a-length
    assert F(21, 10) < b*(1-F(10, v)) <= b < F(23, 10)
    for m in range(mid-isqrt(length), mid+isqrt(length)+1):
        t, j = 5*m-length, 3*m-a
        assert length <= 4*m and 3*m <= length
        assert t > 0 and 0 <= j <= t and 2*j-t == m-mid
    for m in [mid, mid+1]:
        t, j = 5*m-length, 3*m-a
        assert F(2**t, 3**j)/F(2**(5*m), 3**(3*m)) == b/v


if __name__ == "__main__":
    cycle_laps()
    localized_prefix()
    assert selected_visit() > 0
    print("one-lap and seven-lap windows passed on starts through 128")
    n = 0
    for limits in [(F(21, 10), F(23, 10)), (F(1, 16), F(2)), (F(2), F(8))]:
        for shift in [lambda m: 0, lambda m: -(isqrt(m)//2), lambda m: m % 3 - 1]:
            n += check(limits, shift)
    assert n > 50
    print("ray regrouping and lap tests passed with", n, "active grouped terms")

