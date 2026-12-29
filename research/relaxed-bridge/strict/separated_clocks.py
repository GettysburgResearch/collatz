"""Check the signed loop band needed in SeparatedTurns.md.

Run after replay_separated.py on the same binary. Python 3.10+.
"""
from bisect import bisect_right
from fractions import Fraction as F
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('assertions must be enabled')

EDGE = [(20+i % 20) << (i//20) for i in range(201)]


def hit(table, i, j, x, y, left):
    if not (0 <= i < 200 and 0 <= j < 180):
        return False
    x %= 64
    y %= 243
    assert y % 3
    row = y-y//3-1  # no right-hand guard
    n = 8*(((i*180+j)*2+left)*189+row)+x//8
    return table[n] >> (x % 8) & 1


def prefixes(s=-1, a=0, b=0, blocked=False):
    yield s, a, b, blocked
    if b < 5:
        for k in range(s % 2, 2 if blocked else 4, 2):
            z = 3**k*(2*s+1)-1
            assert z % 4 == 0
            yield from prefixes(z//4, a+k, b+1, k >= 2)


def cover(table):
    slope = F(219, 100)
    count = max_a = max_b = 0
    while slope <= 9:
        best, budget = slope, None
        for s, a, b, left in prefixes():
            p = F(3**a, 2**b)
            u = -2*p/slope-(2*s+1)
            i = bisect_right(EDGE, 640*u)-1
            if not 0 <= i < 200:
                continue
            for h in range(10):
                v = (1 << h)*(-slope*(2*s+1)/(2*p)-1)
                j = bisect_right(EDGE, 320*v)-1
                if not hit(table, i, j, s, -(1 << h), left):
                    continue
                # Both coordinates are strictly increasing in slope.
                end = 2*p*(1+F(EDGE[j+1], 320 << h))/(-2*s-1)
                den = EDGE[i+1]+640*(2*s+1)
                if den < 0:
                    end = min(end, -1280*p/den)
                assert end > slope
                if end > best:
                    best, budget = end, (a, b+h)
        assert best > slope, ('uncovered', slope)
        u, d = budget
        max_a, max_b = max(max_a, u), max(max_b, d)
        count += 1
        slope = best
    assert max_a <= 9 and max_b <= 11
    print('PASS. Intervals, maximum U and D removed', count, max_a, max_b)


if __name__ == '__main__':
    data = Path(sys.argv[1]).read_bytes()
    assert len(data) == 200*180*2*189*8
    cover(data)
