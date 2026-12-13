"""Kummer traces by discrete logs and direct F_2^r arithmetic."""
from math import gcd
from itertools import combinations

def words(n,k):
    for ix in combinations(range(n),k):
        c = sum(2**i*3**(k-j-1) for j,i in enumerate(ix))
        yield ix,c

def mul(a,b,f):
    m=f.bit_length()-1
    z=0
    while b:
        if b&1:
            z ^= a
        a <<= 1
        if a>>m:
            a ^= f
        b >>= 1
    return z

def generator(f):
    x=1
    result=[]
    for _ in range(2**(f.bit_length()-1)-1):
        result.append(x)
        x=mul(x,2,f)
    assert x==1 and len(set(result))==len(result) and 0 not in result
    return result

def check():
    # D=5, Q=16, generator of F_16 realized inside F_256 too.
    # D=13, Q=4096. Other clocks below need no field construction.
    fields=0
    for n,k,Q,s,poly in [(2,1,16,1,0x13),(4,2,8,1,0xb),(3,1,16,1,0x13),(3,1,16,2,0x11d),
                         (4,1,4096,1,0x1053),(5,3,16,2,0x11d)]:
        D=2**n-3**k
        assert (Q-1)%D==0
        G=generator(poly)
        M=len(G)
        assert M==Q**s-1
        A=G[M//(Q-1)]
        for ix,C in words(n,k):
            hits=0
            for x in G:
                y=x
                for j in range(n):
                    if j in ix:
                        y=mul(mul(mul(y,y,poly),y,poly),A,poly)
                    y=square_root(y,poly)
                hits+=x==y
            assert hits==D*int(s%(D//gcd(D,C))==0)
            fields+=1
    print('field cases',fields)
    checked=0
    for n in range(2,15):
        for k in range(1,n):
            D=2**n-3**k
            if D<=0:
                break
            for ix,C in words(n,k):
                d=D//gcd(C,D)
                for s in (1,2,3,5,7,11,d,d*2,d+1):
                    a,r=divmod(s*C,D)
                    assert (r==0)==(s%d==0)
                    if r==0:
                        a=a//(s//d)
                        v=a
                        for i in range(n):
                            assert v%2==(i in ix)
                            v=(3*v+d if v%2 else v)//2
                        assert v==a
                    checked+=1
    print('divisibility and orbit checks',checked)

def square_root(y,poly):
    for _ in range(poly.bit_length()-2):
        y=mul(y,y,poly)
    return y

if __name__=='__main__':
    check()
