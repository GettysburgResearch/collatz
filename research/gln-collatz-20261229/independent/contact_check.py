"""Finite GF(3) replay for Contact.md. Uses exact bit masks for residue 1 and 2."""
def plus(u,v):
    a,b=u
    c,d=v
    e=~(a|b)
    f=~(c|d)
    return (a&f)|(c&e)|(b&d),(b&f)|(d&e)|(a&c)

def vector(values):
    return tuple(sum(1<<j for j,x in enumerate(values) if x%3==s) for s in (1,2))

def multiply(f,g,n):
    out=(0,0)
    mask=(1<<n)-1
    for i,bits in enumerate(f):
        p,q=g[::1-2*i]
        while bits:
            low=bits&-bits
            bits-=low
            shift=low.bit_length()-1
            out=plus(out,((p<<shift)&mask,(q<<shift)&mask))
    return out

def orders(f,n,dmax):
    """For each D, max ord capped at n over nonzero P of total degree at most D."""
    mask=(1<<n)-1
    powers=[(1,0)]
    pivots={}
    orders=[]
    for d in range(1+dmax):
        if d:powers.append(multiply(powers[-1],f,n))
        for j in range(d+1):
            a,b=powers[j]
            x,y=(a<<(d-j))&mask,(b<<(d-j))&mask
            while x|y:
                v=(x|y)&-(x|y)
                if y&v:x,y=y,x
                if v not in pivots:
                    pivots[v]=(x,y)
                    break
                u,w=pivots[v]
                x,y=plus((x,y),(w,u))
            else:
                return orders+[n]*(dmax+1-d)
        orders.append(max(pivots).bit_length()-1)
    return orders

def shortcut(n):
    return (n//2) if n%2==0 else (3*n+1)//2

def sign(n):
    a=1
    for _ in range(20000):
        if n==1:return a
        n=shortcut(n)
        a=-a
    raise ValueError("No standard hit within replay bound")

def test(n=2048,dmax=62):
    for a in range(3):
        for b in range(3):
            assert plus(vector([a]),vector([b]))==vector([a+b])
    f=[0]+[sign(i) for i in range(1,2*n)]
    assert all(f[i]==-f[shortcut(i)] for i in range(1,n))
    assert orders(vector([0]+[1]*(n-1)),n,2)[-1]==n
    est=orders(vector(f[:n]),n,dmax)
    assert all(t<=2*d+31*d**3 for d,t in enumerate(est))
    print("ord P(z,F), capped at",n,"for first-hit sign over F_3")
    print("total D, monomials, maximum capped order")
    for d in [1,2,3,5,8,12,16,24,32,48,60,62]:
        if d<=dmax:print(d,(d+1)*(d+2)//2,est[d])
    print("prefix length, first total D with relation")
    for size in (32,64,128,256,512,1024):
        if size<=n:print(size,next((d for d,t in enumerate(est) if t>=size),None))
    D=[0]*n
    for j in range(1,n):
        D[j]=(int(j==2)+(2*D[j//2] if j%2==0 else 0)
               +(D[(j+1)//3] if j%3==2 else 0))%3
    C=[0]*n
    for j in range(1,n):
        C[j]=(2*int(j==1)+(2*C[j//2] if j%2==0 else 0)
               +(C[(j+1)//3] if j%3==2 else 0))
    assert all((C[j]-2*int(j==1)-6*D[j])%18==0 for j in range(n))
    print("checked local-limit relation through m =",n-1)
if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    test()
