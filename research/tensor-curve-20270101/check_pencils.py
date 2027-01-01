"""Finite identities for Pencils. No inference about asymptotic thresholds."""
from fractions import Fraction as F
from itertools import product
from random import Random

rng = Random(270)

def centers(gaps):
    u, a, c = [F(0)], [0], [0]
    for g in gaps:
        c.append(3*c[-1] + 2**a[-1])
        a.append(a[-1]+g)
        u.append(-F(c[-1], 3**(len(c)-1)))
    return u,a,c

def mod(q, r):
    return q.numerator*pow(q.denominator,-1,r) % r

def slope(x,y,i,j):
    return (y[j]-y[i])/(x[j]-x[i])

def selected(vals):
    costs, marks = vals
    z=len(marks)
    ok = []
    for h in range(z-7):
        if all(sum(costs[marks[h]:marks[h+j-1]])*z <=
               16*j*sum(costs) for j in (2,4,8)):
            ok.append(h)
    return ok

def test():
    ntests=nc=ns=0
    for _ in range(128):
        a,b=([rng.randrange(1,8) for _ in range(120)] for i in range(2))
        assert selected(([u+v for u,v in zip(a,b)], sorted(rng.sample(range(120),45))))
        x,A,C=centers(a)
        y,B,E=centers(b)
        for t in range(1,115):
            assert x[t].denominator==y[t].denominator==3**t
            u=t+rng.randrange(1,6)
            P=slope(x,y,t,u)
            coeff=F(2**B[t],2**A[t])
            assert P==coeff*F(centers(b[t:u])[2][-1],centers(a[t:u])[2][-1])
            for r in [3,9,27]:
                if mod(F(E[t],C[t]),r)==mod(F(E[u],C[u]),r):
                    assert mod(P,r)==mod(F(E[t],C[t]),r)
                    nc+=1
            ntests+=1
    # Points on the lines of slopes 7/5 and 5/7 with varying block clocks.
    for seq in product((2,3),repeat=7):
        a=[g for v in seq for g in (1,v)]
        b=[g for v in seq for g in (2,v-1)]
        x,A,C=centers(a)
        y,B,E=centers(b)
        for j in range(0,14,2):
            assert slope(x,y,j,j+2)==F(7,5)
            assert x[j]*7==y[j]*5
            ns+=1
    # Primitive polynomials whose roots cluster modulo a smaller power.
    z=0
    for degree in range(1,5):
        for coeffs in product(range(3), repeat=degree):
            roots=set()
            for a in range(3**8):
                v=1
                for b in coeffs:
                    v=v*a+b
                if v%3**8==0:
                    roots.add(a%3**(8//(2*degree)))
            assert len(roots)<=degree
            z+=1
    print(ntests,"center pairs,",nc,"slope reductions,",ns,"exact collinear subwords,",z,"primitive congruences")

if __name__ == "__main__":
    test()
