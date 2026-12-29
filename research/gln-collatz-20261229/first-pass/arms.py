"""Exact examples for Itineraries. Uses route.py only for the end buffers."""
from math import gcd
from random import Random
from route import walk_word, N, pair

def row(a,b,z,y,flip):
    p,u=walk_word(z,a)
    q,v=walk_word(z+1,a)
    assert (p,q)==(y+flip,y+1-flip)
    assert u.bit_count()==v.bit_count()==b
    return u,v

I={False:[row(7,3,z,y,False) for z,y in [(75,16),(89,19)]],
   True:[row(7,3,z,y,True) for z,y in [(74,16),(88,19)]]}
J=row(12,8,126,205,True)
K=row(9,4,117,19,True)
for options in I.values():
    for j in range(2):
        assert N(options[1][j])-N(options[0][j])==6

def build(gaps,n=1440,k=908,l=493,b=311):
    assert 3**k<2**n<2*3**k and 3**b<2**l<2*3**b
    assert gaps[-1]==-gaps[0] and all(gaps)
    A,B=2**n,3**k
    s,t=n-2*l,k-2*b
    r=(7*t-3*s)%20
    i,j=(8*s-12*t-24*r)//20,(7*t-3*s-r)//20
    assert i>0 and j>0
    m=len(gaps)-1
    P,Q=A**m,B**m
    D=P-Q
    starts=[pair(l,b,2**l-3**b*h)[::-1] for h in gaps[:-1]]
    ends=[pair(l,b,2**l*h-3**b)[::-1] for h in gaps[1:]]
    rng=Random(293)
    for trial in range(1000):
        U=V=L=0
        for first,last in zip(starts,ends):
            u,v=first
            U+=u<<L
            V+=v<<L
            L+=l
            orient=False
            revI=bool((j+r)%2)
            for z in range(i+j+r):
                if z>=i+j:a,F,uv=9,True,K
                elif (z+1)*i//(i+j)==z*i//(i+j): a,F,uv=12,True,J
                else:
                    a,F,uv=7,revI,rng.choice(I[revI])
                    revI=False
                U+=uv[int(orient)]<<L
                V+=uv[int(not orient)]<<L
                orient^=F
                L+=a
            assert not orient
            u,v=last
            U+=u<<L
            V+=v<<L
            L+=l
        assert L==m*n and U.bit_count()==V.bit_count()==m*k
        C=N(U)-P*gaps[0]
        assert N(V)-N(U)==-(P+Q)*gaps[0]
        if gcd(C,D)==1:break
    else:raise ValueError("no coprime sample in replay")
    a=C
    base=C
    samples=[]
    bits=U+(V<<L)
    for t0 in range(2*L):
        assert a>0 and a%2==(bits>>t0)&1
        if t0%n==0:samples.append(a)
        a=(3*a+D)//2 if a%2 else a//2
        assert a!=base or t0==2*L-1
    assert a==base
    samples.append(a)
    assert all(samples[j+m]-samples[j]==gaps[j]*D for j in range(m+1))
    print("gaps",gaps,"block length",n,"per-arm grade",k,
          "period",2*L,"exact denominator bits",D.bit_length(),"trial",trial+1)

if __name__=='__main__':
    build([1,-1])
    build([1,-2,3,1,-1])
    build([2,-1,2,3,-2,1,-2])
