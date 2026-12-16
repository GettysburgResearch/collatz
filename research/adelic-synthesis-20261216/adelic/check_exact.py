"""Opposite triangular maps on rational matrices, exact controls."""
from fractions import Fraction as F
from itertools import product, permutations
from math import prod, lcm
from random import Random


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1)**j * y * det([r[:j] + r[j+1:] for r in a[1:]])
               for j,y in enumerate(a[0]))


def reduce(g, reverse):
    # Clear denominators and do ordinary integral Hermite row operations.
    m = len(g)
    l = lcm(*(x.denominator for row in g for x in row))
    a = [[int(l*x) for x in row] + [int(j==i) for j in range(m)]
         for i,row in enumerate(g)]
    order = list(range(m))[::(-1 if reverse else 1)]
    for h,i in enumerate(order):
        for j in order[h+1:]:
            while a[j][i]:
                q = a[i][i] // a[j][i]
                a[i], a[j] = a[j], [x-q*y for x,y in zip(a[i],a[j])]
        assert a[i][i]
    u = [row[m:] for row in a]
    b = [[F(x,l) for x in row[:m]] for row in a]
    assert abs(det(u)) == 1
    for i,j in product(range(m), repeat=2):
        assert b[i][j] == sum(u[i][k]*g[k][j] for k in range(m))
        if (j>i if reverse else j<i):
            assert b[i][j] == 0
    return u,b


def verify(gs, k):
    m = len(gs[0])
    words = list(product(range(m),repeat=k*m))
    retained = sorted(set(permutations(list(range(m))*k)))
    maps = []
    for i,g in enumerate(gs):
        u,b = reduce(g, i==1)
        # A full output row of the restricted power applied to g tensor power.
        # Each row is obtained from integral u by products and a common sign.
        block = [[det(u)**k*prod(b[wi][vi] for wi,vi in zip(w,v)) for v in words]
                 for w in retained]
        maps.append(block)
    scalar = prod(det(g)**k for g in gs)
    for rows in product(*maps):
        output = sum(prod(z) for z in zip(*rows))
        same = all(block.index(row) == maps[0].index(rows[0])
                   for block,row in zip(maps,rows))
        assert output == (scalar if same else 0)


def main():
    rng = Random(124)
    for m,k,d in ((2,2,2),(2,2,3),(3,1,3),(3,1,4)):
        for _ in range(4):
            gs = []
            while len(gs)<d:
                g = [[F(rng.randint(-8,8),rng.randint(1,7)) for _ in range(m)]
                     for _ in range(m)]
                if det(g):
                    gs.append(g)
            verify(gs,k)
    print('16 exact rational constructions verified on 2, 3 and 4 legs')


if __name__ == '__main__':
    main()
