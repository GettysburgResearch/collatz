"""Finite checks of the pre-1 record partition and its terminal coding."""
from collections import defaultdict
from math import inf, isqrt


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def prefix(x):
    values = [x]
    while x != 1:
        x = shortcut(x)
        values.append(x)
        assert len(values) < 10000
    return values


def scores(values):
    total = 0
    out = [0]
    for x in values[:-1]:
        total += 22 - 35 * (x % 2)
        out.append(total)
    return out


def terminal(x, t):
    for i in range(t):
        x = shortcut(x)
    return x


def short_return(y, horizon):
    z = y
    for i in range(1, horizon + 1):
        z = shortcut(z)
        if z == y:
            return i
    return inf


def check(L):
    codes = defaultdict(dict)
    roots = set()
    for x in range(1, 2**L + 1):
        before = prefix(x)[:-1] or [1]
        D = scores(before)
        s = D.index(max(D))
        root = before[s]
        roots.add(root)
        eligible = []
        for i, u in enumerate(before):
            if i > 0 and D[i] <= max(D[:i]):
                continue
            if max(scores(before[i:])) <= 0:
                eligible.append((i, u))
        assert eligible == [(s, root)]
        for t in (L, 4 * L, 6 * L, 12 * L):
            if t < s:
                continue
            y = terminal(x, t)
            p = short_return(y, isqrt(L))
            key = (root, p, s if p == inf else s % p)
            assert codes[t].setdefault(key, y) == y
    return len(roots)


if __name__ == "__main__":
    print("L, root counts", [(L, check(L)) for L in [4, 8, 10, 12]])
