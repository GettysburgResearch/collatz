"""Bounded exact checks for Forbidden, SparsePowers and FinitePatterns. Python 3.9+."""

def T(x):
    return (3*x + 1)//2 if x%2 else x//2

def endpoint(x,k):
    a=0
    for _ in range(k):
        a+=x%2
        x=T(x)
    return a,x

def v2(n):
    return (n & -n).bit_length()-1 if n else 10**9

def direct():
    assert endpoint(48,6)==(2,8) and endpoint(49,6)==(2,7)
    assert endpoint(12,4)==(2,8) and endpoint(37,4)==(1,7)
    for x,d,k in [(4,1,3),(2,1,4),(8,2,4)]:
        assert endpoint(x,k)==endpoint(x+d,k)
    for z in range(1,100):
        assert [endpoint(8*z-3+i,3) for i in range(3)]==[(j,3**j*z-1) for j in range(1,4)]
    for d in range(3,10000,2):
        x=2 if d%4==3 else 1
        a,u=endpoint(x,2)
        b,w=endpoint(x+d,2)
        assert a==b and 0<w-u and 5*(w-u)<=4*d
    assert 18**2*3**24<4**24 and 3*34**2<59**2
    assert (2870+162)*3**17<3_000_000*2**17
    assert 3_000_000*4**70<5**70
    assert 360*700+310*1024+3119<=700*1024

def protected_valuation():
    """Exhaust matching-step choices, letting the third arm obstruct as much as possible."""
    cases=0
    for s in range(1,17):
        e=v2(3**s-1)
        for d0 in range(-256,257):
            for adversarial in [False,True]:
                d=d0
                t=0
                credit=0
                if v2(d)>e and adversarial:
                    d//=2
                    t+=1
                    credit+=1
                if v2(d)>e:
                    d=(3*d+1-3**s)//2
                    t+=1
                    credit-=int(adversarial)
                while d%2==0:
                    assert d
                    d//=2
                    t+=1
                assert t<=e+1 and credit>=0
                cases+=1
    return cases

def move(j,d,low_odd):
    high_odd=(low_odd+d)%2
    if high_odd==low_odd:
        if low_odd:
            return j,(3*d+1-3**j)//2
        return j,d//2
    if high_odd:
        return j+1,(3*d+1)//2
    return j-1,(d-3**(j-1))//2

def triple(s,t,p,q):
    """Choose middle parity until reaching a safe extremal grade. A zero return means obstruction."""
    if s==t==1 and p==q and p in (1,2):
        return 0
    steps=0
    while s and t:
        assert steps<256
        if t==1:
            if q==1:
                bit=0
            elif q==2:
                bit=int(s==1 or (s==2 and p%2==1))
            else:
                bit=1
        elif t==2 and s==1 and p==2 and q!=8:
            bit=0
        elif q==3**t-1:
            bit=int(s==1 and p==1)
        else:
            bit=1
        s,p=move(s,p,(bit+p)%2)
        t,q=move(t,q,bit)
        assert (s or p) and (t or q)
        steps+=1
    return steps

def triples():
    count=longest=blocked=0
    for s in range(1,6):
        for t in range(1,6):
            offsets=tuple(range(-32,33))+(3**s-1,3**t-1,3**s,3**t)
            for p in set(offsets):
                for q in set(offsets):
                    h=triple(s,t,p,q)
                    count+=1
                    blocked+=h==0
                    longest=max(longest,h)
    assert blocked==2
    return count,blocked,longest

if __name__=="__main__":
    direct()
    print("protected steps",protected_valuation())
    print("triples, obstructions and longest steering",*triples())
