"""Exact finite checks for the fixed-grade coalescence consequence of Height.

No estimate of the exceptional probability is tested or assumed. All heights,
clock comparisons and suffix tests use integers. B denotes the upper integer
of a dyadic input box, not the shortcut numerator.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb


def clock(q):
    """floor(log2(3)*q/(1-log2(3)/2)), for q>=1."""
    t = 0
    while 4**(t+1) <= 3**(2*q+t+1):
        t += 1
    assert 4**t <= 3**(2*q+t)
    assert 4**(t+1) > 3**(2*q+t+1)
    return t


def numerator(word):
    d = 0
    for j, bit in enumerate(word):
        d = d * 3**bit + (bit << j)
    return d


def run(x, length):
    assert x > 0
    letters = []
    for _ in range(length):
        bit = x % 2
        letters.append(bit)
        x = (3**bit*x + bit)//2
    return x, tuple(letters)


def good_suffixes(extra, L):
    """For every suffix, |log2(3)*(ones-u/2)| <= L."""
    ones = 0
    for u, bit in enumerate(reversed(extra), 1):
        ones += bit
        if 3**abs(2*ones-u) > 2**(2*L):
            return False
    return True


def family(prefix, length, k, suffix, B, L):
    """One exterior parity prescription and one grade in its free window."""
    assert 0 < k < length and B >= 0 and L >= 0
    m = len(prefix) + length + len(suffix)
    q = sum(prefix) + k + sum(suffix)
    t = clock(q)
    mod = 2**t
    B0 = B % mod
    Bprime = B + (2**149 + 19)*mod
    assert Bprime % mod == B0
    seen = set()
    counts = Counter()
    by_grade = defaultdict(set)
    # Check equivalence of the collision classes even on the exceptional set.
    to_full, to_lift = {}, {}
    to_reduced, from_lift = {}, {}

    for selected in combinations(range(length), k):
        free = tuple(int(j in selected) for j in range(length))
        word = prefix + free + suffix
        assert len(word) == m and sum(word) == q
        D = numerator(word)
        residue = -D*pow(3, -q, 2**m) % 2**m
        assert 0 < residue < 2**m and residue not in seen
        seen.add(residue)
        z, check = run(residue, m)
        assert check == word and 0 <= z < 3**q
        assert (z << m) == 3**q*residue + D

        mid = 3**q*B + z
        assert run((B << m) + residue, m) == (mid, word)
        y, extra = run(mid, t)
        r = sum(extra)
        correction = numerator(extra)
        assert mod*y == 3**r*mid + correction

        # Evaluate the reduced upper integer and a very large congruent lift
        # independently on the positive shortcut, including the first m dates.
        y0, path0 = run((B0 << m) + residue, m+t)
        yp, pathp = run((Bprime << m) + residue, m+t)
        assert path0 == word + extra == pathp
        assert y == y0 + 3**(q+r)*((B-B0)//mod)
        assert yp == y + 3**(q+r)*((Bprime-B)//mod)
        assert to_full.setdefault((r,y0), y) == y
        assert to_reduced.setdefault((r,y), y0) == y0
        assert to_lift.setdefault((r,y), yp) == yp
        assert from_lift.setdefault((r,yp), y) == y

        if not good_suffixes(extra, L):
            continue
        assert abs(2*r-t) <= 2*L
        offset = mod*y - 3**(q+r)*B
        assert offset == 3**r*z + correction
        # Correction <= (2+sqrt(3)) * 2^(t+L), by summing suffix multipliers.
        scale = 2**(t+L)
        assert (correction <= 2*scale or
                (correction-2*scale)**2 <= 3*scale**2)
        # The z contribution is strictly below (2/sqrt(3)) * 2^(t+L).
        assert 3*(3**r*z)**2 < 4*scale**2
        assert 0 <= offset < 5*scale
        counts[r,y] += 1
        by_grade[r].add(y)

    assert len(seen) == comb(length,k)
    assert len(by_grade) <= 2*L+1
    cap = 5*2**L
    for r, outputs in by_grade.items():
        assert max(outputs) - min(outputs) < cap
        assert len(outputs) <= cap
        number = sum(counts[r,y] for y in outputs)
        assert max(counts[r,y] for y in outputs)*cap >= number

    good = sum(counts.values())
    largest = max(counts.values(), default=0)
    bound = (2*L+1)*cap
    assert len(counts) <= bound
    assert largest*bound >= good
    pairs = sum(n*(n-1)//2 for n in counts.values())
    # Cauchy on class sizes also counts off-diagonal same-grade collisions.
    assert (2*pairs+good)*bound >= good**2
    return Counter(families=1, starts=len(seen), retained=good,
                   pairs=pairs, forced=int(good > bound),
                   very_large=int(B > 2**200))


def main():
    total = Counter()
    # Exhaust every exterior and every interior grade on each small placement.
    for m in (4, 6, 8):
        for length in range(2,m+1):
            for start in range(m-length+1):
                for exterior in product((0,1), repeat=m-length):
                    for k in range(1,length):
                        B = (0, 17, 2**257+12345)[(m+start+k)%3]
                        total.update(family(exterior[:start], length, k,
                                            exterior[start:], B, L=3))
    # Include larger windows so the crude universal output bound is itself
    # smaller than the retained population. Distinct inputs are essential.
    for B in (0, 2**307+2**51+98765):
        wide = family((), 16, 8, (), B, L=4)
        assert wide["forced"] and wide["pairs"]
        total.update(wide)
        total.update(family((1,0), 13, 6, (0,1,1), B, L=4))
    assert total["pairs"] > 0 and total["forced"] > 0 and total["very_large"] > 0
    print("OK: coalescence", dict(total))


if __name__ == "__main__":
    main()
