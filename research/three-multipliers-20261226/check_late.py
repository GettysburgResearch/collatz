"""Finite checks for LateCrossings.md. Uses rational enclosures only."""
from fractions import Fraction as F


def ln(x):
    x=F(x)
    if x<1:
        lo,hi=ln(1/x)
        return -hi,-lo
    assert x<=4
    z=(x-1)/(x+1)
    p=z;s=0
    for k in range(32):
        s+=2*p/(2*k+1)
        p*=z*z
    return s,s+2*p/(65*(1-z*z))


def L(x):
    a,b=ln(x);c,d=ln(2)
    if a>=0:return a/d,b/c
    return a/c,b/d


def rate(p):
    a,b=L(p);c,d=L(1-p)
    return (1+p*a+(1-p)*c,1+p*b+(1-p)*d)


def scalars():
    l0,l1=L(3)
    # Round outward before taking new logarithms.
    l=F(1584962500721156,10**15)
    r=l+F(1,10**15)
    assert l<l0<l1<r
    h=rate(1/r)[0];H=rate(1/l)[1]
    assert F('0.05004447')<h<H<F('0.05004448')
    assert F('.05')-(1/(8+l)-F('.05'))*(r-1)>F('.017')
    assert rate(F('1.017')/r)[0]>F('.0586')
    assert rate((F('1.05')-(r-1)/14)/r)[0]>F('.0541')
    for low,high,u,v in [(F('.1'),F('.1'),'.05127743035','.05127743036'),
                         (1/(8+r),1/(8+l),'.05143347416','.05143347417')]:
        a=h+low*(h-F('.01'));b=H+high*(H-F('.01'))
        assert 0<a<=b<F('.058')
        assert F(u)<a/(1+a)<=b/(1+b)<F(v)
        assert (1+high)*(r-1)<1 and b/(1+b)<(3*l/4-1)/2
        print('source gain',float(a),'exit exponent in',u,v)


def paths():
    # Three cases with n up to 21. The short case permits a one-bit
    # finite-size slack, unlike the eventual asymptotic test in the proof.
    counts=[0,0,0]
    for n in range(6,22):
        X=1<<n
        L=n+n//10
        for x in range((2*X-1)//3+1,X+1):
            y=x;q=0;qn=None;at=None
            for j in range(1,L+1):
                q+=y%2
                y=(3*y+1)//2 if y%2 else y//2
                if j==n:qn=q
                if at is None:
                    if y<=X:break
                    if j>=n and y**20>=X**21:at=j
            else:
                if at is None or at>=L:
                    counts[0]+=1
                    assert 3**q>=1<<(L-1)
                elif 20*(L-at)<=n:
                    counts[1]+=1
                    assert 3**q>=1<<(L-1)
                else:
                    counts[2]+=1
                    assert (3**qn<<1)**1000 >= 1<<(1017*n)
    assert min(counts)>0
    print('Late or surviving, near, earlier cases',*counts)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    scalars()
    paths()
