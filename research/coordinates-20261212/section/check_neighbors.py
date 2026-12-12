"""Exact binary enumeration versus the oriented two-arm recursion.

Run with Python 3.10 or later. The printed lower bounds use a finite
average. No estimate on the uncomputed tail is assumed by the test.
"""
from collections import Counter
from fractions import Fraction


def orbit(n, k):
    odd = 0
    for _ in range(k):
        odd += n % 2
        n = (3*n+1)//2 if n % 2 else n//2
    return odd, n


def direct(k, d):
    records = Counter()
    for x in range(2**k):
        (a, u), (b, v) = sorted((orbit(x, k), orbit(x+d, k)))
        records[b-a, v-3**(b-a)*u] += 1
    return records


def lifts(s, off):
    if off % 2 == 0:
        yield s, off//2
        yield s, (3*off+1-3**s)//2
    elif s:
        yield s+1, (3*off+1)//2
        yield s-1, (off-3**(s-1))//2
    else:
        yield 1, (3*off+1)//2
        yield 1, (1-3*off)//2


def step(states):
    result = Counter()
    for state, count in states.items():
        for s, off in lifts(*state):
            # Sort ties by actual endpoint. Changing the sign at level
            # zero swaps the next odd-offset outcomes at that level.
            result[s, off if s else abs(off)] += count
    return result


def check(d, steps=24, verify=13):
    states = Counter({(0, d): 1})
    total = sq = births = jumps = 0
    for k in range(steps+1):
        if k <= verify:
            assert direct(k, d) == states
        assert sum(states.values()) == 2**k
        current = sum(s*c for (s, off), c in states.items())
        current_sq = sum(s*s*c for (s, off), c in states.items())
        assert current == 2*(total+births)
        assert current_sq == 2*(sq+jumps)
        total, sq = current, current_sq
        births = sum(c for (s, off), c in states.items() if not s and off % 2)
        jumps = sum(c for (s, off), c in states.items() if off % 2)
        if k < steps:
            states = step(states)
    return Fraction(total, 2**steps), Fraction(states[0, 0], 2**steps)


if __name__ == "__main__":
    for d in (0, 1, 2, 5, 8, 37):
        lower, absorbed = check(d)
        print(f"d={d:2}  E gap at 24={lower!s:18}  meeting by 24={absorbed}")
