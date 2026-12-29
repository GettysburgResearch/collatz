"""Prescribed-clock inverse paths for the long waits in InverseUpper.md.

Usage: python3 -B inverse_cover.py /path/to/slots.bin
Run ../grid/replay.py on the binary first. Python 3.10+, standard library.
"""
from bisect import bisect_right
from functools import lru_cache
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('assertions must be enabled')

S = 1000 << 23
EDGE = [(20+i % 20) << (i//20) for i in range(201)]
UNITS = [i for i in range(243) if i % 3]
FULL = sum(1 << i for i in UNITS)
# A terminal run of h divisions changes target Y to 2**h Y.
OFFSETS = [[(8*((t << h) % 243), 1 << t) for t in UNITS] for h in range(17)]


def prefixes(x, depth):
    """Records (endpoint, 3**a, 2**b, a, b) from the given small input."""
    def rec(s, a, b):
        if b or x:
            yield s, 3**a, 1 << b, a, b
        if b < depth:
            for k in (s % 2 + 2, s % 2):
                if not x and not b and k == 0:
                    continue  # A prefix from 0 must start with digit two here.
                z = 3**k*(2*s+1)-1
                assert z % 4 == 0
                yield from rec(z//4, a+k, b+1)
    return sorted(rec(x, 0, 0), key=lambda t: t[-1])


def cover(table, x, zmin, zmax, rmin, rmax, depth):
    @lru_cache(maxsize=None)
    def mask(i, j, s, h):
        base = 8*243*(180*i+j)+s//8
        bit = 1 << (s % 8)
        return sum(m for n, m in OFFSETS[h] if table[base+n] & bit)

    count = max_a = max_b = max_prefix = 0
    # Split heuristic only. A failed box needs proof of both halves.
    g = (569 if not x else 1523)*(S//1000)

    def visit(l, u, a, b, pre, d=0):
        nonlocal count, max_a, max_b, max_prefix
        # The current rectangle is z in [l,u]/S and R in [a,b]/S.
        if x == 0 and (4*u < a or 1000*l > 1538*b):
            return  # disjoint from 1/4 <= z/R <= 1538/1000
        m, plist = 0, []
        for y, p, q, i, j in pre:
            # U in [lo,hi]/(q*S). For h terminal divisions, scaled
            # coordinate 320 V ranges from 160*2**h*lo/(b*p)
            # to 160*2**h*hi/(a*p).
            lo = 2*p*l-(2*y+1)*S*q
            hi = 2*p*u-(2*y+1)*S*q
            if hi*32 < q*S or lo >= 32*q*S:
                continue
            plist.append((y, p, q, i, j))
            a0 = bisect_right(EDGE, 640*lo//(q*S))-1
            a1 = bisect_right(EDGE, 640*hi//(q*S))-1
            if not 0 <= a0 <= a1 < 200 or a1-a0 > 5:
                continue
            for h in range(len(OFFSETS)):
                b0 = bisect_right(EDGE, (160*lo << h)//(b*p))-1
                if b0 < 0:
                    continue
                b1 = bisect_right(EDGE, (160*hi << h)//(a*p))-1
                if b1 >= 180:
                    break
                assert b0 <= b1
                if b1-b0 > 5:
                    continue
                good = FULL ^ m
                for ii in range(a0, a1+1):
                    for jj in range(b0, b1+1):
                        good &= mask(ii, jj, y % 64, h)
                        if not good:
                            break
                    if not good:
                        break
                if good:
                    m |= good
                    max_a, max_b = max(max_a, i), max(max_b, j+h)
                    max_prefix = max(max_prefix, j)
                    if m == FULL:
                        count += 1
                        return
        assert d < 40, ('uncovered', x, l, u, a, b, FULL ^ m)
        if (u-l)*a >= (b-a)*(l-g):
            mid = (l+u)//2
            assert l < mid < u
            visit(l, mid, a, b, plist, d+1)
            visit(mid, u, a, b, plist, d+1)
        else:
            mid = (a+b)//2
            assert a < mid < b
            visit(l, u, a, mid, plist, d+1)
            visit(l, u, mid, b, plist, d+1)

    visit(*(v*(S//1000) for v in (zmin, zmax, rmin, rmax)), prefixes(x, depth))
    assert max_a <= 16 and max_b <= 20 and max_prefix <= 14
    print('Input', x, 'boxes', count, 'max U, D and prefix slots',
          max_a, max_b, max_prefix)


if __name__ == '__main__':
    data = Path(sys.argv[1]).read_bytes()
    assert len(data) == 200*180*243*8
    cover(data, 1, 1530, 1800, 997, 1000, 10)
    cover(data, 0, 570, 1140, 370, 4560, 14)
    print('PASS')
