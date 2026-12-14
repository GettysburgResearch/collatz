"""Finite tests of the record disintegration (6) in PEAKS.md."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


@lru_cache(None)
def record(u, t, k):
    """Return V_u(t,k) by extending the departure side of a strict path."""
    if k < 0 or k > t:
        return F(0)
    if t == 0:
        return F(1)
    if 22*t <= 35*k:
        return F(0)
    # Appending a predecessor to the left preserves every old suffix.
    # Recover its reciprocal at that predecessor by enumerating sources.
    return sum((F(u, x) for x in sources(u, t, k)), F(0))


@lru_cache(None)
def sources(u, t, k):
    if k < 0 or k > t:
        return ()
    if t == 0:
        return (u,)
    if 22*t <= 35*k:
        return ()
    return (tuple(2*x for x in sources(u, t-1, k)) +
            tuple((2*x-1)//3 for x in sources(u, t-1, k-1) if x % 3 == 2))


def inverse_sum(y, g):
    seen = set()
    weight = F()
    stack = [(y, 0, 0, 0)]
    while stack:
        u, j, q, peak = stack.pop()
        # peak is the maximum D of the nonempty prefixes, clipped below at 0.
        if peak > 13*(g-q) or q > g or j-q > g or 22*(2*g-j)<9*g:
            continue
        t, k = 2*g-j, g-q
        if not peak:
            weight += record(u, t, k)/u
            for x in sources(u, t, k):
                assert x not in seen
                seen.add(x)
        if j == 2*g:
            continue
        stack.append((2*u, j+1, q, 22+peak))
        if u % 3 == 2:
            stack.append(((2*u-1)//3, j+1, q+1, max(0, peak-13)))
    return seen, weight


def checked(g, limit=30):
    target = defaultdict(set)
    for x in range(1, (4**g * limit)//(3**g)+1):
        y, q = x, 0
        for _ in range(2*g):
            q += y & 1
            y = step(y)
        if 3 <= y <= limit and q == g:
            target[y].add(x)
    for y in range(3, limit+1):
        found, val = inverse_sum(y, g)
        assert found == target[y], (y, g, target[y]-found, found-target[y])
        assert val == sum((F(1, x) for x in found), F(0))
    return sum(map(len, target.values()))


if __name__ == "__main__":
    print(sum(checked(g) for g in range(1, 16)))
