"""Finite replay of Collision.md. Exact through n=4, floating point through n=10."""
from fractions import Fraction
from math import fsum

def close(a,b):
    if isinstance(a,Fraction) or isinstance(b,Fraction):
        assert a==b,(a,b)
    else:
        assert abs(a-b)<3e-11*max(1,abs(a),abs(b)),(a,b)

def incoming(f,quarter=False):
    size=3*len(f)
    r,c=(4,9) if quarter else (2,3)
    nodes=[]
    y=1
    for _ in range(2*len(f)):
        nodes.append(y)
        y=y*2%size
    assert y==1 and len(set(nodes))==len(nodes)
    value=0*f[0]
    out=[value]*size
    for y in reversed(nodes):
        if y%3==2:value+=c*f[(2*y-1)//3%len(f)]
        value/=r
    if isinstance(f[0],Fraction):
        value/=1-Fraction(1,r)**len(nodes)
    else:
        value/=1-r**(-len(nodes))
    for y in reversed(nodes):
        if y%3==2:value+=c*f[(2*y-1)//3%len(f)]
        value/=r
        out[y]=value
    return out

def test(depth,exact):
    one=Fraction(1) if exact else 1.
    total=sum if exact else fsum
    h=[one]
    print("exact" if exact else "floating point")
    print("depth, second moment, increment, diagonal mass, cross mass")
    for n in range(depth):
        d=len(h)
        l=total(z*z for z in h)/d
        q=incoming([z*z for z in h],True)
        h1=incoming(h)
        increment=total((z-h[i%d])**2 for i,z in enumerate(h1))/(3*d)
        l1=total(z*z for z in h1)/(3*d)
        mass=total(q)/(3*d)
        cross=[z*z-x for x,z in zip(q,h1)]
        assert min(cross)>=-1e-11
        c=total(cross)/(3*d)
        close(c,increment)
        close(mass,l)
        close(l1-l,c)
        # Independent sum 2 * sum_{r>=1} 4^-r h(x) h(4^r x+phi_r).
        a=[]
        y=0
        for _ in range(d):
            a.append(h[y])
            y=(4*y+1)%d
        assert y==0
        v=0*one
        for z in reversed(a):v=(v+z)/4
        v/=1-(one/4)**d
        terms=[]
        for z in reversed(a):
            terms.append(2*z*v)
            v=(v+z)/4
        close(total(terms)/d,c)
        for k in range(d):
            close(h1[k]+h1[k+d]+h1[k+2*d],3*h[k])
        print(n+1,*("%.9f"%u for u in (l1,increment,mass,c)))
        h=h1

if __name__=="__main__":
    if not __debug__:raise SystemExit("Enable assertions")
    test(4,True)
    test(10,False)
