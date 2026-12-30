"""Rational constants for the binary count criterion. Standard Python 3."""
from fractions import Fraction as F
from math import comb


def correction():
    M = 1 << 34
    law = {(1, F(1)): 1}
    n = 31
    for j in range(2,n+1):
        nxt = {}
        for (q,h), w in law.items():
            for a in (q, q+1):
                key = a,min(h, F(3**a,2**j))
                nxt[key] = nxt.get(key,0)+w
        law = nxt
    assert sum(law.values()) == 1 << (n-1)
    C = F(10001,10000)
    assert (1+F(1,3*M))**n < C
    cost = sum(w*(h*C/(1<<n)+(h*C)**2/M) for (q,h),w in law.items())/3
    print('correction coefficient', float(cost))
    assert cost < F(16,1000)
    assert (3*M+1)**63 < 2**100 * M**63


def visits():
    v = F(991,1000)
    z = F(4,3)
    assert ((1+z)/2)**7 < v**7 * z**4
    H = F(1)
    N = 1000
    for j in range(1,N+1):
        d = (7*j-1)//4
        H += F(comb(d,j),2**d)
    tail = v**(N+1)/(1-v)
    print('visits partial + tail', float(H), float(tail))
    assert H+tail < F(15,2)
    margin = (F(63,100)-F(4,7))/(1-F(4,7))/F(15,2)-F(16,1000)
    print('gain before factor two', margin, float(margin))
    assert 2*margin > F(1,250)


if __name__ == '__main__':
    correction()
    visits()
