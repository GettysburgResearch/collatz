"""Exact finite checks for BridgeEnvelope.md, independent of Cone estimates."""

from collections import Counter, defaultdict
from itertools import accumulate
from math import comb


def compositions(total, n):
    if n == 1:
        yield (total,)
    else:
        for g in range(1, total-n+2):
            for suffix in compositions(total-g, n-1):
                yield (g,) + suffix


def trit(w):
    z, mod = 0, 3**len(w)
    for g in w[::-1]:
        z = ((3*z+1) * pow(2, -g, mod)) % mod
    return z


def balanced_counts(n, b, d):
    u = (b*n+d-1)//d
    counts = Counter(trit(w) for w in compositions(u, n)
                     if all(d*t >= b*i for i, t in enumerate(accumulate(w), 1)))
    assert n * sum(counts.values()) >= comb(u-1, n-1)
    return u, max(counts.values())


def recenter(n, b, d, m=2):
    target, bound = balanced_counts(n, b, d)
    groups = defaultdict(set)
    residues = {}
    for u in range(target, 2*n+1):
        for w in compositions(u, n):
            excess = [d*t-b*i for i, t in enumerate(accumulate(w), 1)]
            if min(excess) < 0 or min(excess[m-1:]) < excess[-1]:
                continue
            key = (u, w[:m], trit(w))
            t = sum(w[:m]) - excess[-1]//d
            new = (t-m+1,) + (1,)*(m-1) + w[m:]
            assert min(new) >= 1 and sum(new) == target
            assert all(d*x >= b*i for i, x in enumerate(accumulate(new), 1))
            assert new not in groups[key]
            groups[key].add(new)
            z = trit(new)
            assert residues.setdefault(key, z) == z
    assert max(map(len, groups.values()), default=0) <= bound
    return sum(map(len, groups.values())), len(groups), bound


def terminal_letters():
    for z in range(1, 82):
        if not z % 3:
            continue
        for cost in range(9, 101):
            assert any((z*(1 << g)-1) % 3 == 0
                       and ((((z << g)-1)//3 << (cost-g))-1) % 3 == 0
                       for g in range(2, 8))


if __name__ == "__main__":
    terminal_letters()
    for b, d in [(41, 25), (7, 4), (19, 10)]:
        data = [recenter(n, b, d) for n in range(3, 12 if b == 19 else 10)]
        print(f"beta={b}/{d}, recentered words, groups, last bound",
              sum(t[0] for t in data), sum(t[1] for t in data), data[-1][2])
