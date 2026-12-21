"""Integer and rational checks for the exact middle-count test."""
from collections import Counter
from fractions import Fraction as F
from math import ceil


def T(x):
    return (3**(x % 2)*x+x % 2)//2


def trace(x, t):
    q = 0
    for _ in range(t):
        q += x % 2
        x = T(x)
    return x, q


def check_bin():
    tested = 0
    for m in range(1, 44):
        lo = ceil(F(21*4**m, 10*3**m))
        hi = ceil(F(23*4**m, 10*3**m))
        for x in range(lo, hi):
            assert 21*4**m <= 10*x*3**m < 23*4**m
            y, q = trace(x, 2*m)
            if q == m:
                assert y > 2 and any(trace(y, i)[0] == y for i in range(1, 2*m))
                raise AssertionError(("cycle witness", x, m, y))
            tested += 1
    return tested


def check_rows():
    tested = 0
    for v in (4, 5, 10, 16, 22, 12292):
        old = {v: 0}
        for t in range(16):
            new, difference = {}, Counter()
            for x, j in old.items():
                assert trace(x, t) == (v, j)
                assert 2**t*(v-10) <= 3**j*x <= 2**t*v
                y, a = x, j
                for s in range(t, 0, -1):
                    assert 11*s > 20*a
                    y, a = T(y), a-y % 2
                assert y == v and a == 0
                new[2*x] = j
                eligible = x % 3 == 2 and 11*t-20*j > 9
                difference[j+1] += (3*int(eligible)-1)*3**j
                if eligible:
                    new[(2*x-1)//3] = j+1
                tested += 1
            A, B = Counter(old.values()), Counter(new.values())
            for j in range(t+2):
                assert 3**j*(B[j]-A[j])-(3**(j-1)*A[j-1] if j else 0) == difference[j]
            old = new
    return tested


def check_exit():
    # Use true finite paths, cutting just before any repeat. A repeated
    # cycle may have the same even entrance at different suffix lengths.
    tested = 0
    for x in (27, 871, 6171, 77031, 837799, 2**27-1):
        a = [x]
        while a[-1] != 1:
            a.append(T(a[-1]))
        assert len(set(a)) == len(a)
        for end in range(1, len(a), 9):
            b = F(a[end])
            off = set()
            for i in range(end-1, -1, -1):
                if a[i] % 2 == 0:
                    continue
                v = 3*a[i]+1
                l = end-i
                y, q = trace(v, l)
                assert y == a[end] and q == sum(s % 2 for s in a[i+1:end])
                assert F(3**q*v, 2**l) == b
                assert v not in off
                off.add(v)
                b *= F(v-1, v)
                tested += 1
    # The known cycle exhibits reuse of the single even branch v=4.
    for i in range(90):
        y, q = trace(4, 2*i+2)
        assert y == 1 and F(4*3**q, 2**(2*i+2)) == F(3, 4)**i
    # Check (4) via the relative jump sizes in an abstract partition.
    # This is a mesh calculation only. No new Collatz cycle is simulated.
    assert F(225, 100)*F(11999, 12000) > F(224, 100)
    assert (F(224, 100)-F(215, 100))/F(225, 100) > F(1, 30)
    assert F(215, 100)*F(11990, 12000) > F(21, 10)
    assert 3**11 * 20**20 < 38**20
    return tested


def check_pairs():
    # Exact (s,q) strip for a unit ratio octave, verified by rational
    # comparisons. The known cycle has P=2, a=1 and 3*(P-gamma*a)>1.
    tested = 0
    assert 4**3 > 2*3**3
    for v in range(1, 61):
        for j in range(5, 41, 3):
            N = 2**(2+j//3)
            t = 68
            hits = Counter()
            for s in range(1, 35):
                y, a = trace(v, t-s)
                q = j-a
                if 0 <= q <= s and 3**q*N <= 2**s*v < 2*3**q*N:
                    hits[y] += 1
            assert all(c <= (3 if y in (1, 2) else 1) for y, c in hits.items())
            tested += sum(hits.values())
    assert tested > 0
    return tested


if __name__ == "__main__":
    print("Interval launches", check_bin())
    print("Inverse paths", check_rows())
    print("Replacement suffixes", check_exit())
    print("Admissible clock pairs", check_pairs())
