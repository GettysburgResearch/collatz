"""Finite trit-tree checks. The real inequalities are proved in Lean."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import log2


def growth(a, b, depth):
    """Construct the ordered three-child recursion and check its count."""
    if not a or not b:
        return 0
    if len(a) == len(b) == 1:
        return 1
    mod = 3**(depth+1)

    def partition(t):
        d = defaultdict(set)
        for x in t:
            d[x % mod].add(x)
        assert len(d) <= 2
        p = sorted(d.values(), key=len, reverse=True)
        return p + [set()]*(2-len(p))

    (x, y), (z, w) = partition(a), partition(b)
    if len(y)*len(z) > len(x)*len(w):
        x, y, z, w = z, w, x, y

    def residues(c, d):
        return {i*j % mod for i in c for j in d}

    first = residues(x, z)
    second = residues(x, w)
    last = w if not (residues(y, w) & first) else z
    third = residues(y, last)
    assert not (first & second or first & third or second & third)
    h = sum(growth(c, d, depth+1) for c, d in ((x, z), (x, w), (y, last)))
    assert h <= len({i*j for i in a for j in b})
    assert h + 1e-8 >= (len(a)*len(b))**(log2(3)/2)
    return h


def ordinary_trits():
    tests = 0
    for n in range(1, 7):
        # The normalized recurrence starts at one free 3-unit.
        for windings in product((1, 2), repeat=n):
            mod = 3**(n+1)
            s = {1, 2}
            for k in windings:
                s = {(3*y+c)*pow(2, -k, mod) % mod for y in s for c in (1, 2)}
            assert len(s) == 2**(n+1)
            growth({x for x in s if x % 3 == 1}, {x for x in s if x % 3 == 2}, 1)
            growth({x for x in s if x % 5 and x % 3 == 2}, {x for x in s if x % 11 < 4 and x % 3 == 2}, 1)
            tests += 2
    return tests


def calendar_check():
    m = Fraction(1)
    orbit = []
    for n in range(1, 1200):
        k = 2 if 3*m >= 4 else 1
        orbit.append((m, k))
        m *= Fraction(3, 2**k)
    tests = 0
    for h in (1, 2, 5, 20, 80, 160, 512):
        cells = defaultdict(set)
        for i in range(h, len(orbit)):
            u = orbit[i][0]*(1+i%2)
            assert 1 <= u < 4
            # Group by the integer part of the phase, then by all previous
            # winding sums. Each winding sum changes once per unit interval.
            start = 1 if u < 2 else 2
            phase = u/start
            shifts = tuple(orbit[j][1] for j in range(i-h, i))
            cells[(start, shifts)].add(phase)
        assert len(cells) <= 2*(h+1)
        for c in (1, 2):
            v = sorted((min(s), max(s)) for (a, _), s in cells.items() if a == c)
            assert all(x[1] < y[0] for x, y in zip(v, v[1:]))
        tests += 1
    return tests


if __name__ == "__main__":
    print("checked", ordinary_trits(), "tree counts and", calendar_check(), "calendar partitions")
