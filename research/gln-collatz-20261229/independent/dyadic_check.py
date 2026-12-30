"""Dyadic.md, exact replay via the original finite trit recurrence."""
from collections import Counter
from itertools import combinations_with_replacement
from math import prod

def tables(depth,precision):
    ring=2**precision
    h=[1]
    yield h
    for n in range(1,depth+1):
        size=3**n
        # (2-U) h_n=3J h_{n-1}, solved along the cycle of 2.
        y=1
        accum=0
        for _ in range(2*len(h)):
            accum=(2*accum-(3*h[(2*y-1)//3%len(h)] if y%3==2 else 0))%ring
            y=y*2%size
        assert y==1
        row=[0]*size
        v=accum*pow(1-pow(2,2*len(h),ring),-1,ring)%ring
        for _ in range(2*len(h)):
            row[y]=v
            v=(2*v-(3*h[(2*y-1)//3%len(h)] if y%3==2 else 0))%ring
            y=y*2%size
        assert v==row[1]
        h=row
        yield h

def test(depth=9,precision=10):
    ring=2**precision
    for n,h in enumerate(tables(depth,precision)):
        size=3**n
        inv=pow(-2,-1,size)
        t=[0]*size
        zero=[]
        for b in range(precision):
            seen=set()
            count=0
            for w in combinations_with_replacement(range(n),b):
                a=sum((1<<j)*3**k for j,k in enumerate(w))
                assert a not in seen
                seen.add(a)
                y=(1+a)*inv%size
                t[y]+=1<<b
                if not a%size:
                    count+=1
                    if b:assert 3**(n-w[0])<=prod(1+(1<<j) for j in range(1,b))
                if y:assert size<=(2*y+1)*prod(1+(1<<j) for j in range(b))
            zero.append(count)
        assert [(u*pow(-3,n,ring))%ring for u in t]==h
        print("depth",n,"center counts",zero)
    members=Counter()
    for b in range(1,20):
        def extend(i,minimum,v):
            if i==b:
                members[(v+1)//2,b]+=1
                return
            u=(1<<i)*3**minimum
            while v+u<=2*5000-1:
                extend(i+1,minimum,v+u)
                minimum+=1
                u*=3
        extend(0,0,0)
    assert max(members.values())==1
    starts=Counter()
    def visit(m,b):
        if m>5000:return
        starts[m,b]+=1
        z=3*m-1
        r=0
        while z<=5000:
            visit(z,b+r)
            r+=1
            z*=2
    for d in range(14):visit(2**d,d+1)
    assert members==starts
    print("support through 5000",len({m for m,b in starts}),"codes",len(starts))

if __name__=='__main__':
    if not __debug__:raise SystemExit("Enable assertions")
    test()
