"""Finite exact label and congruence tests, numerical bounds for MASKS and SIEVE."""
from fractions import Fraction as Q
from itertools import product
from math import ceil, cos, pi, sqrt
from cmath import exp
from check_inverse import density


def affine(word):
    B = n = 0
    for a in word:
        B = 3*B + 2**n
        n += a
    return B,n


def direct(y, word):
    for a in word:
        v = 3*y+1
        if (v & -v) != 2**a:
            return None
        y = v >> a
    return y


def check_labels(q):
    l,m = q//2,q-q//2
    A,L = 3**q, 3**l
    M = 2*3**(q-1)
    ind = {pow(2,j,A):j for j in range(M)}
    assert len(ind) == M
    # Character index 1. Work in units of 1/(2*3^q) to keep phases exact.
    c = ind[1+3**m]*L//M
    assert c%3 and ind[1+3**m]*L == c*M
    cnt = hits = 0
    for w in product(range(1,4),repeat=q):
        v,u = w[:l],w[l:]
        B,n = affine(w)
        Bv,nv = affine(v)
        Bu,nu = affine(u)
        assert B == 3**m*Bv + 2**nv*Bu and n == nv+nu
        x = B*pow(2,-n,A)%A
        xu = Bu*pow(2,-nu,A)%A
        xv = Bv*pow(2,-nv,L)%L
        for k in (0,1,17,-23):
            s = (c*pow(Bu,-1,L) + k*pow(2,-nu,L))%L
            assert (Q(ind[x]-ind[xu],M)+Q(k*(x-xu),A)-Q(s*xv,L))%1==0
            cnt += 1
        # Test exact launches as well as nearby nonlaunches and odd lifted starts.
        start = (2**n - B)*pow(3,-q,2**(n+1)) % 2**(n+1)
        for y in (start, start+2**(n+1), start+2, 27):
            z = direct(y,w)
            Y = direct(y,v)
            if Y is None:
                assert z is None
                continue
            assert (z is not None) == ((3**m*Y+Bu-2**nu) % 2**(nu+1) == 0)
            if z is None:
                continue
            hits += 1
            assert z%2 and z%A == x
            for b in (1,3,7):
                for r in (1,5,z):
                    assert (z%2**b==r%2**b)==((3**m*Y+Bu-2**nu*r)%2**(nu+b)==0)
            for h in (3,5,27,7**3*11*13):
                for r in (0, y, z):
                    assert ((z-r)%h==0)==((3**m*Y+Bu-2**nu*r)%h==0)
            assert Q(B,3**q)==Q(Bv,3**l)+Q(Bu*2**nv,3**q)
    return cnt,hits


def sieve(h, q):
    # Test the two-band kernel directly on the small centered odd representatives.
    L = len(h)
    assert L==3**q
    root = pow(2,-1,L)
    n_list = list(range(2-L,L+1,2))
    assert len({n%L for n in n_list})==L
    vals = [float(x) for x in h]
    bad = []
    for w in range(1,L,2):
        u = w
        avg=Q(0)
        for i in range(1,q+1):
            avg += Q(1,u)
            t = 3*u-1
            u = t//(t & -t)
            if u == w:
                if avg**2*q > i**2:
                    bad.append(w)
                break
    assert (1 in bad) == (q > 1)  # strict cutoff
    checked = 0
    for z in range(1, L//4+1, 2):
        m = ceil(12*L/z)
        r = ceil(3*sqrt(q))+2
        coeff = [1.] + [0.]*(L-1)
        def conv(terms):
            return [sum(v*coeff[(j-i)%L] for i,v in terms) for j in range(L)]
        # Fold the integer-frequency list modulo L for finite FFT-sized tests.
        for w in bad:
            t = Q(z+w,2*L)
            d = min(t,1-t)
            j = ceil(1/(4*d))
            a = cos(2*pi*j*float(d))
            assert a<1.e-12
            for _ in range(2):
                coeff = conv([(j, .5/(1-a)),(-j, .5/(1-a)),(0,-a/(1-a))])
        assert abs(sum(coeff)-1)<1.e-12
        total = 0.
        for n in n_list:
            d = (n-z)//2
            assert d%L==root*(n-z)%L
            arg = exp(2j*pi*d/L)
            Qpart = sum(v*arg**i for i,v in enumerate(coeff))
            if -n in bad:
                assert abs(Qpart)<1.e-10
            if n==z:
                assert abs(Qpart-1)<1.e-12
                H=1
            else:
                H=abs((1-arg**m)/((1-arg)*m))**(2*r)
            total += vals[n%L]*H*Qpart.real
        assert total+1e-11>=vals[z]
        checked += 1
    return checked


if __name__=="__main__":
    a=b=0
    for q in range(2,9):
        n,m=check_labels(q)
        a+=n
        b+=m
    h=[Q(1)]
    tests=0
    for q in range(1,6):
        h=density(h,2)
        tests+=sieve(h,q)
    print(a,"exact phases,",b,"legal launch checks,",tests,"centered kernels")
