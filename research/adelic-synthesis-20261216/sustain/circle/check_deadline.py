"""Exact finite checks for DEADLINE.md."""
from fractions import Fraction as F
from math import floor


def clip(intervals, m, left, right):
    """Keep y with {m*y} outside the open interval (left,right)."""
    out=[]
    for s,t in intervals:
        for n in range(floor(s*m)-1, floor(t*m)+1):
            a=max(s,(n+right)/m)
            b=min(t,(n+1+left)/m)
            if a<=b:
                out.append((a,b))
    return out


cells=[(F(0),F(1))]
for m in sorted(2**i*3**j for i in range(11) for j in range(11)):
    cells=clip(cells,m,F(1,4),F(3,4))
    if all(max(abs(s-round(s)),abs(t-round(s)))<F(1,100) for s,t in cells):
        break
assert m<=2**10*3**10
assert all(max(abs(s-round(s)),abs(t-round(s)))<F(1,100) for s,t in cells)
print("Finite frequency sieve for (1/4,3/4) with Q=1:",cells)


def power(x,b):
    if b==2:
        return x.bit_length()-1
    lo,hi=0,x.bit_length()
    while lo+1<hi:
        k=(lo+hi)//2
        if b**k<=x:
            lo=k
        else:
            hi=k
    return lo


def step(x,b):
    u=x%2
    y=(3**u*x+u)//2
    a=1
    if b==2:
        while y%2==0:
            y//=2
            a+=1
    return y,a


def window(x,b,d,w):
    k=power(x,b)
    assert k>=d+w
    return (x//b**(k-d-w))%b**w


for b in (2,3):
    for d in range(1,46):
        w=14
        n=power(2**d,3) if b==2 else power(3**d,2)
        k=5*d+2*w+90
        for sign in (-1,1):
            x=(2**k+sign if b==2
               else 2**n*3**k+sign*3**(n+1))
            for t in range(n+1):
                assert window(x,b,d,w)==(0 if sign>0 else b**w-1)
                y,a=step(x,b)
                r,s=power(x,b),power(y,b)
                Y,Z=F(x,b**(r-d)),F(y,b**(s-d))
                if b==2:
                    h,c=a+s-r,1
                    delta=F(1,2**(r-d))
                    assert h in (1,2)
                else:
                    h,c=1,x%2+r-s
                    delta=F(x%2,3**(s-d))
                    assert c in (0,1)
                assert 2**h*Z==3**c*Y+delta
                for Q in (1,5,27):
                    A,B=round(Q*Y),round(Q*Z)
                    E=2**h*B-3**c*A
                    assert abs(E)<=7
                    if max(abs(Q*Y-A),abs(Q*Z-B),Q*delta)<F(1,100):
                        assert E==0
                x=y
print("Both sharpness examples and the rounded recurrences passed.")
