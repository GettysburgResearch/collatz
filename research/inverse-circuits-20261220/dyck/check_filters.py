"""Finite checks on the two suffix bounds, reversals, and killed-walk laws."""
from math import comb
from fractions import Fraction as F
from check_words import direct, step, residue


def baseline(m, a):
    return F(2*sum(d*d*comb(m, (m+d)//2) for d in range(a+1, m+1)
                   if (m+d) % 2 == 0), m*2**m)


def ballot(t, a):
    if abs(a) > t or (t+a) % 2:
        return 0
    return comb(t, (t+a)//2)


def check(t):
    i = (t-1)//4
    j = t-1-i
    pos = direct(t, 1)
    weights = [0, 0]
    pairs = [0, 0]
    hist = [[0]*(t+1) for _ in range(t+1)]
    for x in pos:
        y = x
        w = []
        d = [1]
        for _ in range(t):
            w.append(y % 2)
            y = step(y)
            d.append(d[-1]+1-2*w[-1])
        for m in range(1, t+1):
            hist[m][d[t-m]] += 1
        xx = residue([1-z for z in w[-2::-1]]+[1])
        assert xx in pos
        a, b = 4*d[i]**2 <= t, 4*d[j]**2 <= t
        for s, (u, v) in enumerate(((x, xx), (2**t-x, 2**t-xx))):
            weights[s] += F(a-b, u)
            if a and not b:
                pairs[s] += F(1, u)-F(1, v)
    assert weights == pairs
    for m in range(1, t+1):
        for d in range(1, t+1):
            left = ballot(t-m, d-1)-ballot(t-m, d+1)
            assert hist[m][d]*m == left*d*ballot(m, d)
    return len(pos)


if __name__ == "__main__":
    for m, a, lo in [(13, 1, 90), (1024, 66, 247)]:
        assert (18000*a)**2*1000 < ((1000-lo)*(m-a))**2*2718
        print(m, a, float(baseline(m, a)))
    assert baseline(1024, 66) < F(223, 1000)
    for t in range(3, 18, 2):
        print(t, check(t))
