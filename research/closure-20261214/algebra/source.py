"""Finite exact checks for SOURCE.md. Run python -B source.py."""
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict

from ranks import starts, strict, admissible


@lru_cache(None)
def grade(x, t):
    if not t:
        return 0
    return (x & 1) + grade((3*x+1)//2 if x & 1 else x//2, t-1)


@lru_cache(None)
def row(t, y, record=False):
    d = defaultdict(F)
    if t >= 0:
        for x in starts(y, t):
            if not record or strict(x, t):
                d[grade(x, t)] += F(1, x)
    return d


def source(t, y, k, record=False):
    first, prev = row(t, y, record), row(t-1, y, record)
    return first[k] - (prev[k] + prev[k-1])/2


def check_rows():
    horizon = 11
    tested = 0
    for y in range(3, 100):
        for t in range(1, horizon+1):
            by_rec = defaultdict(F)
            by_start = defaultdict(F)
            for x in starts(y, t-1):
                b = F(3*(x % 3 == 2), 2*x-1) - F(1, 2*x)
                by_start[grade(x, t-1)+1] += b
            for j in range(t+1):
                for u in starts(y, j):
                    if admissible(u, j):
                        for k in range(t-j+1):
                            by_rec[grade(u, j)+k] += source(t-j, u, k, True)
            for k in range(t+1):
                assert by_start[k] == by_rec[k] == source(t, y, k)
        _, s, q = max((F(3**k, 2**j), j, k)
                      for j in range(horizon+1)
                      for k, mass in row(j, y).items() if mass > 0)
        if s >= horizon:
            continue
        assert source(s+1, y, q+1) == -row(s, y)[q]/2
        for p in range(-s, horizon-s):
            for h in range(-horizon, horizon+1):
                if F(3)**h > F(2)**p:
                    assert source(s+1+p, y, q+1+h) == 0
                    tested += 1
    assert tested > 0
    return tested


def cycle_test(L, q):
    def rep(l, b):
        laps, rem = divmod(l, L)
        return rem, b+laps*q

    def place(t, g):
        l, b = g
        lap, y = divmod(t+l, L)
        return y, b+q*lap+min(y, q)

    source_data = {(l, b): (b+l)**2-7 for l in range(L) for b in range(-4, 5)}
    date = 2*L
    for p in range(-L, 2*L+1):
        a = {place(date, g): value for g, value in source_data.items()}
        b = {place(date+p, g): value for g, value in source_data.items()}
        for h in range(-L, L+1):
            direct = sum(v*b.get((y, k+h), 0) for (y, k), v in a.items())
            shift = sum(v*source_data.get(rep(l-p, j+h), 0)
                        for (l, j), v in source_data.items())
            assert direct == shift


if __name__ == "__main__":
    for length in range(3, 13):
        for odd in range(length//2+1, length):
            cycle_test(length, odd)
    print("Row, alignment and exact vanishing checks passed,", check_rows(), "lags.")

