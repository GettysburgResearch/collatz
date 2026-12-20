"""Synthetic algebra and finite positive-orbit checks for SPECTRUM.md."""
from fractions import Fraction as F
from math import erfc, log2, sqrt
from random import Random
from check_kernel import walk


def synthetic():
    # The artificial scale 1/65536 is not a claim of an actual cycle.
    c=[F(0),F(1,65536),F(1)]
    for n in range(1,9):
        for i in range(n):
            for j in range(n-i):
                p=[F(i,n),F(j,n),F(n-i-j,n)]
                m=sum(a*b for a,b in zip(c,p))
                m2=sum(a*a*b for a,b in zip(c,p))
                assert m-m2==p[1]*c[1]*(1-c[1])
                assert m2-m*m>=p[2]*(1-p[2])*F(1599,1600)**2
                # Symmetric finite endpoint law with second moment 1/2.
                law=[(0,0,F(1,4)),(1,1,F(1,4)),(1,2,F(1,24)),
                     (2,1,F(1,24)),(1,0,F(1,24)),(0,1,F(1,24)),(0,0,F(1,3))]
                assert sum(t for x,y,t in law)==1
                assert sum(x*x*t for x,y,t in law)==F(1,2)
                K=sum(x*y*t for x,y,t in law if x!=y)
                J=sum((x-y)**2*t for x,y,t in law)
                I=F(0)
                for x,y,t in law:
                    if x==y:
                        continue
                    for a,u in zip(c,p):
                        for b,v in zip(c,p):
                            I+=t*u*v*(x*a-y*b)**2
                assert I/m2-J==2*K*(m2-m*m)/m2
    # Single scale checks for strict narrowing on positive levels.
    for scale in (.12,.23,.55,.8):
        b=[erfc(a/(sqrt(2)*scale))/erfc(a/sqrt(2)) for a in (.1,.5,1.,1.1)]
        assert all(v>u for v,u in zip(b,b[1:]))
    print("Mixture, variance gap and normalized toggle identity passed")


def ordinary():
    rng=Random(12)
    ntested=accepted=0
    for x in [1,2,3,5,7,27,85]+[rng.randrange(1,1<<24) for _ in range(500)]:
        z=x
        states={}
        for k in range(1024):
            if z in states:
                break
            states[z]=k
            z=walk(z,1)[1]
        assert z in states
        i=states[z]
        a,y=walk(z,k-i)
        assert y==z and k-i==2 and a==1
        for t in [x.bit_length(),int(x.bit_length()/(1-log2(3)/2)),500,1024]:
            q,w=walk(x,t)
            if (1<<t) > (1<<64)*3**q*x:
                assert k<=t or 1 in {walk(x,j)[1] for j in range(t+1)}
                accepted+=1
            if t>=k:
                assert abs(2*(q-walk(x,k)[0])-(t-k))<=1
            ntested+=1
    assert 0<accepted<ntested
    print("Finite count tests, boundedness acceptances",ntested,accepted)


if __name__=="__main__":
    synthetic()
    ordinary()
