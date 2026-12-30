"""First-arrival source and quotient Green tests. Python 3.10+, without -O."""

from collections import defaultdict
from fractions import Fraction as F
from math import comb
from itertools import product


def first_hit(x, y, n):
    q = 0
    for t in range(n+1):
        if x == y:
            return t, q
        q += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
    return None


def entrance(y, n):
    # The standard cycle tests only the source recursion, valid at zero drift.
    mass, d, error = (defaultdict(F) for _ in range(3))
    starts = defaultdict(set)
    for x in range(1, y*(1 << n)+1):
        z = first_hit(x, y, n)
        if z is None:
            continue
        starts[z].add(x)
        mass[z] += F(1, x)
        d[z] += F(3*(x % 3 == 2)-1, x)
        if x % 2:
            error[(2, 1) if x == y else z] += F(1, x*(3*x+1))
    for t in range(n+1):
        inverse = defaultdict(set)
        for word in product((0, 1), repeat=t):
            b = 0
            for j, e in enumerate(word):
                b = 3**e*b + (e << j)
            k = sum(word)
            x, rem = divmod((y << t) - b, 3**k)
            if not rem and x > 0 and first_hit(x, y, t) == (t, k):
                inverse[k].add(x)
        for k in range(t+1):
            z = t, k
            assert inverse[k] == starts[z]
            correction = F(int(z == (0, 0))-int(z == (2, 1)), y)
            assert mass[z] == (
                mass[t-1, k]+mass[t-1, k-1]+d[t-1, k-1]
            )/2 + error[z] + correction
    print('first-hit recursion and inversion', 'y', y, 'through', n,
          'starts', sum(map(len, starts.values())))


def green(p, r, n):
    # Synthetic drifting quotient. A whole pair (p,r), including gcd > 1.
    assert p/2 < r < p
    g = defaultdict(F)
    for t in range(n+1):
        for k in range(t+1):
            g[t % p, r*t-p*k] += F(comb(t, k), 2**t)
    # Check one-step renewal including the terminal leakage exactly.
    nxt = defaultdict(F)
    for (a, h), w in g.items():
        for q in (0, 1):
            nxt[(a+1) % p, h+r-p*q] += w/2
    nxt[0, 0] += F(1)
    for k in range(n+2):
        nxt[(n+1) % p, r*(n+1)-p*k] -= F(comb(n+1, k), 2**(n+1))
    assert g == {z: w for z, w in nxt.items() if w}
    assert all((r*a-h) % p == 0 for a, h in g)
    print('quotient renewal p,r', p, r, 'through', n, 'cells', len(g))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    entrance(1, 13)
    entrance(2, 13)
    green(5, 3, 200)
    green(10, 6, 200)
