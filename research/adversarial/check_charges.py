"""Rational checks for Charges.md. Run without -O."""
from fractions import Fraction as F
from itertools import product, accumulate
from math import prod

def log_interval(x):
    # enclose natural log, splitting off all powers of two
    def base(y):
        assert 1 <= y <= 2
        r = (y-1)/(y+1)
        lo = 2*sum(r**i/i for i in range(1, 45, 2))
        return lo, lo+2*r**45/(45*(1-r*r))
    x = F(x)
    h = 0
    while x < 1:
        x *= 2
        h -= 1
    while x >= 2:
        x /= 2
        h += 1
    p,q = base(F(2))
    a,b = base(x)
    return min((a+u*h)/v for u in (p,q) for v in (p,q)), max(
        (b+u*h)/v for u in (p,q) for v in (p,q))

def thresholds():
    u,w = F(85,1000), F(127,1000)
    gl,gu = log_interval(3)
    Ahi = log_interval(1/(1-u))[1]+(gu-1)*log_interval(1/(1-w))[1]
    for shift, goal in [(1,85593),(0,85819)]:
        Chi = log_interval(shift+(1-u)/(u*w))[1]
        bound = (gl/2 - Ahi)/Chi
        assert bound > F(goal,10**6)
        print("lower bound exceeds", goal/10**6)

def check(g,e):
    k=len(g)
    D=2**sum(g)-3**k
    weights=[2**t * 3**(k-1-i) for i,t in enumerate(accumulate(g[:-1],initial=0))]
    A=sum(a*b for a,b in zip(e,weights))
    if not A or A%D: return 0
    x=A//D
    for i in range(k):
        m=x
        x,r=divmod(3*m+e[i],1<<g[i])
        assert not r and x>0
        # Decode only transmitted positions, values, and summed extras.
        p=extra=clock=0
        for j in range(k+2):
            extra+=g[(i-j)%k]-1
            d=e[(i-j)%k]
            if d:
                clock+=extra
                extra=0
                p+=3**j*d*pow(2,-(j+1+clock),3**(k+2))
            assert (x-p)%3**(j+1)==0
    assert x==A//D
    return 1

if __name__=='__main__':
    thresholds()
    total=words=0
    for k in range(1,6):
        for g in product(range(1,4),repeat=k):
            if 2**sum(g)<=3**k:continue
            words+=1
            for e in product(range(4),repeat=k):
                total+=check(g,e)
    print("gap words",words,"positive integral profiles",total)
