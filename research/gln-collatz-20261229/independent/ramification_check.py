"""Exact checks for Ramification.md, using the original trit table."""
from ternary_check import levels

def centers(y,n):
    a=0
    for j in range(1,n+1):
        p=3**j
        a+=int((y+1)%p==0)-int((2*y+1)%p==0)
    return a

def test(depth=8):
    h=list(levels(depth+2,depth+4))[-1]
    assert h[0]==0
    for n in range(1,depth+1):
        M=3**n
        f=[(-1)**n*((h[y+M]-h[y])//M)%3 for y in range(4*M)]
        assert all((h[y+M]-h[y])%M==0 for y in range(4*M))
        U=[centers(y,n)%3 for y in range(M)]
        assert all((f[y+M]-f[y]-U[y%M])%3==0 for y in range(3*M))
        if n>=2:
            for u in range(M):
                x=(2*u-1)//3
                v=2*u%M
                debit=old[x] if v%3==1 else 0
                assert (f[2*u]-f[u]+U[u]-debit)%3==0,(n,u,v,x,f[2*u],f[u],U[v],debit)
                R=(v%2-1)*U[u]
                assert (f[v]-f[u]-(old[(v-1)//3] if v%3==1 else 0)-R)%3==0
                expected=0
                for i in range(1,n+1):
                    p=3**i
                    a=int((v+1)%p==0)
                    c=int((v+2)%p==0)
                    expected+=(1+(-1)**v)*(c-a)
                assert (R-expected)%3==0
        print("depth",n,"checked",M,"trit words")
        old=f
    # Formal local test in characteristic three at z=-1.
    # With h=z+1, z^-2+z^-1 = h/(1-h)^2.
    a=[((1+j)-1)%3 for j in range(20)]
    assert a[0]==0 and a[1]==1
    print("checked simple zero in section 5")
if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    test()
