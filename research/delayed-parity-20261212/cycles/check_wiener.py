"""Certify short-block absolute means using integer arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import isqrt, factorial

SCALE=10**19
SUBDIVISIONS=96

def root(modulus):
    # The two Machin arctangent series have alternating remainders.
    def series(d,n):
        return sum(F((-1)**j,(2*j+1)*d**(2*j+1)) for j in range(n))
    pi_low=16*series(5,22)-4*series(239,9)
    pi_high=16*series(5,23)-4*series(239,8)
    assert pi_high**2<10 and 0<pi_low<pi_high
    a,b=2*pi_low/modulus,2*pi_high/modulus
    assert b<F(1,1000)
    def part(x,parity):
        return sum((-1)**j*x**(2*j+parity)/factorial(2*j+parity) for j in range(5))
    result=[]
    for parity in range(2):
        # Upper endpoint of this Taylor polynomial in absolute error.
        t=part(a,parity)
        error=(b-a)+a**(10+parity)/factorial(10+parity)
        z=int(t*SCALE)
        assert abs(t*SCALE-z)+error*SCALE<2
        result.append(z)
    return result

def verify(block):
    q=3**sum(block)
    n=q*SUBDIVISIONS
    a,b=root(n)
    x,y=SCALE,0
    xs,ys=[],[]
    for _ in range(n):
        xs.append(x)
        ys.append(y)
        x,y=(a*x-b*y)//SCALE,(a*y+b*x)//SCALE
    # While |x+iy| <= 2*SCALE, the forward error increment is at most
    # 2*(2+2)+2 = 10, so 10*n<SCALE proves the hypothesis by induction.
    assert 10*n<SCALE
    h=[0]
    wind=0
    for l in block:
        h=[3**l*k+2**wind*d for k in h for d in ((0,1) if l==1 else (0,2,5))]
        wind+=l+1
    height=max(h)
    # The centered polynomial has second derivative at most
    # pi^2 * sum (2*h_i-height)^2, with pi^2 < 10.
    interpolation=F(10*sum((2*k-height)**2 for k in h),8*n*n)
    worst=0
    for u in range(SUBDIVISIONS):
        total=0
        for j in range(u,n,SUBDIVISIONS):
            r=i=0
            for k in h:
                idx=j*k%n
                r+=xs[idx]
                i+=ys[idx]
            total+=isqrt(r*r+i*i)+1
        worst=max(worst,total)
    raw=F(worst,q*SCALE)+F(10*n*len(h),SCALE)+interpolation
    regularizer=F(1,2**18)
    # One singleton, all other letters triangles.
    extra=(2+regularizer)*(3+regularizer)**(len(block)-1)-len(h)
    rounded=-(-10**6*(raw+extra)//1)
    assert rounded**2000 < 10**12000*q**(423 if len(block)==3 else 421)
    print(block,"regularized mean <=" ,str(rounded)+"/1000000")

def check_cuts(block):
    """Direct comparison with the two modular recurrences on all free words."""
    n=sum(block)
    wind=n+len(block)
    t,z=[],[]
    i=b=0
    for l in block:
        a,d=3**(i+l),2**(wind-b)
        t.append(F(pow(d,-1,a),a))
        z.append(-F(pow(a,-1,d),d))
        assert (t[-1]-z[-1]-F(1,a*d)).denominator==1
        i+=l
        b+=l+1
    choices=[(0,1) if l==1 else (0,2,5) for l in block]
    for carries in product(*choices):
        for j in range(len(block)+1):
            i=sum(block[:j])
            b=i+j
            a,d=3**i,2**(wind-b)
            v=sum(q*r for q,r in zip(carries,t[:j]+z[j:]))*a*d
            assert v.denominator==1
            left=right=0
            for k in range(j):
                l=block[k]
                left=(3**l*left+carries[k])*pow(2**(l+1),-1,a)%a
            for k in reversed(range(j,len(block))):
                l=block[k]
                right=(2**(l+1)*right-carries[k])*pow(3**l,-1,d)%d
            assert v%a==left and v%d==right


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    check_cuts([2,1,2,2,2,1,2])
    print("All 972 words agree at all eight CRT cuts")
    verify([2,1,2])
    verify([2,1,2,2])
    assert 2**1584962<3**1000000<2**1584963
    # log_3 of the total number of letter words, per odd date.
    g=F(1584963,1000000)
    assert 4-g-3/g<F(5223,10000)
    assert (7*g-11)*5*423+(8-5*g)*7*421<422
