"""Exact record bound. All comparisons use integers or Fractions."""
from fractions import Fraction as F

RATIO = F(2**45,897*3**22)
LOSS = 1-1/RATIO


def tree(Y):
    # At reverse depth r, a live node is current integer y, odd count q.
    live = [(Y,0)]
    checked = 0
    tight = []
    for r in range(1,75):
        children = []
        for y,q in live:
            children.append((2*y,q))
            if y % 3 == 2 and 2*(q+1)<r:
                children.append(((2*y-1)//3,q+1))
        live = []
        checked += len(children)
        for y,q in children:
            assert 2*q<r
            linear = F(3**q,2**r)
            correction = Y-linear*y
            assert 0<=correction<=LOSS*Y
            if correction==LOSS*Y:
                tight.append((r,y,q))
            if y%3:
                spare = r-2*q-1
                bound = correction + linear*(2*F(3,2)**spare-1)
                if bound>LOSS*Y:
                    live.append((y,q))
        if not live:
            break
    assert not live
    return r,checked,tight


def critical(n):
    # k=max{t: 4^t <= 4^n 3^t}.
    t=0
    while 4**(t+1)<=4**n*3**(t+1):
        t+=1
    return t


def records(x,limit):
    y=x
    s=q=best=0
    for d in range(1,limit+1):
        q+=y%2
        y=(3*y+1)//2 if y%2 else y//2
        s=d-2*q
        if s>best:
            best=s
            yield d,s,y,q


def check_majority():
    def peak(x):
        k=critical(x.bit_length()-1)
        return max((s for _,s,_,_ in records(x,k+3)),default=0)
    for x in range(1,2049):
        y=(3*x+1)//2 if x%2 else x//2
        s=1-2*(x%2)
        D=int(x%2==1 and peak(y)==0)
        assert peak(x)==s+peak(y)+D


def replay():
    assert F(1,6)<LOSS<F(1,5) and RATIO<F(5,4)
    assert tree(1)==(74,481,[(45,897,22)])
    assert tree(2)==(11,16,[])
    assert critical(6)==28
    assert list(records(127,100))==[(31,1,1,15)]
    assert (45,1,1,22) in records(897,100)
    total=0
    for n in range(14):
        k=critical(n)
        for x in range(2**n,2**(n+1)):
            for d,s,y,q in records(x,3*k+60):
                assert F(2**d*y,3**q*x)<=RATIO
                assert 4**d * 3**(s-1)<4**n*3**d*F(4,3)**3
                assert d<=k+3
                if d>=k:
                    assert y==1
                if d>k:
                    assert s==1
                total+=1
    print("497 reverse nodes and",total,"ordinary records checked")


if __name__=="__main__":
    assert __debug__
    replay()
    check_majority()
