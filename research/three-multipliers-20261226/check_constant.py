"""Exact checks for ConstantCorrection.md. Requires Python 3.10+.

The two full deadline replays use the d=2, P=16 schedule. The small pilot
includes the genuine power terminal. It checks the arithmetical path of
each prescribed edge, and does not enumerate the globally sparse map.
"""
W = ("1010010111", "1100110011", "11101110011")
U = (145,147,487)
C = (107,107,1565)
K = tuple(map(len,W))
Q = tuple(w.count('1') for w in W)
M = (1<<13)*3**8
Gnum,Gden = 6561,2048
gnum,gden = 729,1024


def T(x):
    return (3*x+1)//2 if x&1 else x//2


def stream(x,n):
    s=[]
    for _ in range(n):
        s.append(str(x&1))
        x=T(x)
    return ''.join(s),x


def grids():
    residues = []
    for t,w in enumerate(W):
        assert stream(U[t],len(w))==(w,C[t])
        pre = min(a for a in range(1,1<<13,2)
                  if stream(a,len(w)+2)[0]==w+'01')
        residues.append(pre+(1<<13)*(((1565-pre)*pow(1<<13,-1,6561))%6561))
    assert gden>gnum>gden//2 and Gnum>3*Gden
    assert 2*Gnum*gnum**8<Gden*gden**8
    assert 9*M<2**29 and (1565-107)%729==0
    assert pow(2,117,729)==107 and pow(2,486,729)==1
    for i in range(1,K[2]+1):
        assert 3**W[2][:i].count('1')>2**i
    tests=0
    for i,w in enumerate(W):
        for j,b in enumerate(W):
            if i!=j:
                assert not w.startswith(b)
            for a in W+('0'*11,):
                for r in range(1,len(w)):
                    s=(w+a)[r:r+len(b)]
                    assert s!=b[:len(s)]
                    tests+=1
    print('grid residues',residues,'interior tests',tests)
    return residues


def up(n,d,i):
    return RHO[i]-((RHO[i]*d-n)//(M*d))*M


def low(n,d,i):
    return RHO[i]+((n-RHO[i]*d)//(M*d))*M


def hist(y,j):
    a=y*Gden**j
    b=Gnum**j
    x=low(a,b,2)
    if 2*(a-b*x)>b*M:
        x+=M
    assert 2*abs(a-b*x)<b*M
    return x


def schedule(p):
    f=(3**(56*p)).bit_length()-1
    r=next(r for r in (117+486*(p**2+z) for z in range(11))
           if (r+91*p-f)%11==0)
    return r,r+91*p-f


def growth(x,e):
    return low(Gnum*x,Gden,2)+M*e


def X(r,j,i,u):
    return up((1<<r)*gden**j,gnum**j,i)+M*u


def edge(x,i,y,advance=False):
    assert x%M==RHO[i]
    m=1<<K[i]; a=3**Q[i]
    assert abs(m*y-a*x)<=(m+a)*M
    z,rem=divmod(y-C[i],a)
    assert rem==0
    partner=U[i]+m*z
    assert abs(x-partner)<3*M and (x-partner)%1024==0
    if not advance:
        return
    assert stream(partner,K[i]+2)[0]!=W[i]+'01'
    w,t=stream(partner,K[i])
    assert (w,t)==(W[i],y)
    if i==2:
        u=partner
        for _ in W[i]:
            u=T(u)
            assert u>x


def finite_tables():
    total=0
    for p in (2,4,8,16,32,64):
        r,n=schedule(p)
        assert n%11==0 and n>r and n>91*p
        a=up(1<<(r+91*p),3**(56*p),2)
        for x0 in (a+M,a+M*(1<<p)):
            assert x0.bit_length()==n
            for bit in (0,1):
                x=x0
                for _ in range(p-1):
                    x=growth(x,bit)
                y=up(Gnum*x,Gden,0)
                u,rem=divmod(y-X(r,8*p,0,0),M)
                assert rem==0 and 0<=u*gnum**(8*p-1)<gden**(8*p-1)
    for j in range(1,32):
        past=set()
        count=-(-gden**(j-1)//gnum**(j-1))
        for u in range(count):
            dest=(u%2,(u*gnum)//gden)
            assert dest not in past
            past.add(dest)
            if j>1:
                assert dest[1]*gnum**(j-2)<gden**(j-2)
            else:
                assert u==0
            total+=1
    print('parameters through P=64, contracting indices tested',total)


def pilot(answer):
    p=16
    r,n=schedule(p)
    # The one gate input uses 10 (unary one), then 00/01 for a constant,
    # two zero 4-bit pointers and four trailing zeros. Later gates copy it.
    v=int('10'+'0'+str(answer)+'0'*12,2)
    x0=up(1<<(r+91*p),3**(56*p),2)+M*(v+1)
    assert x0.bit_length()==n
    recorded=[x0]; x=x0
    bits=[answer]*(p-1)
    for b in bits:
        y=growth(x,b)
        edge(x,2,y,True)
        recorded.append(y); x=y
    recovered=[hist(x,p-1-i) for i in range(p)]
    assert recovered==recorded
    assert [(a-growth(b,0))//M for b,a in zip(recovered,recovered[1:])]==bits
    assert (recovered[0]-up(1<<(r+91*p),3**(56*p),2))//M-1==v
    if not answer:
        for t in range(p-1,n//11):
            y=growth(x,0)
            edge(x,2,y,True)
            x=y
        for i in range(p):
            assert hist(x,n//11-i)==recorded[i]
        assert x%2==1 and x>x0
        print('NO  length',n,'growth edges',n//11,'no drop, final odd')
    else:
        j=8*p; i=0
        y=up(Gnum*x,Gden,0)
        edge(x,2,y,True)
        u=(y-X(r,j,0,0))//M; x=y
        while j:
            assert x==X(r,j,i,u) and 0<=u*gnum**(j-1)<gden**(j-1)
            a,b=u%2,(u*gnum)//gden
            y=X(r,j-1,a,b) if j>1 else 1<<r
            edge(x,i,y,True)
            x=y; i,u=a,b; j-=1
        assert x==1<<r and x<x0
        x>>=n-91*p
        assert x==1<<((3**(56*p)).bit_length()-1)
        assert x%2==0
        print('YES length',n,'terminal exponent',r,'strict drop, final even')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Keep assertions enabled')
    RHO=grids()
    finite_tables()
    pilot(1)
    pilot(0)
