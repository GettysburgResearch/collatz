"""Finite decompositions in Profile, Output, Parity and Speeds. No limit tests."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from math import comb, log2


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def advance(x, t):
    for _ in range(t):
        x = step(x)
    return x


def record_segment(y, length):
    """Time since this record for which it remains the last above two."""
    score = 0
    z = y
    for i in range(length):
        score += -9 if z % 2 else 11
        z = step(z)
        if score > 0:
            return length if z <= 2 else i
    return length


def check_split(m, n):
    direct, split, parity = Counter(), Counter(), 0
    arrivals = defaultdict(Counter)
    upper = 2**m
    for x in range(1, upper+1):
        z = x
        score = best = q = 0
        w = F(1, x)
        for t in range(n+1):
            if z > 2 and (not t or score > best):
                arrivals[t, z][q] += w
                # The strict affine input relation in Profile (6).
                assert x * 3**q <= 2**t * z
                assert (2**t * z - x * 3**q) < 2**t * 8
            best = max(score, best)
            if t == n:
                break
            q += z % 2
            score += -9 if z % 2 else 11
            z = step(z)
        direct[z] += w
        parity += (2*(z % 2)-1)*w
        if x <= 2:
            split[z] += w
        assert advance(x+2**n, n) == z+3**q

    for (t, y), grades in arrivals.items():
        j = n-t
        if record_segment(y, j) == j:
            split[advance(y, j)] += sum(grades.values())
    assert split == direct
    assert parity == sum((2*(z % 2)-1)*w for z, w in split.items())
    return len(arrivals)


def fair_pairs(n):
    records = []
    survival = []
    for t in range(n+1):
        rec = Counter()
        no = 0
        for word in range(2**t):
            score = best = 0
            for a in range(t):
                best = max(best, score)
                score += -9 if word >> a & 1 else 11
            if t == 0 or score > best:
                rec[word.bit_count()] += 1
            no += max(score, best) <= 0
        records.append(rec)
        survival.append(no)
    # Independent cut, compared against the chronological record split.
    ways = Counter()
    for word in range(2**n):
        score = best = t = q = 0
        for a in range(n):
            score += -9 if word >> a & 1 else 11
            if score > best:
                best = score
                t = a+1
                q = (word % 2**t).bit_count()
        ways[t, q] += 1
    assert sum(ways.values()) == 2**n
    expected = {(t, q): count*survival[n-t]
                for t, row in enumerate(records) for q, count in row.items()}
    assert ways == expected

def prefixes():
    # All low prefixes in each layer have exact binomial grade histogram.
    for s in range(17):
        hist = Counter()
        for x in range(2**s):
            y, q = x, 0
            for _ in range(s):
                q += y % 2
                y = step(y)
            assert advance(2**s+x, s) == 3**q+y
            hist[q] += 1
        assert hist == {q: comb(s, q) for q in range(s+1)}
    m = 80
    # One deterministic non-dyadic sample. No claim of typicality.
    base = 2**(2*m) + (2**(2*m)*355 // 113) % (2**(2*m))
    for slope in (F(0), F(1), F(5, 2), F(24, 5), F(13)):
        direct, shifted = Counter(), Counter()
        for s in range(m, 2*m):
            x = base >> (2*m-s)
            n = 10*m + int(slope*(s-m))
            direct[advance(x, n)] += 1
            shifted[advance(advance(x, s), n-s)] += 1
        assert direct == shifted
        entropy = sum(c/m * log2(m/c) for c in direct.values())
        assert 0 <= entropy <= log2(m)+1e-12


if __name__ == "__main__":
    rows = sum(check_split(m, n) for m in (2, 5, 8, 11, 12)
               for n in (0, 3, 7, 12, 19, 30))
    fair_pairs(16)
    prefixes()
    print(f"PASS {rows} record rows, 65536 fair words, 17 prefix layers, 5 speeds")
