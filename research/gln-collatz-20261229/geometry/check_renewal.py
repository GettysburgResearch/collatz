"""Small exact identities used by Average, Raw and Bands. Python 3.

These tests use arbitrary finite terminal sets and truncate the outgoing
gap list to complete adjacent pairs. No unknown failure set is sampled.
"""
from collections import defaultdict
from fractions import Fraction as F


def odd_step(x):
    q = 3*x+1
    a = (q & -q).bit_length()-1
    return q >> a, a


def totals(x, depth):
    B = [0]
    for _ in range(depth):
        x, gap = odd_step(x)
        B.append(B[-1]+gap)
    return B, x


def check_reindexing(depth, terminals, cutoff):
    assert cutoff % 2 == 0
    direct = defaultdict(F)
    split = defaultdict(F)
    for y in terminals:
        B, r = totals(y, depth)
        b = B[-1]
        H = F((1 << b)*r, 3**depth)
        for a in range(1, cutoff+1):
            split[b+a] += F(1, (1 << a)*y)
            if ((1 << a)*y-1) % 3:
                continue
            x = ((1 << a)*y-1)//3
            assert odd_step(x) == (y, a)
            C, s = totals(x, depth+1)
            assert s == r and C[-1] == b+a
            assert F((1 << C[-1])*s, 3**(depth+1)) == (1 << a)*H/3
            direct[C[-1]] += F(1, x)
            split[C[-1]] += F(1, x)-F(3, 3*x+1)
        for a in range(1, cutoff+1,2):
            for shift, residue in [(0, 2), (1, 1)]:
                d = F(int(y%3 == residue), y)-F(1, 3*y)
                split[b+a+shift] += F(3, 1 << a)*d/(1 << shift)
    assert all(direct[k] == split[k] for k in set(direct) | set(split))


def check_average(x, m):
    y, gap = odd_step(x)
    n = 1001*m
    B, _ = totals(x, n)
    C, _ = totals(y, n)
    W = F(sum(B[m+1:]), 1000*m)
    V = F(sum(C[m+1:]), 1000*m)
    assert W-V == gap-F(C[n]-C[m], 1000*m)
    assert abs((W-V)-F((500*W)//1-(500*V)//1, 500)) < F(1, 500)


if __name__ == '__main__':
    for depth in range(13):
        for cutoff in (2, 6, 12):
            check_reindexing(depth, range(1, 100, 2), cutoff)
    for x in range(1, 201, 2):
        for m in (1, 2):
            check_average(x, m)
    print("39 inverse clock sums and 200 moving averages pass exactly")
