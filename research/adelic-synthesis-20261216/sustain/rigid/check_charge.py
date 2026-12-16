"""Finite checks for CHARGE.md. No asymptotic theorem is tested here."""
from fractions import Fraction as F
from random import Random
from math import prod

rng = Random(734)


def greedy(rows, order):
    basis = {}
    chosen = []
    for i in order:
        v = list(map(F, rows[i]))
        for j, b in sorted(basis.items()):
            c = v[j]
            v = [x-c*y for x, y in zip(v, b)]
        if any(v):
            j = next(j for j, x in enumerate(v) if x)
            basis[j] = [x/v[j] for x in v]
            chosen.append(i)
    return sorted(chosen)


def check_matrix():
    r = rng.randrange(1, 10)
    d = rng.randrange(1, r+1)
    rows = []
    while len(rows) < r:
        row = [rng.randrange(-1, 2) for _ in range(d)]
        if any(row):
            rows.append(row)
    early = greedy(rows, range(r))
    late = greedy(rows, reversed(range(r)))
    differences = [[x-y for x, y in zip(rows[i], rows[i-1] if i else [0]*d)]
                   for i in early]
    assert len(greedy(differences, range(len(early)))) == len(early) == len(late)
    assert all(i <= j for i, j in zip(early, late))
    assert all(any(i <= k <= j for i, j in zip(early, late)) for k in range(r))
    t = [rng.randrange(10)]
    for _ in range(2*r):
        t.append(t[-1]+rng.randrange(1, 10))
    assert sum(t[2*j+1]-t[2*i] for i, j in zip(early, late)) >= sum(
        t[2*i+1]-t[2*i] for i in range(r))


def check_branch():
    x = [rng.randrange(1, 10**8)]
    g = [F(1)]
    u = []
    for i in range(120):
        b = x[-1] % 2
        u.append(b)
        g.append(g[-1]*F(3**b, 2))
        x.append((3**b*x[-1]+b)//2)
    points = sorted(rng.sample(range(len(x)), 12))
    previous, old, oldend = F(0), F(0), 0
    for start, end in zip(points[::2], points[1::2]):
        prefix = F(-rng.randrange(1, 15), rng.randrange(1, 10))
        suffix = prefix
        for b in u[start:end]:
            suffix = (3**b*suffix+b)/2
        record = (x[start]-prefix)/g[start]
        assert record == (x[end]-suffix)/g[end] and record
        bound = (x[0] + abs(previous) + abs(prefix) + start-oldend)
        assert abs(record-old) <= bound / min(g[oldend:start+1])
        assert (record * suffix.denominator * 3**sum(u[:end])).denominator == 1
        assert (record * suffix.denominator * 3**sum(u[:end])).numerator % 2**end == 0
        assert (record * prefix.denominator * 3**sum(u[:start])).denominator == 1
        previous, old, oldend = suffix, record, end


if __name__ == '__main__':
    for _ in range(500):
        check_matrix()
        check_branch()
    print('Checked 500 systems and 3,000 affine interval comparisons.')
