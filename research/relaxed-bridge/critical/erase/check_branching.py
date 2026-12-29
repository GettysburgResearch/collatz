"""Finite interval and tree tests for Branching §§1–3,5."""
from collections import Counter
from fractions import Fraction


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def tree(y, depth, k):
    """Enumerate expected masses exactly, keeping discarded paths too."""
    layer = [((y,), 0, Fraction(1), False)]
    for _ in range(depth):
        new = []
        for path, score, weight, dropped in layer:
            v = path[0]
            candidates = [2*v]
            if v % 3 == 2:
                candidates.append((2*v-1)//3)
            for u in candidates:
                s = score + 11 - 20*(u % 2)
                if s <= 0:
                    continue
                assert u > 2 and step(u) == v
                new.append(((u,)+path, s, weight*Fraction(v, u),
                            dropped or max(path) > k*u))
        layer = new
    return layer


def check(y, depth, k):
    launches = set()
    counts = Counter()
    for path, score, weight, dropped in tree(y, depth, k):
        x = path[0]
        assert x not in launches and weight == Fraction(y, x)
        launches.add(x)
        d = top = last = gap = 0
        for i, z in enumerate(path[:-1], 1):
            d += 11 - 20*(z % 2)
            if d > top:
                gap = max(gap, i-last)
                last, top = i, d
        assert last == depth and top == score
        if dropped:
            assert 2**(2*gap) > k
        counts["record"] += 1
        counts["discarded"] += dropped

    direct = set()
    for j in range(depth+1):
        if 11*depth <= 20*j:
            break
        r = Fraction(2**depth, 3**j)
        lo = max(r*y/2**100, r*(y-100))
        hi = r*y
        for x in range(-(-lo.numerator//lo.denominator), int(hi)+1):
            z = x
            score = top = count = 0
            for _ in range(depth):
                top = max(top, score)
                count += z % 2
                score += 11 - 20*(z % 2)
                z = step(z)
            if z == y and score > top and count == j:
                direct.add(x)
    assert direct == launches
    return counts


if __name__ == "__main__":
    totals = Counter()
    for endpoint in (4, 5, 7, 9, 3**45+1, 3**45+2):
        for t in (7, 10):
            totals.update(check(endpoint, t, 2))
    assert totals["discarded"] > 0
    print(totals)
