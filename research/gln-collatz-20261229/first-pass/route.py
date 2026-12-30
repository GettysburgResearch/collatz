"""Build ordinary integer examples of Pairs §6. Standard Python 3.10+.
This code uses the three regular tiles and the terminal tile, hence is
not designed for very short lengths or gaps with extreme 2-adic valuation.
"""
from functools import lru_cache
from itertools import combinations
from argparse import ArgumentParser

@lru_cache(None)
def words(a,b):
    # Store bits in time order, first departure in the low bit.
    ans={}
    for s in combinations(range(a),b):
        w=N=0
        for i in s:
            w+=1<<i
            N=3*N+(1<<i)
        ans[N]=w
    return ans

def tiling(n,k):
    for r in range(6):
        x,y=n-13*(r+1),k-5-8*r
        i,j=11*x-17*y,16*y-10*x
        if min(i,j)>=0 and i%6==0 and j%6==0:
            return [(16,10)]*(i//6)+[(13,8)]*r+[(17,11)]*(j//6)+[(13,5)]
    raise ValueError("choose a larger near-critical length with the same gaps")

def pair_for_tile(a,b,diff):
    d=words(a,b)
    for x,u in d.items():
        if x-diff in d:return u,d[x-diff]
    raise ValueError("residual outside the certificate")

def odd_pair(n,k,t):
    assert t%2
    tiles=tiling(n,k)
    scales=[(1<<a,3**b) for a,b in tiles]
    # Twice the permitted radius. Excess E is from Tiles.cpp.
    bonus={16:51740,17:93642,13:7953}
    width=[0]*len(tiles)
    rem=[0]*len(tiles)
    w=0
    tail=1
    for i in reversed(range(len(tiles))):
        a,b=tiles[i]
        P,Q=scales[i]
        if i+1<len(tiles):
            w=2*bonus[a]*tail+P*w
        width[i]=w
        rem[i]=tail
        tail*=Q
    if abs(t)*2>9*tail+width[0]:
        raise ValueError("choose a larger near-critical length for this gap")
    U=V=z=0
    for i,(a,b) in enumerate(tiles):
        if i==len(tiles)-1:
            u,v=pair_for_tile(a,b,t)
        else:
            P,Q=scales[i]
            q=rem[i]
            # Choose 2*P*lambda by projecting 2t to the allowed interval.
            d=P*width[i+1]
            y=2*t-min(d,max(-d,2*t))
            j0=(t*pow(q,-1,P))%P
            R=j0+P*((y-2*q*j0+q*P)//(2*q*P))
            assert R%2==1 and abs(R)*2<=P+9*Q+2*bonus[a]
            r=(t-q*R)//P
            D=words(a,b)
            for j in range(-4,5):
                if (r-j*q)%2==0:continue
                diff=R+j*P
                hit=next(((u,D[x-diff]) for x,u in D.items() if x-diff in D),None)
                if hit is not None:
                    u,v=hit
                    t=r-j*q
                    break
            else:raise AssertionError("tile table failed")
        U+=u<<z
        V+=v<<z
        z+=a
    return U,V

def N(w):
    x=0
    while w:
        y=w&-w
        x=3*x+y
        w-=y
    return x

def pair(n,k,t):
    if t==0: return (2**k-1,)*2
    r=(t&-t).bit_length()-1
    if r>=n:raise ValueError("nonzero difference divisible by 2^n")
    b=(r*k+n//2)//n
    u,v=odd_pair(n-r,k-b,t>>r)
    u,v=((x<<r)+(1<<b)-1 for x in (u,v))
    assert u.bit_count()==v.bit_count()==k
    assert N(u)-N(v)==t
    return u,v

def walk_word(x,n):
    w=0
    for i in range(n):
        if x%2:
            w+=1<<i
            x=(3*x+1)//2
        else:x//=2
    return x,w

def construct(n,k,gaps):
    A,B=2**n,3**k
    U=V=0
    for i,(h,j) in enumerate(zip(gaps,gaps[1:])):
        if h==0 and j: raise ValueError("a merged pair must stay merged")
        v,u=pair(n,k,A*j-B*h)
        U+=u<<(n*i)
        V+=v<<(n*i)
    m=len(gaps)-1
    modulus=A**m
    x=(-N(U)*pow(B**m,-1,modulus))%modulus
    if x<1 or x+gaps[0]<1:x+=modulus
    a,b=x,x+gaps[0]
    for i,j in enumerate(gaps[1:]):
        a,u=walk_word(a,n)
        b,v=walk_word(b,n)
        assert b-a==j and u.bit_count()==k and v.bit_count()==k
        assert (U>>(n*i))%A==u and (V>>(n*i))%A==v
    return x

if __name__=='__main__':
    parser=ArgumentParser()
    parser.add_argument('--n',type=int,default=493)
    parser.add_argument('--k',type=int,default=311)
    parser.add_argument('gaps',nargs='*',type=int,default=[1,-2,3,1,-1,0])
    args=parser.parse_args()
    x=construct(args.n,args.k,args.gaps)
    print('steps per block',args.n,'odd steps per arm per block',args.k)
    print('gaps verified',args.gaps)
    print('launch bit length',x.bit_length())
    print('x =',hex(x))
