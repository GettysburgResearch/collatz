"""Shared-word tests for AllFour.md. Uses check_constant.py in this folder.
Python 3.10+. The finite two-schedule pilot uses a small multiple of a power
of two and a known test switch, not the asymptotic tower of the proof.
"""
from math import gcd
from check_constant import W as BASE,T,stream


def cylinder(w):
    k=len(w)
    a=3**w.count('1')
    b=0
    for i,d in enumerate(w):
        if d=='1':b=3*b+(1<<i)
    u=(-b*pow(a,-1,1<<k))%(1<<k)
    c=(a*u+b)>>k
    assert stream(u,k)==(w,c)
    return u,c


def words(n):
    if not n:
        return BASE
    q=8*n; k=11*n; m=0
    while 3**q>=1<<k:
        q+=6; k+=10; m+=1
    assert m>=2
    v=next(x for x in range(5,11) if (11*(n+x)+10*(m-1))%6==1)
    tail=BASE[2]*n+BASE[0]*(m-1)
    return BASE[0]+tail,BASE[1]+tail,BASE[2]*v+tail


def local(n):
    W=words(n)
    k,k1,kc=map(len,W)
    q,q1,qc=[w.count('1') for w in W]
    assert (k,q)==(k1,q1)
    assert (3**q<<10)>=(729<<k) and 3**q<1<<k
    assert 3**qc>3<<kc and gcd(kc,6)==1
    assert (k*qc-q*kc)%2==0 and k*qc>q*kc
    a=1
    for j,d in enumerate(W[2]):
        if d=='1':a*=3
        assert a>(1<<(j+1))
    U,C=zip(*(cylinder(w) for w in W))
    assert C[0]==C[1] and (C[2]-C[0])%3**q==0 and C[0]%3
    M=(1<<max(k+3,kc+2))*3**qc
    grids={}
    for i,w in enumerate(W):
        for schedule in (0,1):
            mark=(('010','011') if i<2 else ('01','00'))[schedule]
            u=cylinder(w+mark)[0]
            s=1<<(len(w)+len(mark))
            grid=u+s*(((C[2]-u)*pow(s,-1,3**qc))%3**qc)
            assert 0<=grid<M and grid%(3**qc)==C[2]%(3**qc)
            assert stream(grid,len(w+mark))[0]==w+mark
            grids[schedule,i]=grid
        for j,v in enumerate(W):
            if i!=j:assert not w.startswith(v)
            for tail in W+('0'*kc,):
                pair=w+tail
                for t in range(1,len(w)):
                    part=pair[t:t+len(v)]
                    assert part!=v[:len(part)]
    assert len(set(grids.values()))==6
    print('symbol repeat',n,'word lengths',k,kc,'spacing bits',M.bit_length())
    return W,U,C,M,grids


def trial():
    W,U,C,M,grid=local(0)
    assert 9*M<2**29
    B,R,u,a,s=36,24,521,96,335
    Z=u<<R
    assert Z%729==107
    r=3**(8*a+6*s)<<B
    k=11*a+10*s
    assert abs(r-(Z<<k))*8<M<<k
    def near(schedule,i,t,j):
        z=grid[schedule,i]
        p=3**(8*t+6*j)<<B
        d=1<<(11*t+10*j)
        return z+M*((p-z*d+(M*d)//2)//(M*d))
    edges=[];heads=[]
    for h in (0,1):
        xs=[(near(h,2,t,0),2) for t in range(a)]
        xs.extend((near(h,0,a,j),0) for j in range(s))
        last=Z if h else near(h,0,a,s)
        heads.append((xs[0][0],last))
        for (x,i),y in zip(xs,[v[0] for v in xs[1:]]+[last]):
            edges.append((x,i,y))
    pairs={}
    for x,i,y in edges:
        scale=3**W[i].count('1')
        m=1<<len(W[i])
        assert abs(y*m-x*scale)<=(m+scale)*M
        z,r=divmod(y-C[i],scale)
        assert r==0
        h=U[i]+m*z
        assert x not in pairs and h not in pairs and abs(h-x)<3*M
        assert abs(T(h)-T(x))<2**28 and (T(h)-T(x))%(3*2**9)==0
        pairs[x]=h; pairs[h]=x
    def action(x):
        return T(pairs.get(x,x))
    for x,i,y in edges:
        for _ in W[i]:x=action(x)
        assert x==y
    for x,y in heads:
        for _ in range(k):x=action(x)
        assert x==y
    x=Z
    for i in range(10000):
        if x==1:break
        x=action(x)
    assert x==1 and action(1)==2 and action(2)==1
    print('overlaid P/H grid edges',len(edges),'terminal',Z,'reached 1 after',k+i,'steps')


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    trial()
    for n in (1,2,3,5,10,25):
        local(n)
