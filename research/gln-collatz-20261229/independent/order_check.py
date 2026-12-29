"""Check stabilization, the forcing polynomial, and finite contacts in Order.md and OneLevel.md."""
from ternary_check import levels
from contact_check import orders,vector

def times(a,b):
    c=[0]*len(a)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[(i+j)%len(c)]+=u*v
    return [x%3 for x in c]

def pascal_shift(a):
    # coefficients at z=1+t.
    out=[0]*len(a)
    r=[1]
    for v in a:
        for j,x in enumerate(r):out[j]=(out[j]+x*v)%3
        r=[1]+[(r[j-1]+r[j])%3 for j in range(1,len(r))]+[1]
    return out

def test(depth=9):
    h=list(levels(depth+2,depth+4))[-1]
    records={}
    stable={}
    for n in range(1,depth+1):
        M=3**n
        S=[(-1)**n*((h[u+M]-h[u])//M)%3 for u in range(M)]
        if n==1:assert S==[0,0,1]
        if n==2:assert S==[0,2,0,0,2,2,0,2,1]
        S[-1]+=n
        for l in range(1,n):
            projection=[sum(S[i::3**l])%3 for i in range(3**l)]
            if l in stable:assert stable[l]==projection
            stable[l]=projection
        if n>1:
            size=M//3
            d=[(x-y)%3 for x,y in zip(stable[n-1],prior)]
            a=size//3
            assert all(sum(d[i::a])%3==0 for i in range(a))
            assert sum((i//a)*x for i,x in enumerate(d))%3==0
            if n==3:
                assert d==[0,2,0,0,2,0,0,2,0]
                print('one-level test D2',d)
        prior=S
        assert sum(S)%3==2
        for m in range(1,n//2+1):
            a=[sum(S[i::3**m])%3 for i in range(3**m)]
            if m in records:assert records[m]==a
            records[m]=a
    print("one-level stabilization and extra moment through input depth", depth)
    for m,S in records.items():
        p=3**m
        B=[0]*p
        for i,x in enumerate(S):
            B[2*i%p]+=x
            B[i]-=x
            B[(3*i+1)%p]+=x
        B=[x%3 for x in B]
        # Check L(z,B)=0 modulo z^p-1.
        out=[0]*p
        for i,x in enumerate(B):
            out[(3*i+6)%p]+=x
            for j,c in enumerate((1,2,1)):out[(i+2+j)%p]-=c*x
        out[3%p]-=1
        out[0]+=2
        out[3%p]+=2
        assert all(x%3==0 for x in out)
        values=orders(vector(pascal_shift(S)),p,7)
        assert all(w<=d+24*d*d for d,w in enumerate(values[1:],1))
        print("level",m,"stabilization and cubic forcing checked, contacts D=1..7",values[1:])

if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    test()
