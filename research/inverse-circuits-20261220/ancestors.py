"""Smallest k distinct ancestors through a deadline. Python 3.10+, no packages.

Each candidate is tested by direct iteration here. The proof in ANCESTORS.md
allows one nonadaptive batch of bounded first-descent queries instead.
"""
from functools import cache


def T(x):
    return (3*x+1)//2 if x & 1 else x//2


@cache
def lower(d):
    if d < 0:
        return 0
    if d < 6:
        return 1 if d < 4 else 2
    return lower(d-4)+2*lower(d-6)


def rank_limit(k):
    # Use the sharper integer recurrence in the implementation.
    d = 0
    while lower(d+1) <= k:
        d += 1
    assert 2**(d+1) <= 16*k**4
    return 2**(d+1)


def candidates(v,t,k):
    """Yield a superset of odd cores. No trajectory is used to generate it."""
    assert v >= 1 and t >= 0 and k >= 1
    yield v
    # An ancestor among the first k takes at most k-1 initial halvings
    # before its first odd departure, or before hitting the target.
    limit = rank_limit(k)
    bound = min(t*limit, t + (k-1)*limit)
    # The auxiliary bound with k-1 uses a first hit, hence distinctness.
    for x in range(1,bound+1,2):
        yield x
    for i in range(1,t+1):
        p = 1
        for _ in range(1,i+1):
            p *= 3
            top = (v << i)//p
            for u in range(max(1,top-bound) | 1,top+1,2):
                yield u


def small(v,t,k):
    """Return at most k sorted pairs (launch, first hit time)."""
    hits = {}
    for u in set(candidates(v,t,k)):
        x = u
        for i in range(t+1):
            if x == v:
                for j in range(min(k,t-i+1)):
                    key = u << j
                    hits[key] = min(i+j,hits.get(key,t+1))
                break
            x = T(x)
    return sorted(hits.items())[:k]


def exact(v):
    """All positive one-step predecessors."""
    yield 2*v
    if v%3 == 2:
        yield (2*v-1)//3


def reverse(v,t):
    seen = {v:0}
    present = {v}
    for i in range(1,t+1):
        present = {x for y in present for x in exact(y)}
        for x in present:
            seen.setdefault(x,i)
        if v%3:
            assert len(present) >= lower(i)
    return sorted(seen.items())


def main():
    if not __debug__:
        raise SystemExit("Enable assertions.")
    tests = 0
    for v in [*range(1,100),218,709,2**70-1,2**80+5,3**70,3**77+2]:
        for t in (0,1,2,5,9,14,20):
            want = reverse(v,t)
            for k in (1,2,3,5):
                assert small(v,t,k)==want[:k],(v,t,k)
                tests += 1
    print("Ranked ancestor lists and first dates checked:",tests)
    print("Exact-depth lower bound at 40, 80, 120:",*[lower(t) for t in (40,80,120)])
    for v in (1,5,19,709,5*2**100,3**60):
        print("v =",v,"through 30:", small(v,30,4))


if __name__ == "__main__":
    main()
