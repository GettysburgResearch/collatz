"""Finite algebra in Boundary, MovingPoles, EveryArc, Slices, Jets."""
from fractions import Fraction as F
from itertools import product
from math import factorial, gcd
from random import Random
from sympy import Matrix

rng=Random(270)
def step(x,k):
    return (x if x%2==0 else 3*x+k)//2

def row(k,m):
    n=1<<m
    powers=[]
    for x in range(n):
        y,z,p=x,x+n,1
        for _ in range(m):
            assert y%2==z%2
            p*=3**(y%2)
            y,z=step(y,k),step(z,k)
        assert z-y==p
        powers.append(p)
    return powers

def rows():
    tests=0
    for k in [-5,-1,1,3,5,7]:
        prev=[1]
        for m in range(1,11):
            arr=row(k,m)
            for a,b,c in zip(prev,arr,arr[len(prev):]):
                assert a!=b or a!=c
                assert a*4==b+c and b!=c
                tests+=1
            prev=arr
    return tests

def hankel():
    t=0
    for m in range(1,7):
        for w in product([0,1],repeat=2*m-2):
            q=[0]
            for a in w: q.append(q[-1]+a)
            v=[3**q[j] for j in range(len(q))]
            A=Matrix(m,m,lambda i,j:v[i+j])
            D=int(A.to_DM().det())
            # Any affine lower support for the exponents gives a common divisor.
            for p in [F(0),F(1,2),F(3,4),F(1)]:
                offset=min(q[j]-p*j for j in range(len(q)))
                power=max(0,int(p*m*(m-1)+m*offset))
                assert D%(3**power)==0
            # Row change using the monic degree-two polynomial z^2+z+1.
            T=Matrix.eye(m)
            for i in range(m):
                if i>=2:
                    T[i,:]=T[i-2,:]+T[i-2,:]*shift(m)+T[i-2,:]*shift(m)**2
            assert (T*A).to_DM().det()==D
            t+=1
    return t

def shift(m):
    return Matrix(m,m,lambda i,j:int(j==i+1))

def cosets():
    trials=0
    for m in range(3,95):
        units=[j for j in range(1,m) if gcd(j,m)==1]
        for k in (1,2,4,6):
            G={pow(j,k,m) for j in units}
            for a in (1,2,3,7):
                orbit={a*j%m for j in G}
                assert len(orbit)*gcd(a,m)>=len(G)
                trials+=1
    return trials

def ff(n,k):
    return 0 if n<k else factorial(n)//factorial(n-k)

def symbols_test():
    count=0
    for _ in range(100):
        r=rng.randint(6,28)
        # Degree-preserving leading differential operators.
        terms=[(i,j,k,rng.randint(-3,3)) for i in range(3)
                for j in range(3) for k in range(i+j+1) if rng.random()<.5]
        terms=[t for t in terms if t[-1]]
        if not terms: continue
        v=max(k-i for i,j,k,c in terms)
        A=Matrix.zeros(r+1)
        pivots=0
        for b in range(r+1):
            for i,j,k,c in terms:
                if b>=i and r-b>=j:
                    A[b+k-i,b]+=c*ff(b,i)*ff(r-b,j)
            if 0<=b+v<=r and A[b+v,b]:
                pivots+=1
            assert all(A[a,b]==0 for a in range(max(0,b+v+1),r+1))
        assert A.to_DM().rank()>=pivots
        count+=1
    return count

if __name__=='__main__':
    print(rows(),"row lifts,",cosets(),"coset bounds,",symbols_test(),"leading operators,",flush=True)
    print(hankel(),"Hankel tests")
