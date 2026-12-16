"""Finite checks of the forest identities. No test of the Vojta input."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod


def ordp(value, p):
    assert value
    if isinstance(value, Q):
        return ordp(value.numerator, p) - ordp(value.denominator, p)
    k = 0
    while value % p == 0:
        value //= p
        k += 1
    return k


def prime_divisors(n):
    d = 2
    while d * d <= n:
        if n % d == 0:
            yield d
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        yield n


def allowed(edge_list):
    # Contract the two roots into one vertex. A spanning tree in this
    # multigraph lifts to exactly one forest rooted at the two roots.
    comp = {i: i for i in range(-1, 8)}
    comp[-1] = 0
    for i, j in edge_list:
        u, v = comp[i], comp[j]
        if u == v:
            return False
        comp = {a: (u if b == v else b) for a, b in comp.items()}
    return True


def det(matrix):
    if len(matrix) == 1:
        return matrix[0][0]
    return sum((-1) ** i * m * det([row[:i] + row[i + 1:]
                                      for row in matrix[1:]])
               for i, m in enumerate(matrix[0]))


def orbit(start):
    x = [start]
    t = [0]
    for _ in range(7):
        a = ordp(3 * x[-1] + 1, 2)
        x.append((3 * x[-1] + 1) >> a)
        t.append(t[-1] + a)
    z = {i: Q((1 << t[i]) * x[i], 3**i) for i in range(8)}
    z[-1] = Q(0)
    return x, t, z


def check(dates, starts):
    r = len(dates)
    edges = [(i, j) for j in dates for i in [-1, 0, *dates] if i < j]
    forests = [f for f in combinations(edges, r) if allowed(f)]
    for forest in forests:
        rows = [[int(k == j) - int(k == i) for k in dates] for i, j in forest]
        assert abs(det(rows)) == 1

    tests = 0
    for start in starts:
        x, t, z = orbit(start)
        labels = {(i, j): x[j] if i < 0 else
                  sum(3**(j-k-1) * 2**(t[k]-t[i]) for k in range(i, j))
                  for i, j in edges}
        for (i, j), value in labels.items():
            assert value > 0 and value % 2 and value % 3
            assert z[j] - z[i] == Q(value << (0 if i < 0 else t[i]), 3**j) * (
                2**t[j] if i < 0 else 1)
        for p in set().union(*(set(prime_divisors(v)) for v in labels.values())):
            w = {e: ordp(v, p) for e, v in labels.items()}
            assert all(w[i, j] == ordp(z[j] - z[i], p) for i, j in edges)
            best = max(sum(w[e] for e in f) for f in forests)
            assert best >= 1
            if best == 1 and start % p:
                assert sum(w.values()) == 1
            if best >= 2:
                assert sum(w.values()) <= 2 * len(edges) * (best - 1)
            tests += 1

        # Compare the path and two coordinate stars in multiplicative form.
        arch = 1 / z[dates[0]]
        correction = Q(1)
        for i, j in zip(dates, dates[1:]):
            arch /= z[j] - z[i]
            correction *= z[j] / (z[j] - z[i])
            if x[i] == min(x[i:j]):
                assert x[i] * (z[j] - z[i]) / z[j] <= Q(j - i, 3)
        finite = prod(Q(2**t[i], 3**i) for i in dates)
        assert arch * finite == correction / prod(x[i] for i in dates)
    return len(forests), tests


if __name__ == '__main__':
    counts = [check(d, range(1, 256, 2)) for d in
              ((1,), (1, 2), (2, 4), (2, 7), (1, 4, 6), (1, 2, 4, 7))]
    print('rooted forest counts and prime tests', counts)
