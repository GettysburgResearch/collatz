"""Exact checks of the path bound and the heat recursion. Python 3.10+."""
from fractions import Fraction as F
from math import comb


def escape():
    z = F(13,12)
    assert (1+z**7)/2 < z**4
    row = [1]
    for d in range(1,33):
        row = [x+y for x,y in zip(row+[0], [0]+row)][:4*d//7+1]
    p = sum(count*(1-z**(7*j-128)) for j,count in enumerate(row))/2**32
    assert p > F(184,1000)
    lower = 2*((F(63,100)-F(4,7))/(1-F(4,7))*p-F(16,1000))
    assert lower > F(18,1000)
    print('walk lower',float(p),'path gain',float(lower))


def q(x,t):
    j = 0
    for _ in range(t):
        j += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
    return j


def rows(t):
    m = [F(0)]*(t+1)
    d = m.copy()
    for x in range(1,2**t+1):
        j=q(x,t)
        m[j] += F(1,x)
        d[j] += F(3*(x%3==2)-1,x)
    return m,d


def heat():
    m,d = rows(0)
    for t in range(12):
        n,e = rows(t+1)
        v = [(a+b+c)/2 for a,b,c in zip(m+[0],[0]+m,[0]+d)]
        for x in range(1,2**(t+1),2):
            v[q(x,t+1)] += F(1,x)-F(3,3*x+1)
        for y in range(2**t+1,3*2**t+1):
            if y%3 == 2:
                v[q(y,t)+1] += F(3,2*y)
        assert v == n
        assert sum(comb(t,j) for j in range(t+1)) == 2**t
        m,d = n,e
    print('binary heat identity through 12 steps')


if __name__ == '__main__':
    escape()
    heat()
