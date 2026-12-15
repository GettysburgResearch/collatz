"""Exact finite checks for THREE_DATES.md. Run python -B three_dates.py."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache

from source import source
from ranks import parents


@lru_cache(None)
def row(t, y):
    if t == 0:
        return F(1, y)
    return sum(row(t-1, x) for x in parents(y))


def increments():
    for y in range(3, 35):
        sums = [sum(source(t, y, k) for k in range(t+1)) for t in range(13)]
        for t in range(1, 6):
            for r in range(1, 4):
                a = sum(sums[t+1:t+1+r])
                b = sum(sums[t+r+1:t+2*r+1])
                assert a == row(t+r, y)-row(t, y)
                assert b-a == row(t+2*r, y)-2*row(t+r, y)+row(t, y)


def visits(t, r, L):
    return Counter(j % L if L else j for j in range(t, t+r))


def blocks():
    for r in (1, 3, 12, 35, 73):
        for t in (4, 16, 240):
            for h in (0, 1, r//2, r, r+1, 23*r):
                for L in range(16):
                    a = visits(t, r, L)
                    b = visits(t+h, r, L)
                    diff = sum(abs(a[x]-b[x]) for x in a.keys() | b.keys())
                    common = sum((a & b).values())
                    assert common*2 + diff == 2*r
                    assert diff <= 2*h
                    if L:
                        assert diff <= L
                        assert sum(abs(a[x]-F(r, L)) for x in range(L)) <= L
                    else:
                        assert common == max(0, r-h)


if __name__ == "__main__":
    increments()
    blocks()
    print("Exact row increments, block overlaps and cycle checks passed.")

