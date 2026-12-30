"""Exact checks of the path bound and the heat recursion. Python 3.10+."""
from fractions import Fraction as F
from math import comb
from itertools import product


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
    columns = [d]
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
        columns.append(e)
    print('binary heat identity through 12 steps')
    dp = {0: columns[0][0]}
    for t,D in enumerate(columns[1:],1):
        dp = {h: sum(D[h:])+max(dp[k] for k in (h,h-1) if k in dp)
              for h in range(t+1) if 100*h>=63*t}
    direct = []
    for bits in product((0,1), repeat=12):
        count = [sum(bits[:t]) for t in range(13)]
        if all(100*h>=63*t for t,h in enumerate(count)):
            direct.append(sum(sum(D[h:]) for D,h in zip(columns,count)))
    assert max(dp.values()) == max(direct)
    print('compared all admissible length-12 cutoffs', len(direct),
          'V_13', float(max(direct)/13))


if __name__ == '__main__':
    escape()
    heat()
