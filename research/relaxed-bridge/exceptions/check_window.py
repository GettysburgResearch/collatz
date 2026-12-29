"""Exact finite replays for Window.md. Run with python -B check_window.py."""
from collections import defaultdict
from functools import lru_cache
from itertools import product


def step(x):
    return (3*x + 1)//2 if x % 2 else x//2


@lru_cache(maxsize=4096)
def raw(x, n, h, k):
    """Raw paths ending at their n-th division, ordered by divisions."""
    if not n:
        return frozenset({(x, 0)})
    out = set()
    if not x % 2:
        out.update(raw(x//2, n-1, max(h-1, 0), k))
    fee = int(not x % 2)
    if not fee or (h and k):
        out.update((y, p+1) for y, p in raw(3*x+1, n, h, k-fee))
    return frozenset(out)


def packed(x, n, h, k):
    """Equation (1), retaining minimum cost for each grade and state."""
    states = {(x, 0): 0}
    for t in range(n):
        following = {}
        for (s, p), cost in states.items():
            e = s % 2
            y = step(s)
            for j in range((k-cost if t < h else 0)+1):
                key = (y, p+e+2*j)
                following[key] = min(following.get(key, k+1), cost+j)
                y = 9*y + 2
        states = following
    return frozenset(states)


def row(n, h, k):
    count = 0
    maximum = 0
    for x in range(2**n, 2**(n+1)):
        out = packed(x, n, h, k)
        assert out == raw(x, n, h, k)
        lift = frozenset((y+3**p, p) for y, p in out)
        assert lift == raw(x+2**n, n, h, k)
        assert all(2**n*y >= 3**p*x for y, p in out)
        count += int(len(out) > 1)
        maximum = max(maximum, len(out))
    raw.cache_clear()
    return count, maximum


def check_steering(u):
    """Keep the first trial which attains gap three, or the original."""
    stopped = defaultdict(list)
    advantage = 0
    for x in range(2**u, 2**(u+1)):
        q = 0
        p = y = None
        base = x
        stopped_at = None
        for t in range(1, u+1):
            q += base % 2
            base = step(base)
            if y is None:
                y, p = 9*base+2, q+2
            else:
                p += y % 2
                y = step(y)
            if stopped_at is None:
                if p == q:
                    y = p = None
                elif p - q == 3:
                    stopped_at = t
        if stopped_at is not None:
            stopped[stopped_at].append(p-q)
            assert (y, p) in packed(x, u, u, 1)
            advantage += p-q
    for values in stopped.values():
        assert sum(values) == 3*len(values)
    return advantage


if __name__ == "__main__":
    for n in range(1, 8):
        for h, k in product(range(1, n+1), range(4)):
            count, maximum = row(n, h, k)
            if not k:
                assert count == 0 and maximum == 1
            if 2*k > n-h:
                assert count == 2**n
        gain = check_steering(n)
        print(f"n={n} all windows through K=3 passed, total trial gain {gain}")
    for n, h, k in [(8, 2, 1), (9, 2, 1), (10, 2, 1), (9, 4, 2),
                    (8, 3, 3), (9, 1, 4), (9, 9, 1)]:
        count, maximum = row(n, h, k)
        print(f"n={n} h={h} K={k} unmerged {count}/{2**n}, max labels {maximum}")

