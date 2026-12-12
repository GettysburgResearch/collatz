"""Exact interval and Farey certificates. Input K asserts Q_min >= 2**K."""
from fractions import Fraction as F
from functools import cache
from bisect import bisect_right
import sys

def log_bounds(b):
    # log(b) = 2 atanh((b-1)/(b+1)).
    t = F(b-1,b+1)
    n = 300
    z = 2*sum(t**i/i for i in range(1,2*n,2))
    u = z+2*t**(2*n+1)/(1-t*t)
    D = 10**174
    return int(z*D), int(u*D)+1, D

A,B,D = log_bounds(2)
C,E,_ = log_bounds(3)
assert B-A<=2 and E-C<=2
assert 2*C > 3*B and 2*E*100000 < 3*A*105667 and 2*B*1000 < 1262*C
assert 8*A>5*E and C>A
def brackets():
    # For each new upper mediant retain the previous adjacent pair.
    p,q,a,b = 1,1,2,1
    assert p*B-q*C<0 and a*A-b*E>0
    while True:
        c,d = p+a,q+b
        if c*B-d*C<0:
            p,q=c,d
            continue
        assert c*A-d*E>0 and a*q-p*b==1
        yield (-(c*A-d*E),p,q,a,b)
        if (c*B-d*C)*2**240 < D:
            return
        a,b=c,d

adjacent = list(brackets())
keys = [w[0] for w in adjacent]
assert keys == sorted(keys)

def first(e):
    # Search for the first positive error S*log(2)-R*log(3) below e.
    goal = e*D
    _,p,q,a,b = adjacent[bisect_right(keys, -goal)]
    c,d = p+a,q+b
    assert a*A-b*E>goal and p*B-q*C<0 and a*q-p*b==1
    assert 0<c*A-d*E<=c*B-d*C<goal
    return (c,d),(p,q,a,b)

def table(num,den):
    x = 10**15
    v = [x]
    for _ in range(3000):
        x = (num*x+den-1)//den
        v.append(x)
    return v

mu,nu=table(105667,100000),table(1262,1000)

# Sorted powers with multiplicities. Their first m terms, before
# rounding, give W_m by the min-of-two-lists identity.
scale = 10**15
values = sorted(mu + nu[1:])[:3000]
totals = [0]
for x in values:
    totals.append(totals[-1]+x)

@cache
def floorS(z,r):
    # The r low starts use 2**z - 1 as their lower Q bound.
    return first(F(r*2**14+3000,2**14*(2**z-1)))[0][0]

def exclude(k,m):
    # h = log2(Q+1) in [k,4096), see LENGTHS.md for the larger range.
    assert 1<=m<=3000 and 32<=k<=204
    for z,w in [(k,k+1),(k+1,k+4),(k+4,k+16),(k+16,4096)]:
        for r in range(1,m+1):
            # The low-start threshold on log2(Q+1) is w+14.
            hi = 2262*(totals[m-r+1]+(r-1)*scale)*(w+14)
            if 1000*scale*floorS(z,r) <= hi:
                return False
    return True

def certificate(k):
    j=1
    while 3**j<=2**k:
        j+=1
    (s,r),witness=first(F(8,9*2**j))
    print("K",k,"J",j,"S >=",s,"R >=",r,"bracket",witness)
    good,bad=1,3000
    assert exclude(k,good) and not exclude(k,bad)
    while good+1<bad:
        m=(good+bad)//2
        if exclude(k,m):
            good=m
        else:
            bad=m
    print("M >=",bad)
    assert 2262*totals[3000]<2**200*1000*scale

if __name__=="__main__":
    assert __debug__
    for k in sys.argv[1:]:
        certificate(int(k))
