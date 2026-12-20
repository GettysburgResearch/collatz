"""Finite checks for TWO_COUNTS, independent small-height proof and numerical quadrature.

No inputs at the asymptotic onset are claimed. The two count tests on the long
examples use closed forms for the alternating tail after a certified hit.
"""
from math import erf, erfc, exp, log2, pi, sqrt
from random import Random
from check_kernel import walk


def small():
    worst=0
    for x in range(1,4097):
        z=x
        for t in range(257):
            if z==1:
                break
            z=(3*z+1 if z&1 else z)//2
        assert z==1
        worst=max(worst,t)
    assert 12289**8192 <= 2*12288**8192
    assert 12289**5 < 2**8*4096**5
    assert 37**25 < 2*36**25
    print("All 4096 reach 1, maximum delay",worst)


def arithmetic():
    # Check the calendar using exact small powers.
    for n in range(1,200):
        k=int(n/(1-log2(3)/2))
        assert 4**(k-n)<=3**k and 4**(k+1-n)>3**(k+1)
    for s in (2048,2049,4096,5000,100000,10**12):
        for k in (s*s,s*s+s,(s+1)**2-1):
            L=1024*s
            r=k-L
            assert 128*s*(s//128+2)>=r
            assert 8192*(s//8+1)>=L
            cost=64*(s//128+2)+s//8+1
            assert 3*s>=4*cost+8
            assert 3*(L-128*s)*100>5*51*L
    # Returned count bound and cost composition along literal paths.
    rng=Random(2048192)
    for _ in range(1000):
        x=rng.randrange(2**96,2**100)
        i,j=rng.randrange(32),rng.randrange(32)
        p,y=walk(x,i)
        q,z=walk(y,j)
        assert walk(x,i+j)==(p+q,z)
        assert 2**(3*(i+j))*z**3<=x**3*2**(5*(p+q))
        assert 2**(i+j)*z<=2*x*3**(p+q)
    print("Power, schedule and composition checks passed")


def exact_deadlines():
    total=0
    for x in range(1,2049):
        y=x
        first=None
        q=[0]
        for j in range(17*80+1):
            if y==1 and first is None:
                first=j
            q.append(q[-1]+(y&1))
            y=(3*y+1 if y&1 else y)//2
        for k in range(81):
            actual=first is not None and first<=k+1
            test=x*3**q[k] <= 2**(k+1) and q[17*k]==q[k]+8*k
            assert test==actual, (x,k)
            total+=1
    print("Exact two-count deadlines",total)


def adaptive():
    total=0
    branches=set()
    for x in range(1,257):
        b=x.bit_length()
        seen=(x==1)
        for k in range(33):
            q,y=walk(x,k)
            seen |= (walk(y,1)[1]==1)
            h=b+k+1
            J=(-2*pow(3**q,-1,1<<h))%(1<<h)
            X=x+(J<<k)
            assert X.bit_length()<=b+2*k+2
            assert walk(X,k)==(q,y+3**q*J)
            d=walk(X,k+h)[0]-q
            assert (d in (0,h))==seen
            if seen:
                branches.add(d==h)
            total+=1
    assert branches=={True,False}
    print("Adaptive lifts",total)


def terminal():
    # Huge exact powers of two reach 1 after n halvings.
    for n in (900000,1000000):
        k=int(n/(1-log2(3)/2))
        from math import isqrt
        s=isqrt(k)
        r=k-1024*s
        assert r>n and s>=2048
        q=lambda j:(j-n+1)//2
        assert 2*q(k)+s<=k and 100*(q(k)-q(r))<=51*(k-r)
    print("Two exact alternating tails checked")


def numerical(n=300):
    # Tensor midpoint rule. Non-certified estimates of the constants.
    mu=1-log2(3)/2
    B=J=U=0.
    for i in range(n):
        z=(1+(i+.5)/n)/3
        rho=mu*z
        b=sqrt((1-rho)/2)
        den=sqrt(1+rho)
        rate=sqrt((z-rho)/(2*(1-z)))
        for j in range(5*n):
            w=2*(j+.5)/n
            dm=(2/n**2)*sqrt(2/pi)*exp(-w*w/2)*erf(w*rate)
            P=.5*erfc((1-b*w)/den)
            R=.5*erfc((1+b*w)/den)
            B+=(P-R)*dm
            J+=R*dm
            U+=dm
    return B,J,U


if __name__=="__main__":
    small()
    exact_deadlines()
    adaptive()
    arithmetic()
    terminal()
    a=numerical(120)
    B,J,U=numerical(480)
    assert max(abs(x-y) for x,y in zip(a,(B,J,U))) < 5e-5
    assert abs(2*U-.927511604081)<1e-4
    assert B-2*J>.05
    print("B, J, U, B-2J (midpoint estimates)",B,J,U,B-2*J)
