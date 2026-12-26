"""Check two broadcast reductions on literal integers. Python 3.10+, no packages.
Search is NOT needed to find the answers. Circuit evaluation is only in check().
"""
from itertools import combinations_with_replacement,product
from functools import lru_cache
from math import comb


def labels(v):
    # Short B3 sets for the pilot instead of the large asymptotic formula.
    a=[0]
    for _ in range(1,v):
        for k in range(a[-1]+1,10**5):
            b=a+[k]
            w=list(map(sum,combinations_with_replacement(b,3)))
            if len(set(w))==len(w):break
        else:raise ValueError('Use the formula in the note for large instances')
        a=b
    return a


def arrange(graph,stretch=4):
    # graph: () for source, (i,) for NOT, (i,j) for NOR
    g=len(graph)
    assert stretch%2==0 and stretch>=4 and len(graph[-1])==1
    a=labels(g)
    h=64*((a[-1]*stretch+64)//64)-1
    t=[h-stretch*(a[-1]-x) for x in a]
    assert t[0]>=0 and h%64==63
    edges=[];paired=set()
    for i,row in enumerate(graph):
        assert len(set(row))==len(row)<=2 and all(0<=s<i for s in row)
        children=[j for j,w in enumerate(graph) if i in w]
        assert len(children)<=2
        if len(children)==2:
            p,q=children
            assert graph[p]==graph[q]==(i,)
            paired.add(t[p]+t[q]-t[i])
        edges.extend(t[i]-t[s] for s in row)
    assert len(set(edges))==len(edges) and min(edges)>=stretch
    return h,tuple(t),tuple(sorted(edges)),paired


def residue(d,p,m):
    """d/p modulo the power of two m."""
    return d*pow(p,-1,m)%m


def coeffs_A(graph,data,H,t,paired,A):
    p0,p1,p2=A+2,4*A+8,A+32
    w=p2-p1
    co=[-2*p1 if j in paired else -p1 for j in range(H)]
    for idx,j in enumerate(t[:-1]):
        co[j]=w-p1
        if not graph[idx] and not data[idx]:co[j]-=w
    return co


@lru_cache(None)
def multiplier(H,D):
    M=1<<(7*H+6)
    A=3
    for j in range(H+5):
        q=residue(128,A*A,M*2)
        S=sum(pow(q,d,2*M) for d in D)%(2*M)
        nxt=(3+(8-A)*(S//2))%M
        if nxt==A: break
        A=nxt
    else:raise AssertionError('contraction')
    assert (2*(A-3)-(8-A)*S)%(2*M)==0
    assert (A-3)%(1<<(7*min(D)-1))==0
    assert (A-3)%(1<<(7*min(D)))!=0
    return A


def lagrange(D,bits):
    """Independent truncated Lagrange formula for small precisions."""
    M=1<<bits
    phi=[0]+[(1<<(j-1)) if j in D else 0 for j in range(1,bits//6+2)]
    # [u^j] P(u)^m
    from fractions import Fraction
    v=Fraction(3)
    table=[[1]+[0]*(len(phi)-1)]
    for m in range(1,len(phi)):
        prev=table[-1]
        table.append([sum(phi[k]*prev[j-k] for k in range(1,j+1))
                      for j in range(len(phi))])
    for j in range(1,len(phi)):
        for a in range(j):
            for b in range(j-a):
                c=a+b+1
                v+=Fraction(5*64**j*comb(2*j-2,a)*comb(2*j+b-1,b)*(-8)**b*
                            table[c][j],c*3**(2*j+b))
    assert v.denominator%2
    return residue(v.numerator,v.denominator,M)


def eval_sum(co,q,M):
    x=0
    for c in reversed(co):x=(q*x+c)%M
    return x


def T(x,A=3):
    return (A*x+1)//2 if x&1 else x//2


def G(x,B):
    return (3*x+(1 if x%4==1 else B))//2 if x&1 else x//2


def tailbit(x,kind):
    if kind=='A':
        for _ in range(5):x=T(x)
    else:
        for _ in range(7):x=G(x,-1)
    return x%2


def good(s,kind):
    gap=23 if kind=='A' else 1
    return (kind=='A' or s%4==0) and tailbit(s,kind) and not tailbit(s-gap,kind)


def construct(graph,data,kind,stretch=4):
    H,t,D,paired=arrange(graph,stretch)
    if kind=='A':
        n=7*H+5;M=1<<(n+1)
        A=multiplier(H,D)
        q=residue(128,A*A,M)
        co=coeffs_A(graph,data,H,t,paired,A)
        ref=residue(eval_sum(co,q,M),A*A,M)
        low=ref% (1<<(7*H))
        for c in range(16,32):
            x=low+(c<<(7*H))
            s=((x-ref)//(1<<(7*H))*pow(A,2*H,64))%64
            if good(s,kind):return x,A,H,t,s
    elif kind=='B':
        n=5*H+8;M=1<<n
        q=residue(32,3,M)
        B=(1<<(n+11))+(-1-16*sum(pow(q,d-1,M) for d in D))%M
        # Coefficients are in units of 1/3.
        co=[-2 if j in paired else -1 for j in range(H)]
        for j in range(0,H,2):
            co[j]=(2 if j<H-1 else -1)+3*sum(d<=j for d in D)
        for i,j in enumerate(t[:-1]):
            co[j]=2 if graph[i] or data[i] else -1
        # The seven-step tail sees pulses one slot beyond H. These all
        # come from forced even-row firings. Cancel that known count.
        co.extend((0,3*len(D)))
        ref=residue(2*eval_sum(co,q,M)-3*B,9,2*M)
        low=ref%(1<<(1+5*H))
        assert low%4==3
        for c in range(64,128):
            x=low+(c<<(1+5*H))
            s=((x-ref)//(1<<(1+5*H))*pow(3,H+1,256))%256
            if good(s,kind):return x,B,H,t,s
    raise AssertionError('No launch')


def check(graph,data,kind,stretch=4,verbose=False):
    x,param,h,t,s=construct(graph,data,kind,stretch)
    n=x.bit_length()
    ans=[]
    for i,inc in enumerate(graph):
        ans.append(not any(ans[j] for j in inc) if inc else bool(data[i]))
    y=x;lo=None
    if kind=='A':
        k=7;offset=0
        assert n==k*h+5
    else:
        k=5;offset=1
        assert n==k*h+8
    bitlog=[]
    for i in range(n):
        if i==offset+k*h:
            expected=(s-(not ans[-1])*(23 if kind=='A' else 1))
            assert (y-expected)%(64 if kind=='A' else 256)==0
            if kind=='B':assert x<y<4*x and lo>x
        bitlog.append(y%2)
        if kind=='A':
            y=T(y,param)
        else:
            assert n-10<=y.bit_length()<=n+18
            y=G(y,param)
        lo=y if lo is None else min(lo,y)
    for j in range(h):
        w=bitlog[offset+k*j:offset+k*(j+1)]
        assert sum(w)==(2 if kind=='A' else 1)
    for i,j in enumerate(t[:-1]):
        w=bitlog[offset+k*j:offset+k*(j+1)]
        assert w[1]==ans[i]
    assert y%2==ans[-1]
    if kind=='B':assert (lo<x)==ans[-1]
    if verbose:print(kind,'length',n,'slots',t,'parameter bits',param.bit_length(),
                     'answer',int(ans[-1]),'descent',int(lo<x))
    return n


def main():
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    for k,m,u,kind in [(5,64,57,'A'),(7,256,1,'B')]:
        hits=[v for v in range(m) if good(u*v,kind)]
        gaps=[y-x for x,y in zip(hits,hits[1:]+[m+hits[0]])]
        print(kind,'good positions',hits,'max gap',max(gaps))
        assert max(gaps)<=m//4
        assert all(any(good(b+u*c,kind) for c in range(m//4,m//2)) for b in range(m))
    for D in [(4,),(4,12),(4,8,12,16)]:
        assert multiplier(63,D)%2**192==lagrange(D,192)
    print("Three checks of the Lagrange formula modulo 2^192")
    examples=[
        ((),(0,)),
        ((),(),(0,1),(2,)),
        ((),(0,),(0,),(1,2),(3,)),
        ((),(),(0,),(0,),(1,2),(3,4),(5,)),
        ((),(),(0,),(0,),(1,),(1,),(2,4),(3,5),(6,7),(8,))
    ]
    for kind in ['A','B']:
        count=peak=0
        for graph in (examples[:3] if kind=='A' else examples):
            l=sum(1 for inc in graph if not inc)
            for x in product((0,1),repeat=l):
                for stretch in (4,8) if len(graph)<5 else (4,):
                    size=check(graph,x,kind,stretch,graph==examples[1] and stretch==4)
                    peak=max(peak,size);count+=1
        print(kind,'full integer cases',count,'largest input bits',peak)


if __name__=='__main__':main()
