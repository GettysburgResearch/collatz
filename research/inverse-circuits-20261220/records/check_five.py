"""Exact integer checks for Five, Window and First. Run with Python 3.10+."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb, isqrt

from check_flux import crossing, step


def qtime(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = step(x)
    return q, x


def inverse_words(t, q):
    modulus = 2**t
    inverse = [pow(3, -j, modulus) for j in range(1, q+1)]
    for positions in combinations(range(t), q):
        residue = -sum(v << i for i, v in zip(positions, inverse)) % modulus
        yield positions, residue


def check_cutoff():
    b = 0
    for z in range(1, 65):
        x, t = z, 0
        while x != 1:
            assert t < 10000
            t += 1
            x = step(x)
        b = max(b, t)
    assert step(41) <= 64 < step(43)
    assert (3*43+1)**5 < 2**8*43**5
    print("max time to 1 through 64", b)


def compare_words(m):
    t, q = 5*m, 3*m
    starts = set()
    for pos, x in inverse_words(t, q):
        assert 0 < x < 2**t
        z = x
        true = []
        for i in range(t):
            if z & 1:
                true.append(i)
            z = step(z)
        assert tuple(true) == pos
        starts.add(x)
    assert len(starts) == comb(t, q)
    assert starts == {x for x in range(1, 2**t) if qtime(x, t)[0] == q}
    # An integer lower sum, with rigorous absolute error < len(starts)/2^64.
    lower = sum(2**64//z for z in starts)
    print("m", m, "words", len(starts), "minimum", min(starts),
          "floor sum", lower, "W about", f"{lower/2**64:.8f}")


def check_first():
    for t in range(2, 13):
        by_grade = Counter()
        for z in range(3, 2**t+1):
            x = z
            j = 0
            for i in range(1, t+1):
                j += x & 1
                x = step(x)
                if x == 1:
                    if i == t:
                        by_grade[j] += Fraction(1, z)
                    break
        for j in range(t-1):
            rhs = Fraction()
            for pos in combinations(range(t-2), j):
                d = sum(2**i * 3**(j-1-r) for r, i in enumerate(pos))
                if (2**t-d) % 3**j == 0:
                    assert d < 2**t
                    rhs += Fraction(3**j, 2**t-d)
            assert rhs == by_grade[j]


def floor_size(k):
    # floor of (4/3)^(k/2) for k>=0
    return isqrt(4**k//3**k)


def check_window(n):
    # Independent direct simulation on the small physical range.
    total = 0
    lower = 0
    for m in range((n+4)//5, 3*n+1):
        low = floor_size(5*m-2*n) if 5*m >= 2*n else 0
        high = floor_size(5*m-n)
        for x in range(low+1, high+1):
            assert x < 2**(5*m)
            if qtime(x, 5*m)[0] == 3*m:
                total += 1
                lower += 2**64//x
    print("N", n, "window count", total, "floor sum", lower,
          "D about", f"{lower/(2*n*2**64):.8f}")


def check_factor():
    for x in range(65, 4097):
        y, j = x, 0
        while True:
            nxt = crossing(y, 5, 8, 10000)
            assert nxt is not None
            a, z = nxt
            if z <= 64:
                break
            assert z < y
            y, j = z, j+a
        q, z = qtime(x, j)
        assert z == y
        for m in range(max(1, (j+4)//5), max(1, (j+4)//5)+6):
            s = 5*m-j
            r2 = 2*qtime(y, s)[0]-s
            assert 2*q-j+r2 == 2*qtime(x, 5*m)[0]-5*m
            assert (qtime(x, 5*m)[0] == 3*m) == (2*q-j == m-r2)


if __name__ == "__main__":
    check_cutoff()
    check_first()
    check_factor()
    for m in range(1, 5):
        compare_words(m)
    for n in range(1, 7):
        check_window(n)
