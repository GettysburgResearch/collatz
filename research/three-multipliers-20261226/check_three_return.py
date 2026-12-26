"""Exact local induction and full synthetic YES/NO replays for ThreeUnitReturn.
Requires check_three_units.py in this directory and Python 3.10+.
"""
from bisect import bisect_right
from check_three_units import block,T


def direct(x,e):
    if e==2 and x%12==11:
        return 2
    if e==5 and x%12==11:
        return -2
    if e==3:
        if x%12==7 and x%9 in (1,4):
            return 2
        if x%12==11 and x%9==2:
            return -2
    return 0


def mate(x,e):
    y=[a for a in [x-2,x,x+2] if direct(a,e) and x in (a,a+direct(a,e))]
    assert len(y)<=1
    if not y:return x
    a=y[0]
    return 2*a+direct(a,e)-x


def inv(x,e):
    if x%3==0 or e<0:
        return False
    if e==0:return x%2==0 and x%9 in (2,8)
    if e==1:return x%2==0
    if e==2:return x%3==2
    if e==3:return x%2==0 or x%9 in (1,4,2)
    return True


def local():
    total=0
    for e in range(7):
        for x in range(36,72):
            y=mate(x,e)
            assert mate(y,e)==x and abs(x-y)<=2 and (x%2 or x==y)
            if inv(x,e):
                assert inv(T(y),e+3-5*(x%2)),(e,x,y)
                total+=1
    assert 3**(8*5+3*128)<2**(8*5+5*128-5)
    print('7 excess cases including all e>=6, 36 classes each, valid induction cases',total)


def launch(b,p,N):
    v=int('10'+'0'+str(b)+'0'*(p-4),2)
    y=(1<<(N-3))+4*v+1
    zs=[y]
    for t in range(p-1 if b else p**2):
        zs.extend(block(zs[-1],b if t<p-1 else 0)[1:])
    return [6*z-1 for z in zs]


def trial():
    p=32
    N=8*p**2+1
    a=8*(p-1)
    B=6<<(N-3)
    radius=1<<(150*p)
    an=B*3**(a+1)
    intervals=[]
    for t in range(1,128*p):
        for e in (2,3,5):
            q,rem=divmod(3*t-e,5)
            if rem or q<0:continue
            u=an*3**q
            k=a+1+t
            low=-((-u)>>k)-radius
            high=(u>>k)+radius
            intervals.append((low,high,e))
    intervals.sort()
    for v,w in zip(intervals,intervals[1:]):
        assert v[1]+4<w[0]
    starts=[v[0] for v in intervals]
    def returning(x):
        i=bisect_right(starts,x)-1
        if i<0:return x
        l,h,e=intervals[i]
        if x>h:return x
        y=mate(x,e)
        return y if l<=y<=h else x
    paths=[launch(b,p,N) for b in (0,1)]
    swaps={}
    for path in paths:
        for x in path:
            assert all(returning(y)==y for y in (x-2,x,x+2))
        for x,y in zip(path,path[1:]):
            h=(2*y-1)//3
            assert abs(x-h)<=2 and T(h)==y
            assert x not in swaps and h not in swaps
            swaps[x]=h
            swaps[h]=x
    def pi(x):
        y=returning(x)
        if y!=x:
            assert x not in swaps
            return y
        return swaps.get(x,x)
    for b,path in enumerate(paths):
        assert path[0].bit_length()==N
        x=path[0];drop=None;odd=0
        for t in range(N):
            if t<len(path):assert path[t]==x
            if b and a<t<=a+128*p:
                excess=3*(t-a-1)-5*odd
                assert inv(x,excess)
                assert pi(x)==mate(x,excess)
                odd+=x%2
            h=pi(x)
            assert pi(h)==x and abs(h-x)<=2
            x=T(h)
            if x<path[0] and drop is None:drop=t+1
            if b and t==a+128*p:
                assert x<path[0]
                break
        assert bool(drop)==bool(b)
        print('YES' if b else 'NO ',N,'bits, step count',t+1,'first drop',drop)
    print('intervals',len(intervals),'nontrivial launch swaps',sum(a!=b for a,b in swaps.items())//2)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    local()
    trial()
