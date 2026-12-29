"""Finite replay of the residue graph and frequency argument of Progressions.md."""
from fractions import Fraction
from math import gcd,lcm,log,ceil


def period(M):
    """Multiplicative order used in this test."""
    x=1
    while (pow(2,x,M)-1)%M:x+=1
    return x


def factors(n):
    ans=set()
    i=2
    while i*i<=n:
        if n%i==0:
            ans.add(i)
            while n%i==0:n//=i
        i+=1
    if n>1:ans.add(n)
    return ans


def trit_val(n):
    v=0
    while n%3==0:
        n//=3
        v+=1
    return v


def route_test(M,b=0):
    o=period(M)
    r=max(1+trit_val(o),b)
    trits=3**r
    D=2*3**(r-1)
    L=lcm(D,o)
    logs={pow(2,j,trits):j for j in range(1,D+1)}
    def gaps(z,u):
        first=logs[((3*u+1)*pow(z,-1,trits))%trits]
        return range(first,L+1,D)
    def lift(y,u,g):
        assert g in gaps(y%trits,u)
        j=next(g+i*L for i in range(3)
               if (pow(2,g+i*L,3*trits)*y-3*u-1)%(3*trits)==0)
        x=(2**j*y-1)//3
        assert x%trits==u%trits and x%2
        assert (3*x-2**g*y+1)%M==0 and 1<=j<=3*L
        return x
    def step(y,g):
        return ((pow(2,g,M)*y-1)*pow(3,-1,M))%M
    failures={p:0 for p in factors(M)}
    total=0
    for u in logs:
        for g in gaps(1,u):
            start=step(1,g)
            for f in gaps(u,1):
                delta=step(start,f)-1
                total+=1
                for p in failures:
                    failures[p]+=int(delta%p!=0)
        # Implement at several hidden trits on ordinary integers.
        for y in (1,1+trits,1+2*trits):
            z=lift(y,u,gaps(1,u)[0])
            lift(z,1,gaps(u,1)[-1])
        for target in (0,1,trits-1):
            lift(u,target,gaps(u,target)[0])
    assert all(2*n>=total for n in failures.values())
    v=(4*pow(3,-1,M))%M
    N=1
    while 3**(N-1)<M:N+=1
    for c in range(1,M):
        x=c
        for _ in range(N):
            if 8*min(x,M-x)>=M:break
            x=x*v%M
        else:raise AssertionError((M,c))
    t=ceil(16*(N+1)*log(2*M))
    return o,r,min(Fraction(n,total) for n in failures.values()),2+(N+2)*t


if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    print("M, order, trit depth, worst prime separation probability, odd-step budget")
    count=0
    for M in range(5,251):
        if gcd(M,6)!=1:continue
        result=route_test(M)
        count+=1
        if M in (5,7,13,19,25,37,49,73,91,109,163,199,217):print(M,*result)
    for M in (7,11,13,37,91):route_test(M,4)
    print("checked",count,"moduli plus five extended trit depths")
