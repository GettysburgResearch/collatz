"""Boundary and finite-sample checks for UNIFORM.md."""
from math import cosh, exp
from random import Random
from check_kernel import walk


def cuts():
    rng=Random(942)
    total=0
    for l in range(2,11):
        H=2**l
        a=l%3
        b=rng.randrange(3**a)
        for _ in range(20):
            A=rng.randrange(-5*H,6*H)
            V=rng.randrange(H//2+1,H+1)
            for u in range(A,A+V):
                m,v=divmod(u,H)
                q,y=walk(3**a*u+b,l)
                q0,z=walk(3**a*v+b,l)
                assert q==q0 and y==z+m*3**(a+q)
                total+=1
            for q in range(1,l+1):
                scale=3**(a+q-1)
                lower=A*scale//H
                upper=(A+V)*scale//H
                assert 0<=upper-lower-V*scale//H<=1
                for c in range(A//H,(A+V-1)//H+1):
                    p=max(A,c*H)
                    r=min(A+V,(c+1)*H)
                    assert p*scale//H==(p-c*H)*scale//H+c*scale
                    assert r*scale//H==(r-c*H)*scale//H+c*scale
    print("Translated block identities",total)


def moments():
    tests=0
    for n in range(2,9):
        t=max(j for j in range(6*n) if 4**(j-n)<=3**j)
        assert 4**(t-n)<=3**t and 4**(t+1-n)>3**(t+1)
        for b in (-2**(n+1)+1,-1,0,2**n,3**(t+2)):
            vals=[]
            for x in range(b,b+(1<<n)):
                v=x
                q=0
                m=0
                for i in range(1,t+1):
                    dq,v=walk(v,1)
                    q+=dq
                    m=max(m,abs(2*q-i))
                    assert q==walk(x+(1<<t),i)[0]
                vals.append(m*m)
            assert sum(vals)<=(1<<n)*t*t
            for l in (2,4,6):
                for s in (.1,.8):
                    x=b+1
                    y=b+(1^(1<<(n//2)))
                    a,r=walk(x,t)
                    d,z=walk(y,t)
                    increments=[]
                    for v in range(1<<l):
                        p=walk(x+(v<<t),t+l)[0]-a
                        q=walk(y+(v<<t),t+l)[0]-d
                        assert p==walk(r+3**a*v,l)[0]
                        assert q==walk(z+3**d*v,l)[0]
                        increments.append(q-p)
                    assert sum(increments)==0
                    assert sum(exp(s*u) for u in increments)<=(1+1e-12)*(2*cosh(s))**l
                    tests+=1
    print("Moment tests",tests)


if __name__=="__main__":
    cuts()
    moments()
