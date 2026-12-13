"""Exact checks of the finite current and contact identities. Python 3.10+."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

def T(x):
    return (3*x+1)//2 if x%2 else x//2


def Q(x,n):
    s = 0
    for _ in range(n):
        s += x%2
        x = T(x)
    return s


def grades(count):
    sources = [(x, F(3*(x%3==2),2*x-1)-F(1,2*x)) for x in range(1,97)]
    for m in range(2,14):
        for n in range(16):
            D, E, J = [[F(0)]*m for _ in range(3)]
            for x,b in sources:
                q = Q(x, n)
                h = Q(x, n+2)-1
                D[q%m] += b
                E[h%m] += b
                J[min(h,q)%m] += (h-q)*b
            delta = [E[i]-D[i] for i in range(m)]
            assert all(delta[i]==J[i-1]-J[i] for i in range(m))
            mass = sum(map(abs,J))
            top = max(map(abs,delta))
            s = set(sorted(range(m), key=lambda i:-abs(J[i]))[:1+m//3])
            tail = mass-sum(abs(J[i]) for i in s)
            for l in range(1,m+1):
                assert l*mass <= l*tail + len(s)*(mass+l*l*top)
                count['cyclic current estimates'] += 1
    for n in range(1,13):
        for m in [2,3,5,11]:
            b = [F(0)]*m
            for x in range(1,(1<<n)+1):
                b[Q(x,n)%m] += F(1,x)
            # Direct recursion with unequal cutoffs at the first step.
            v = [F(0)]*m
            for y in range(1,(1<<(n-1))+1):
                v[Q(y,n-1)%m] += F(1, 2*y)
            for y in range(2,(3*(1<<n)+1)//2+1,3):
                v[(Q(y,n-1)+1)%m] += F(3, 2*y-1)
            assert b==v
            count['harmonic decompositions'] += 1


def contacts(count):
    for t in range(1,12):
        for tail in product((0,1),repeat=t-1):
            word = (1,)+tail
            a,c = 1,0
            for j,i in enumerate(word):
                a,c = 3**i*a, 3**i*c+i*(1<<j)
            assert a%2==c%2==1 and a+c <= 4**t
            q = sum(word)
            assert ((a+c)&(a+c-1)==0) == (list(j for j,i in enumerate(word) if i)==list(range(0,2*q,2)))
            for u in range(1,128,2):
                w = a*u+c
                y = u
                n = 0
                while w%2==0:
                    w //= 2
                    n += 1
                    y = T(y)
                    assert y <= w
                    if w<=u:
                        count['weak descent certificates'] += 1
            for k in (4*t+3, 4*t+5):
                N = (1<<k)-1
                for p in range(k):
                    y = ((a<<p)+c)%N
                    if y and not y&(y-1):
                        assert p==0 and a+c==y
                    count['rotation comparisons'] += 1


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('run without -O')
    count = Counter()
    grades(count)
    contacts(count)
    print(dict(count))
