"""Check the marks, two rules, and cutoff behaviors in ThreeFormulas.md."""
from functools import lru_cache
from check_density_switch import T, marked


@lru_cache(None)
def tau(x):
    y=x
    for j in range(1,x.bit_length()+1):
        y=T(y)
        if y<x:return j
    return None


def D(x):
    y=T(x)
    return y+3 if x>7 and x%2 and y%2 and tau(x) is None else y


def R(x):
    assert x>1 and x%2
    y=T(x)
    return y if y%2 else y+3


@lru_cache(None)
def inside(x):
    while x>1 and x%2:
        if marked(x,None):return True
        if x%6!=5:return False
        parents=[p for p in ((2*x-1)//3,(2*x-7)//3) if p>1]
        assert all(R(z)==x for z in parents)
        if any(marked(z,None) for z in parents):return True
        older=[z for z in parents if z%6==5]
        assert len(older)<=1
        if not older:return False
        x=older[0]
    return False


def A(x):
    return R(x) if inside(x) else T(x)


def direct(N):
    support=set()
    for x in range(3,N+1,2):
        if not marked(x,None):continue
        y=x
        while y<=N:
            support.add(y)
            y=R(y)
    return support


def check(N):
    expected=direct(N)
    convergent_edits=escaping_edits=0
    for x in range(1,N+1):
        assert inside(x)==(x in expected)
        assert A(x)-T(x) in (0,3) and D(x)-T(x) in (0,3)
        if A(x)!=T(x):escaping_edits+=1
        if D(x)!=T(x):convergent_edits+=1
        if x>7:
            j=tau(x);k=2 if j is None else j
            assert (D(x)!=T(x))==(j is None)
            y=z=x
            for i in range(1,k+1):
                y=D(y);z=T(z)
                if j is not None:assert y==z
                assert (y<x)==(i==k)
        if x&(x-1):
            z=x
            for _ in range(300):
                if inside(z):break
                z=A(z)
            assert inside(z) and A(z)>z and inside(A(z))
        else:assert A(x)==T(x)
    print('Starts',N,'growth closure',len(expected),'upward edits',escaping_edits,
          'downward edits',convergent_edits)
    for limit in (1,6,10,15):
        cycles=set()
        for x in range(1,2049):
            z=x;seen=set()
            while z not in seen:
                assert len(seen)<5000
                seen.add(z)
                z=D(z) if z.bit_length()>=limit else A(z)
            while z not in cycles:
                cycles.add(z)
                z=D(z) if z.bit_length()>=limit else A(z)
        y=(4**(limit+2)-1)//3
        for _ in range(128):
            assert y.bit_length()>=limit and inside(y)
            y=A(y)
        print('Detection bits',limit,'distinct periodic states seen',len(cycles),
              'reversed test grew to bits',y.bit_length())


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    check(1<<16)
