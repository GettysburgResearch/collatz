"""Finite identities in Joint, Curves and MovingPowers, not asymptotic checks."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb, sqrt, tau
from cmath import exp


def state(x, m):
    q = 0
    for _ in range(m):
        b = x % 2
        x = (3*x+1)//2 if b else x//2
        q += b
    return q, x


def modular():
    checks = 0
    for p in (11, 13, 17, 19):
        phases = [exp(1j*tau*k/p) for k in range(p)]
        points = [tuple(pow(z, a, p) for a in (1, 2, 3)) for z in range(p)]
        for k in product(range(p), repeat=3):
            degree = max((i+1 for i, v in enumerate(k) if v), default=0)
            if not degree:
                continue
            s = sum(phases[sum(a*b for a, b in zip(y, k)) % p] for y in points)
            assert abs(s) <= (degree-1)*sqrt(p) + 1e-9
            checks += 1
        # Direct agreement vs decomposition over known endpoint fibres.
        for m in (1, 5, 9):
            hit = Counter(state(y, m)[1] for y in range(1, p+1))
            direct = sum(state(y, m)[1] == state(z, m)[1]
                         for y, z in product(range(1, p+1), repeat=2))
            assert direct == sum(h*h for h in hit.values())
        labels = [tuple(int(state(y or p, 5)[1] in (1, 2)) for y in point)
                  for point in points]
        u = F(sum(state(y, 5)[1] in (1, 2) for y in range(1, p+1)), p)
        for r in (2, 4):
            expanded = sum(prodmean(labels, inds, u)
                           for inds in product(range(3), repeat=r))/3**r
            actual = sum((F(sum(line), 3)-u)**r for line in labels)/p
            assert actual == expanded
            iid = sum(comb(3, k)*u**k*(1-u)**(3-k)*(F(k, 3)-u)**r
                      for k in range(4))
            assert iid == sum(prodmean_iid(inds, u)
                              for inds in product(range(3), repeat=r))/3**r
    print("modular phases", checks, "centred moments and endpoint counts OK")


def prodmean(labels, inds, u):
    total = 0
    for line in labels:
        part = 1
        for a in inds:
            part *= line[a]-u
        total += part
    return total / len(labels)


def prodmean_iid(inds, u):
    part = 1
    for k in Counter(inds).values():
        part *= u*(1-u)**k + (1-u)*(-u)**k
    return part


def ordinary():
    checks = 0
    for v, a, b in product(range(1, 257), range(1, 9), range(16)):
        s = (v & -v).bit_length()-1
        g, c = state(b, s*a)
        y = (v >> s)**a
        assert state(v**a, s*a) == (0, y)
        assert state(v**a+b, s*a) == (g, 3**g*y+c)
        m = 8
        def merge(t):
            i, x = state(t, m)
            j, z = state(3**g*t+c, m)
            return (i, x) == (g+j, z)
        assert merge(y) == merge(y % 2**m)
        checks += 1
    for a, m in product(range(1, 17), range(3, 13)):
        table = Counter(pow(z, a, 2**m) for z in range(1, 2**m, 2))
        assert max(table.values()) <= 2*a
    print("unreduced power and shift identities", checks, "kernel sizes OK")


if __name__ == "__main__":
    assert __debug__
    modular()
    ordinary()
