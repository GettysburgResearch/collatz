"""Check the ceiling partition directly on exiting components."""
from collections import Counter, defaultdict
from fractions import Fraction

from check_exit import graph, step


def check_height(Y):
    owner = {}
    stop = {}
    cones = Counter()
    sizes = Counter()
    roots = defaultdict(list)
    for x in range(1, Y):
        y = x
        d, a, j = 0, 0, 0
        u, t = x, 0
        records = [x]
        while 1 < y < Y:
            d += 22 if y % 2 == 0 else -13
            y = step(y)
            j += 1
            assert j < Y   # no extra cycle in these finite checks
            if d > a:
                a, u, t = d, y, j
                records.append(y)
        owner[x] = y
        sizes[y] += 1
        if y == 1:
            continue
        assert len(records) == len(set(records))
        cones.update(records)
        stop[x] = u, t, a
        if t == 0:
            roots[y].append(x)
    assert sorted(sizes.values()) == sorted(graph(Y).values())
    charged = Counter()
    for x, (u, t, a) in stop.items():
        assert owner[x] == owner[u]
        assert stop[u] == (u, 0, 0)
        charged[u] += 1
        if x == u:
            assert x % 2
            if x % 3 == 0 and step(x) < Y:
                v, _, score = stop[step(x)]
                assert v % 3 and 0 <= score <= 13
        # Here every tested nonstandard component exits. Its entire
        # forward path is simple, so the bound improves to one.
        seen = set()
        while x < Y:
            key = stop[x][:2]
            assert key not in seen
            seen.add(key)
            x = step(x)
    for y, R in roots.items():
        assert sum(cones[u] for u in R) == sizes[y]
        assert all(charged[u] == cones[u] for u in R)
    ratios = [sum((Fraction(Y, u) for u in R), Fraction())/sizes[y]
              for y, R in roots.items()]
    return len(roots), sum(map(len, roots.values())), max(ratios, default=0)


if __name__ == '__main__':
    for Y in range(3, 257):
        check_height(Y)
    print('Y   exit components   roots   max Y/size times root reciprocal sum')
    for Y in (1024, 32768):
        k, r, h = check_height(Y)
        print(Y, k, r, float(h))
