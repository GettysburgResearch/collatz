"""Exact checks of delayed observations, translations and valuation separation."""
from fractions import Fraction
from math import log2
from random import Random

def path(x,n):
    terms = [x]
    letters = []
    for _ in range(n):
        b = x&1
        letters.append(b)
        x = (3**b*x+b)//2
        terms.append(x)
    return terms,letters

def numerator(w):
    z=0
    for j,b in enumerate(w):
        z = z*3**b+(b<<j)
    return z

def main():
    rng=Random(189564)
    for _ in range(6000):
        m=rng.randrange(1,90)
        k=rng.randrange(100)
        t=rng.randrange(1,75)
        x=rng.getrandbits(330)+1
        terms,w=path(x,m+k+t)
        q=sum(w[:m])
        r=sum(w[m:m+k])
        z=numerator(w[:m])
        lift=terms[m]//3**q
        assert lift in (x>>m,(x>>m)+1)
        mod=3**q
        def inner(a):
            return a*pow(2,-m,mod)%mod
        def obs(y):
            return (3**r*y>>k)%(2**t)
        y=inner(z)
        assert y == terms[m]%mod
        z2=numerator(w[m:m+k])
        assert (3**r*(y+lift*mod)+z2)>>k == terms[m+k]
        assert (terms[m+k]-obs(y)-((3**r*lift*mod+z2)>>k))%(2**t) in (0,1)
        d=rng.getrandbits(170)-rng.getrandbits(170)
        change=inner(d)-int(y+inner(d)>=mod)*mod
        yp=inner(z+d)
        assert yp==y+change
        assert (obs(yp)-obs(y)-obs(change))%(2**t) in (0,1)
        if obs(y)==obs(yp):
            e=(3**r*y)%(2**k)-(3**r*yp)%(2**k)
            assert abs(e)<2**k and (3**r*(y-yp)-e)%(2**(k+t))==0

    # Impose only the width inequality d_i<l_i+l_{i-1} and isolated actives.
    for _ in range(4000):
        i=1
        c=s=0
        prevlen=0
        active=False
        total=Fraction()
        for i in range(1,21):
            length=rng.randrange(3,16)
            s+=length
            if i>=2 and not active and rng.randrange(2):
                d=rng.randrange(1,length+prevlen)
                diff=rng.randrange(1,2**d)*rng.choice((-1,1))
                delta=Fraction(3**c*diff,2**s)
                total+=delta
                assert total.denominator==delta.denominator>1
                active=True
            else:
                active=False
            prevlen=length
            c+=rng.randrange(length+1)
    bound=log2(3)*log2(10/3)**2/(4*log2(7/3))
    assert bound<.98
    print(f"OK: 6000 delayed observations, 4000 schedules, tangent bound {bound:.9f}")

if __name__=='__main__':
    main()
