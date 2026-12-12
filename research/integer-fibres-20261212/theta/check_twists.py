"""Exact checks for the unequal-run example and the finite identities."""
from fractions import Fraction as F
from math import prod


def branch(word):
    a, b = F(1), F(0)
    for e in map(int, word):
        a, b = a*3**e/2, (3**e*b+e)/2
    return a, b


def slope(i):
    a, b = branch(words[i])
    return a, b/(1-a)


words = ["111100", "110011"]*12+["1100"]
aa, xx = zip(*(slope(i) for i in range(len(words))))
v = [prod(aa[i+1:], start=F(1)) for i in range(len(words))]
dc = [a-b for a, b in zip(xx, xx[1:]+xx[:1])]
assert all(dc)
q = prod(aa)
assert q == F(3**98, 2**148)
assert 3**(98*952) < 2**148000 < 3**(98*953)


def rep(a):
    while a >= q:
        a /= q
    while a < 1:
        a *= q
    return a


w = [rep(aa[0]**(-i)) for i in range(5)]
assert len(set(w)) == 5
assert len({rep(z*y) for z in w for y in v}) == 29


def threshold(m, r, extra=0):
    B = 1+F(1, m)
    c2 = B/r+F(1, r*r)
    c3 = B/r-F(1, r*r)+F(m, r*r*(r+1)*(r+m))
    return (B*B-c3-extra)/(B*B+c2)


assert threshold(5, 29) == F(6003899, 6358884) < F(952, 1000)
assert threshold(1, 25, F(2, 26*26)) > F(960, 1000)
print("25 distinct suffixes, 5 multipliers, 29 product classes")

# The stage recurrence is checked on affine branches unconditionally.
# No assumption of legal ordinary realization is made.
z = [F(37)-xx[0]]
for n in range(10):
    x = z[n]+xx[0]
    for word in words:
        a, b = branch(word*n)
        x = a*x+b
    z.append(q**n*z[n]+sum(d*y**n for d, y in zip(dc, v)))
    assert z[-1] == x-xx[0]

cases = 0
for n in range(10):
    for T in range(1, 11-n):
        u = sum(-d*y**(l-1)*q**(-l*(l-1)//2)*(y*q**(-l))**n
                for l in range(1, T+1) for d, y in zip(dc, v))
        assert z[n] == u+q**(-T*n-T*(T-1)//2)*z[n+T]
        cases += 1
print(cases, "finite inverse expansions")


# Verify the scaled inverse identity without numerical conditioning.
nodes = sorted(a*q**j for a in w for j in range(3))
p = {x: prod(x+y for y in nodes) for x in nodes}
for x in nodes:
    coeff = [F(1)]
    for y in nodes:
        if y != x:
            coeff = [(a-b*y)/(x-y)
                     for a, b in zip([F(0)]+coeff, coeff+[F(0)])]
    for y in nodes:
        assert sum(c*y**i for i, c in enumerate(coeff)) == int(x == y)
        gain = sum(abs(c)*y**i for i, c in enumerate(coeff))
        assert gain*p[x]/p[y] == 2*x/(x+y)*prod(
            (x+z)/abs(x-z) for z in nodes if z != x)
print(len(nodes)**2, "scaled inverse identities")
