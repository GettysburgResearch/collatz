"""Finite consistency checks and seeded diagnostic for GATE and BITBUDGET.

The seeded check uses rejection on the first n parities only. It does not
estimate the asymptotic density of a hypothetical failure.
"""
from collections import Counter
from math import comb, log2, sqrt, exp
from random import Random

GAMMA = log2(3)
RHO = 1-GAMMA/2
W = 12


def chunk(x):
    q = maximum = 0
    for i in range(1, W+1):
        q += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
        maximum = max(maximum, 2*q-i)
    return x, 3**q, q, maximum


TABLE = [chunk(x) for x in range(1 << W)]


def advance(x, n, b=0):
    """Stop immediately when a chunk would cross zero."""
    for _ in range(n//W):
        low, power, q, maximum = TABLE[x & ((1 << W)-1)]
        if b+maximum > 0:
            return None
        x = power*(x >> W) + low
        b += 2*q-W
    for _ in range(n % W):
        b += 2*(x % 2)-1
        if b > 0:
            return None
        x = (3*x+1)//2 if x % 2 else x//2
    return x, b


def direct(x, n):
    b = 0
    for _ in range(n):
        b += 2*(x % 2)-1
        if b > 0:
            return None
        x = (3*x+1)//2 if x % 2 else x//2
    return x, b


def exact():
    count = 0
    for n in range(1, 17):
        survivors = 0
        for x in range(1 << n, 2 << n):
            row = advance(x, n)
            assert row == direct(x, n)
            count += 1
            if row is None:
                continue
            survivors += 1
            y, b = row
            j = (n+b)//2
            assert 3**j*x <= y*(1 << n)
            guard = 10*(n+1)+2
            assert advance(y, guard-n, b) == direct(x, guard)
            end = advance(x, guard)
            if end:
                assert end[0] <= 2
                assert advance(x, guard*2) is not None
        assert survivors == comb(n, n//2)
    print("Exact octave launches", count)


def diagnostic(n, trials, rng):
    kept = Counter()
    for _ in range(trials):
        x = (1 << n) + rng.getrandbits(n)
        row = advance(x, n)
        if row is None:
            continue
        y, b = row
        kept["all"] += 1
        for shift in (-2, -1, 0):
            d = int((1-RHO)*n + shift*sqrt(n))
            assert d > 0
            # A one-event lower bound, not the full finite TV distance.
            kept[shift] += (y % (1 << d)) < (1 << (d-8))
        center = int(n/RHO)
        half = int(n**(2/3))
        for i, stop in enumerate((center-half, center, center+half, 10*(n+1)+2)):
            if advance(y, stop-n, b) is None:
                break
            kept["gate"+str(i)] += 1
    N = kept["all"]
    print("n", n, "draws", trials, "conditioned", N)
    print("  fraction surviving lower, center, upper, exact guard",
          *(f"{kept['gate'+str(i)]/N:.5f}" for i in range(4)))
    print("  residue test gap from uniform at -2,-1,0",
          *(f"{kept[x]/N-1/256:.5f}" for x in (-2, -1, 0)))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    exact()
    print("Asymptotic gate fraction if all succeed", f"{sqrt(RHO):.5f}")
    print("Predicted TV limits under survival",
          *(f"{exp(-2*x*x/GAMMA**2):.5f}" for x in (-2, -1, 0)))
    rng = Random(252121)
    for n in (256, 1024, 4096):
        diagnostic(n, 150000, rng)
