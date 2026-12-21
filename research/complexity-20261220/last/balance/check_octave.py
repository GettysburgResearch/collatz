"""Exact finite checks for OCTAVE.md. No analytic estimates are inferred."""

from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, floor

UP, DOWN = F(2), F(2, 3)  # exponentials of the walk increments


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def positive_height_law(n):
    """Unnormalized strict ladder kernel, with time left visible."""
    pending = {F(1): F(1)}
    before = [pending]
    hits = [{}]
    for _ in range(n):
        new, step_hits = defaultdict(F), defaultdict(F)
        for height, mass in pending.items():
            for jump in (UP, DOWN):
                end = height * jump
                (step_hits if end > 1 else new)[end] += mass/2
        pending = new
        before.append(pending)
        hits.append(step_hits)
        assert sum(new.values()) + sum(step_hits.values()) == sum(before[-2].values())
    return before, hits


def walk(n):
    return {F(2**n, 3**j): F(comb(n, j), 2**n) for j in range(n + 1)}


def check_walk(n):
    before, hits = positive_height_law(n)
    # U at exact time t equals the last completed ladder epoch followed
    # by a possibly empty walk that never rose above that epoch.
    epoch = [{F(1): F(1)}]
    for t in range(1, n+1):
        new = defaultdict(F)
        for k in range(1, t+1):
            for a, mass in hits[k].items():
                for b, p in epoch[t-k].items():
                    new[a*b] += mass*p
        epoch.append(new)
    for t in range(n+1):
        law = defaultdict(F)
        for i in range(t+1):
            for a, mass in epoch[i].items():
                for b, p in before[t-i].items():
                    law[a*b] += mass*p
        assert law == walk(t)

    # The truncated renewal product brackets v precisely on paths
    # whose running maximum has exceeded v by date n.
    thresholds = {F(1), F(9, 8), F(3, 2), F(2), F(7), F(33, 2)}
    thresholds.update(a for row in hits for a in row)
    for v in thresholds:
        bracket = F()
        for t in range(n):
            for a, mass in epoch[t].items():
                for row in hits[1:n-t+1]:
                    bracket += mass * sum(p for h, p in row.items() if a <= v < a*h)
        pending = {F(1): F(1)}
        for _ in range(n):
            new = defaultdict(F)
            for a, mass in pending.items():
                for h in (UP, DOWN):
                    if a*h <= v:
                        new[a*h] += mass/2
            pending = new
        assert bracket == 1 - sum(pending.values())
    return len(thresholds)


def strict_rows(y, n):
    # Test slope 11/20. A record is equivalent to positive score
    # on every nonempty suffix, checked during inverse extension.
    rows = [{(y, 0)}]
    for t in range(1, n+1):
        new = set()
        for z, j in rows[-1]:
            new.add((2*z, j))
            if z % 3 == 2 and 11*t > 20*(j+1):
                new.add(((2*z-1)//3, j+1))
        rows.append(new)
    return rows


def check_row_unrolling(n):
    _, hits = positive_height_law(n)

    @lru_cache(maxsize=None)
    def kernel(ratio):
        if ratio < 1 or ratio >= 2:
            return F()
        return sum(p for row in hits for h, p in row.items() if h > ratio)

    @lru_cache(maxsize=None)
    def potential(m, ratio):
        if m < 0:
            return F()
        return kernel(ratio) + (potential(m-1, ratio/UP) + potential(m-1, ratio/DOWN))/2

    checks = 0
    for y in (3, 4, 5, 10, 17, 27, 41, 81, 97):
        rows = strict_rows(y, n)
        for X in (y-1, y, 2*y, 5*y, 11*y, 25*y):
            direct, rhs = F(), F()
            for i, row in enumerate(rows):
                for x, j in row:
                    ratio = F(X, x)
                    direct += F(y, x)*kernel(ratio)
                    rhs += F(y, x)*potential(n-i, ratio)
                if i:
                    for x, j in rows[i-1]:
                        for step in (UP, DOWN):
                            rhs -= F(y, 2*x)*potential(n-i, F(X, x)/step)
            assert direct == rhs
            checks += 1
    return checks


def last_record(x):
    assert x > 2
    score = record = date = 0
    end = x
    for t in range(1, 10000):
        score += -9 if x % 2 else 11
        x = shortcut(x)
        if score > record:
            if x <= 2:
                return end, date, record
            end, date, record = x, t, score
    raise AssertionError("record cutoff")


def check_nonunit(N):
    checks = 0
    for y in range(6, N, 3):
        if last_record(y)[1]:
            continue
        assert y % 2
        u, t, score = last_record(shortcut(y))
        assert u % 3 and 0 <= score <= 9
        v = shortcut(y)
        for j in range(t):
            assert score > 0
            score -= -9 if v % 2 else 11
            v = shortcut(v)
        assert v == u and score == 0
        checks += 1
    return checks


def check_progressions():
    X = 2048
    checks = 0
    for k in range(6):
        for a in range(3):
            m = 2**k * 3**a
            for b in range(m):
                z, q = b, 0
                for _ in range(k):
                    q += z % 2
                    z = shortcut(z)
                slope = F(3**q, 2**k)
                shift = z - slope*b
                assert m*slope == 3**(a+q)
                assert 0 <= shift <= F(3, 2)**k
                first = X//2 + 1 + (b-X//2-1) % m
                images = []
                for x in range(first, X+1, m):
                    u = x
                    for _ in range(k):
                        u = shortcut(u)
                    assert u == slope*x + shift
                    images.append(u)
                step = 3**(a+q)
                lo = floor(slope*(X//2) + shift) + 1
                hi = floor(slope*X + shift)
                assert images == list(range(lo + (z-lo) % step, hi+1, step))
                checks += 1
    return checks


if __name__ == "__main__":
    print("ladder thresholds", check_walk(20))
    print("strict row tests", check_row_unrolling(12))
    print("nonunit terminals", check_nonunit(20000))
    print("progressions", check_progressions())

