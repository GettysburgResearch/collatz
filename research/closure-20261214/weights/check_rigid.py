"""Exact finite consistency checks for RIGID.md."""
from collections import defaultdict


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def valuation(n, p):
    assert n > 0
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def best(y):
    q, roots = 0, {y}
    yield q, roots
    # Enumerate every ancestor, retaining the individual odd counts.
    row = {y: 0}
    while True:
        new = {2 * u: n for u, n in row.items()}
        new.update({(2 * u - 1) // 3: n + 1 for u, n in row.items()
                    if u % 3 == 2})
        row = new
        q = max(row.values())
        yield q, {v for v, n in row.items() if n == q}


def check_trees(depth):
    rows = defaultdict(int)
    for low in range(0, 1 << depth, 2):
        x = next(z for z in (low + (a << depth) for a in range(3))
                 if z % 3 == 2)
        orbit = [x]
        for _ in range(depth):
            orbit.append(T(orbit[-1]))
        par = [u % 2 for u in orbit[:-1]]
        zeros = [i for i, b in enumerate(par) if b == 0]
        if any(v - u < 3 for u, v in zip(zeros, zeros[1:])):
            continue
        rows["paths"] += 1
        g = best(orbit[-1])
        q = 0
        for i in reversed(range(depth + 1)):
            if i < depth:
                q += par[i]
            m, roots = next(g)
            rows["rows"] += 1
            assert m == q and orbit[i] in roots
            if i == depth or par[i] == 1:
                assert roots == {orbit[i]}
                continue
            u = orbit[i]
            assert roots <= {u, u + 1}
            if any(i < j < depth - 1 for j in zeros):
                assert roots == {u, u + 1}
                rows["forced_pairs"] += 1
    return dict(rows)


def check_map(N):
    def domain(u):
        return u % 3 == 1 and u % 4 == 3

    edges = {}
    for u in range(3, N + 1, 4):
        for d in (3, 5):
            z = T(2 * u + d)
            assert (z % 2, T(z) % 2) == ((0, 1) if d == 3 else (1, 0))
            assert T(T(z)) == T(T(u)) + d
        for d in (-1, 7):
            assert T(2 * u + d) % 4 == 0
        if not domain(u):
            continue
        L = valuation(u + 1, 2)
        v = (3 ** L * ((u + 1) >> L) - 1) // 2
        y = u
        for _ in range(L):
            assert y % 2
            y = T(y)
        assert y % 2 == 0 and T(y) == v
        assert L == valuation(2 * v + 1, 3) and 8 * v > 9 * u
        assert v % 3 == 1
        if domain(v):
            assert v not in edges
            edges[v] = u
    return len(edges)


if __name__ == "__main__":
    print("inverse trees", check_trees(14))
    print("retained edges", check_map(100000))

