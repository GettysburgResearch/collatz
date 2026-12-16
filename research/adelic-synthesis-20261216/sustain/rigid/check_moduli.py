"""Finite checks for MODULI.md. Run with Python 3, without -O."""
from fractions import Fraction
from itertools import combinations
from math import floor, gcd, lcm, log, prod, sqrt


def walk(start, n):
    x, e = [start], []
    for _ in range(n):
        t = 3*x[-1]+1
        e.append((t & -t).bit_length()-1)
        x.append(t >> e[-1])
    return x, e


def check_modulus(x, m):
    assert prod(gcd(y, m) for y in x) <= m*prod(gcd(u, v) for u,v in combinations(x, 2))


def check_neighborhood(x, e, a):
    h = list(map(log, x))
    charges = [0.0]*len(e)
    exits = 0
    count = 0
    for i, y in enumerate(x):
        if y == 1:
            continue
        d = floor(a*sqrt(h[i]))
        nearby = range(max(0,i-d), min(len(x), i+d+1))
        included = [k for k in range(max(0,i-d), min(len(e), i+d+1))
                    if any(h[i]/2 <= h[j] <= 2*h[i] for j in (k,k+1))]
        q = sum(e[k] for k in included)
        g = gcd(y,prod(x[t] for t in nearby if t != i))
        assert g <= 3**(2*d*q)
        if any(not h[i]/2 <= h[t] <= 2*h[i] for t in nearby):
            assert h[i] <= 2*q*log(2)+1e-10
            exits += 1
        for k in included:
            charges[k] += d/h[i]
        count += 1
    assert max(charges) <= 12*a*a+1e-10
    return count, exits


def check_interpolation(x, e):
    h, offsets = Fraction(1), [Fraction(0)]
    for i, t in enumerate(e):
        offsets.append(offsets[-1]+h/3)
        h *= Fraction(2**t, 3)
        assert h*x[i+1] == x[0]+offsets[-1]
    weights = [1/prod(b-c for c in offsets if c!=b) for b in offsets]
    big = lcm(*(w.denominator for w in weights))
    coeff = list(map(int,(big*w for w in weights)))
    for k in range(len(x)):
        assert sum(c*b**k for c,b in zip(coeff, offsets)) == (big if k == len(e) else 0)


if __name__ == "__main__":
    visits, exits, words, comparisons = 0, 0, 0, 0
    for y in range(3, 801, 2):
        x, e = walk(y, 40)
        for m in (1, 2*3*5*7, 5**3*7**2*11**2, x[5]*x[9]):
            check_modulus(x[:15], m)
            comparisons += 1
        for a in (0.5, 1.0, 3.0):
            n, r = check_neighborhood(x, e, a)
            visits += n
            exits += r
        for t in range(1, 6):
            check_interpolation(x[:t+1], e[:t])
            words += 1
    print("PASS", visits, "neighborhoods including", exits, "exits,",
          words, "interpolations and", comparisons, "modulus comparisons")
