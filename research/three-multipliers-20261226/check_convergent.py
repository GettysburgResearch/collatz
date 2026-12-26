"""Finite arithmetic checks for Convergent.md. No dependencies outside this folder."""
from math import gcd
from check_constant import T, stream
from check_three_formulas import tau

words=('110000101011111','111101010000111','1111101011100011111')
u=(81699,81711,121887)
c=(49085,49085,1111967)
M=(1<<22)*3**15
E=39366
G=3**14;J=1<<19
g=3**9;H=1<<15
edits=(7,31,47,59,71,79,91,95)


def small():
    def cand(x):
        for i in range(1,6):
            if 3**stream(x,i)[0].count('1')<2**i:return False
        return x%3!=0
    assert tuple(x for x in range(96) if cand(x))==edits
    change={}
    def F(x):
        return T(change.get(x,x))
    bound=65536
    for x in range(17,bound+1):
        if not x%3 or tau(x) is not None:continue
        r=x%96
        p=x-r+9+12*edits.index(r)
        assert p%12==9 and 2<=abs(p-x)<=14 and x not in change and p not in change
        change[x]=p;change[p]=x
        assert F(F(x))<x
    resolved={1}
    for x in range(2,bound+1):
        y=x;path=set()
        while y not in resolved:
            assert y not in path
            path.add(y)
            y=F(y)
        resolved.update(path)
    print('Finite background',len(change)//2,'pairs, all launches through',bound,'reached 1')


def grids():
    assert 9*M<2**49 and 2*G*g**6<J*H**6 and 2*g>H and G>3*J
    assert gcd(E,19)==1
    for v,r in ((1,38961),(5,36508)):
        assert (v*pow(2,r,3**10)-49085)%3**10==0
    assert pow(2,E,3**10)==1
    rs=[]
    for i,w in enumerate(words):
        assert u[i]%12==3 and stream(u[i],len(w))==(w,c[i])
        assert (c[2]-c[i])%(3**(w.count('1')+1))==0
        for j,p in enumerate(words):
            assert i==j or not w.startswith(p)
            for a in words+('0'*19,):
                for k in range(1,len(w)):
                    h=(w+a)[k:k+len(p)]
                    assert h!=p[:len(h)]
    for i in range(1,20):
        assert 3**words[2][:i].count('1')>2**i
    for suffix in ('000','010'):
        for w in words:
            h=w+suffix
            z=0
            for j,val in enumerate(h):
                if str(stream(z,j)[1]%2)!=val:z+=1<<j
            r=z+(1<<len(h))*(((c[2]-z)*pow(1<<len(h),-1,3**15))%3**15)
            assert stream(r,len(h))[0]==h and r%3==2
            rs.append(r)
    assert len(set(rs))==6
    print('Grids',rs)
    return rs


def up(n,d,i):
    return B[i]-((d*B[i]-n)//(M*d))*M


def low(n,d,i):
    return B[i]+((n-d*B[i])//(M*d))*M


def tiny(P):
    a=P*P+P
    D=6*a
    b=6*P+(6-6*P)%19
    k=D+b
    top=15*k+19*a
    den=3**(9*k+14*a)
    for R in range(18*a,13*a,-1):
        v=c[0]*pow(pow(2,R,3**10),-1,3**10)%3**10
        if v%2==0:v+=3**10
        Z=v<<R
        m=(Z<<top)//den
        n=m.bit_length()
        if 19*P+15*b+19<n<=19*a and n%19==0 and 4*m<7<<(n-1):
            return P,a,D,b,k,R,v,Z,n
    raise AssertionError('try another small schedule')


def pilot(P):
    P,a,D,b,k,R,v,Z,n=tiny(P)
    assert (-15*b)%19==5 and words[2][5]=='0' and Z%3**10==c[0]
    print('P',P,'N',n,'R',R,'terminal odd part',v,'a,D,b',a,D,b)
    # Centers for every stage. Only the pilot is enumerated.
    num=Z<<(15*k+19*a)
    den=3**(9*k+14*a)
    main=[(Z<<(15*j),g**j) for j in range(k+1)]
    start_no=main[D]
    early=[(start_no[0]<<(19*(a-P)+15*j),start_no[1]*G**(a-P)*g**j)
           for j in range(b+1)]
    pairs={};out={};avoid=set()
    def edge(x,y,i):
        w=words[i%3]
        m,r=divmod(y-c[i%3],3**w.count('1'))
        assert not r
        p=u[i%3]+(m<<len(w))
        assert x%M==B[i] and p%12==3 and abs(p-x)<3*M
        if x in out:assert out[x]==y
        else:
            assert x not in pairs and p not in pairs
            pairs[x]=p;pairs[p]=x;out[x]=y
        z=p
        for j,b0 in enumerate(w):
            assert str(z%2)==b0
            if j:avoid.add(z)
            z=T(z)
        assert z==y
        return y
    def descend(x,i,L,centers,last):
        for j in range(L,0,-1):
            q,r=divmod(x-up(*centers[j],i),M)
            assert not r and q>=0 and q*g**(j-1)<H**(j-1)
            h=(i//3)*3+q%2
            y=up(*centers[j-1],h)+M*(g*q//H) if j>1 else last
            x=edge(x,y,i);i=h
        return x
    launches=[]
    for yes in (0,1):
        x=up(num,den,2)+M*(1+yes)
        assert x.bit_length()==n
        launches.append(x)
        # Two fixed bit streams model the 0 and 1 circuits.
        for t in range(P if yes else a):
            if yes and t==P-1:
                y=up(G*x,J,3)
            elif t==a-1:
                y=up(G*x,J,0)
            else:
                y=low(G*x,J,2)+M*int(yes and t<P-1)
            x=edge(x,y,2)
        if yes:
            x=descend(x,3,b,early,up(*early[0],5))
            for i in range(a-P):
                y=up(early[0][0]*G**(i+1),early[0][1]*J**(i+1),5) if i+1<a-P else up(*main[D],0)
                x=edge(x,y,5)
            assert x==up(*main[D],0)
        x=descend(x,0,D if yes else k,main,Z)
        assert x==Z
    assert not (avoid & set(pairs))
    print('Pairs in simultaneous pilot',len(out),'distinct interior states',len(avoid))
    for yes,X in enumerate(launches):
        x=X;drop=None;par=None
        T0=19*a+15*k
        for j in range(1,T0+1):
            x=T(pairs.get(x,x))
            if x<X and drop is None:drop=j
            if j==n:par=x%2
        assert x==Z and par==1-yes and (drop<=n)==bool(yes)
        print('YES',yes,'drop',drop,'parity',par,'terminal time',T0)
        assert x>>R==v
        x=v
        for _ in range(2000):
            if x==1:break
            x=T(x)
        assert x==1


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    small()
    B=grids()
    pilot(12)
