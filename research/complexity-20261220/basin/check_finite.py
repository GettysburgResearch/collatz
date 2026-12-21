"""Finite clock strips and entropy telescoping for FINITE.md."""
from collections import Counter
from math import log
from random import Random

from check_entrance import step

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def clock(x, X, M):
    # At the slope 22/35 all strict suffix multipliers are at most
    # exp(-.002*l), so their combined additive error is below 251.
    assert X <= x < 2*X and X > M >= 512
    path, odds, score = [x], [0], [0]
    while path[-1] > M:
        v = path[-1]
        path.append(step(v))
        odds.append(odds[-1]+v % 2)
        score.append(22*(len(path)-1)-35*odds[-1])
    t = score.index(max(score[:-1]))
    z, q = path[t], odds[t]
    j = len(path)-2-t
    assert all(score[i] < score[t] for i in range(t))
    assert all(score[i] <= score[t] for i in range(t, len(path)-1))
    assert path[-2] == 2*path[-1] and M < path[-2] <= 2*M
    assert X*3**q <= z*(1 << t) <= 4*X*3**q
    assert z*3**(odds[-2]-q) <= 2*M*(1 << j)
    assert (z-251)*(1 << t) <= x*3**q <= z*(1 << t)
    return j


def plog(p):
    return p*log(p) if p else 0.0


def labels(N, rng):
    # A finite descending map with deliberately planted terminal labels,
    # so that the disappearing-mass term in (6) is tested too.
    drop = {r: (None if r == 1 or r % 11 == 3 else rng.randrange(1, r))
            for r in range(1, N+1)}
    tag = {}
    for r in range(1, N+1):
        tag[r] = tag[drop[r]] if drop[r] else r
    row = Counter({r:rng.randrange(7) for r in range(1, N+1)})
    total = sum(row.values())
    final = Counter()
    for r, value in row.items():
        final[tag[r]] += value
    entropy, transfer = {}, {}
    for r in range(N, 0, -1):
        by_tag = Counter()
        for y, value in row.items():
            by_tag[tag[y]] -= plog(value/total)
        entropy[r] = by_tag
        a = row.pop(r)
        if drop[r]:
            b = row[drop[r]]
            row[drop[r]] += a
            transfer[r] = plog((a+b)/total)-plog(a/total)-plog(b/total)
        else:
            assert a == final[r]
            transfer[r] = 0.0
    A = Counter()
    for r in range(1, N+1):
        A[tag[r]] += transfer[r]
        for s in final:
            expected = A[s] - (plog(final[s]/total) if s <= r else 0.0)
            assert abs(entropy[r][s]-expected) < 1e-12
    return len(final)*N


if __name__ == "__main__":
    rng = Random(12021)
    j = [clock(rng.randrange(X, 2*X), X, M)
         for X in (1 << 14, 1 << 20, 1 << 40, 1 << 72)
         for M in (513, 1024, 6003) for _ in range(350)]
    assert max(j) >= 12
    print("Clock strips", len(j), "longest remaining segment", max(j))
    print("Per-label entropy identities", sum(labels(N, rng) for N in range(20, 151)))
