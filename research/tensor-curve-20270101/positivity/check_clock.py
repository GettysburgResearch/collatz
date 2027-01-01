"""Finite checks of Clock.md. Standard Python 3 with assertions enabled."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb

if not __debug__:
    raise SystemExit("Run without -O.")


def constants():
    floor = 2**26
    slope = F(793, 500)
    assert (3 * floor + 1)**500 < 2**793 * floor**500
    correction = F(1001, 1000)
    assert (1 + F(1, 3 * floor))**22 < correction
    counts = {(1, F(1)): 1}
    for i in range(2, 23):
        nxt = Counter()
        for (q, h), number in counts.items():
            for s in (q, q+1):
                nxt[s, min(h, F(3**s, 2**i))] += number
        counts = nxt
    assert sum(counts.values()) == 2**21
    first, second = (sum(n*h**r for (_, h), n in counts.items()) / 2**21
                     for r in (1, 2))
    assert first < F(158, 1000) and second < F(91, 1000)
    assert (2**21 * correction**2 * F(91, 1000*floor)
            + correction * F(158, 2000)) / 3 < F(28, 1000)
    assert F(3, 8) * (F(5, 3)-slope)-F(28, 1000) == F(9, 4000)


def clock(x, n):
    total = 0
    for _ in range(n):
        x = 3*x+1
        while x % 2 == 0:
            total += 1
            x //= 2
    return total


def compositions(n, s):
    if n == 0:
        return int(s == 0)
    return comb(s-1, n-1) if s >= n else 0


def transport(width=10):
    mass, corrected, signed = Counter(), Counter(), Counter()
    for n in range(width+1):
        for s in range(width+1):
            starts = [x for x in range(1, 2**(s+1), 2) if clock(x, n) == s]
            assert len(starts) == compositions(n, s)
            mass[n, s] = sum(F(1, x) for x in starts)
            corrected[n, s] = sum(F(3, 3*x+1) for x in starts)
            signed[n, s] = sum(F(x % 3 - 1, x) for x in starts)
    cases = 0
    for n in range(width):
        exact, comparison = 0, 0
        for u in range(width+1):
            border, inside, upper = 0, 0, 0
            for a in range(1, u+1):
                s = u-a
                cutoff = 2**(s+1)
                for y in range(1, 3*cutoff, 2):
                    if (2**a*y-1) % 3 or clock(y, n) != s:
                        continue
                    if y > cutoff:
                        border += F(3, 2**a*y)
                    else:
                        inside += F(3, 2**a*y)
                if a % 2:
                    upper += F(3, 2**(a+1)) * (mass[n, s]+signed[n, s])
            assert corrected[n+1, u] == border+inside
            assert border <= F(3*compositions(n+1, u), 2**u)
            exact += inside
            comparison += upper
            assert exact <= comparison  # all prefix tests
            cases += 1
    return cases


def loss(boundary):
    # Propagate the exact law of K from right to left. Collapse all
    # overshoots greater than or equal to k-a at the lower point a.
    law = {boundary[-1]: F(1)}
    total_loss = F(0)
    for a in reversed(boundary[:-1]):
        nxt = Counter()
        for k, probability in law.items():
            assert k > a
            for y in range(1, k-a, 2):
                nxt[k-y] += probability * F(3, 2**(y+1))
            nxt[a] += probability * F(1, 4**((k-a)//2))
            total_loss += probability * F(1, 4**((k-a+1)//2))
        assert sum(nxt.values()) == 1
        law = nxt
    assert total_loss >= F(3, 8) * (F(5, 3)*(len(boundary)-1)-boundary[-1])


if __name__ == "__main__":
    constants()
    cases = transport()
    paths = 0
    for n in range(1, 10):
        for gaps in product((1, 2, 3, 4), repeat=n):
            if sum(gaps) * 500 > 793*n:
                continue
            a = [0]
            for gap in gaps:
                a.append(a[-1]+gap)
            loss(a)
            paths += 1
    print(f"Constants passed, {cases} transport prefixes, {paths} clocks")
