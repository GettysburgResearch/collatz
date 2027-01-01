"""Exact packet, norm and interpolation controls for R1–R3."""
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt, lcm
from random import Random
from sympy import Matrix
rng = Random(270)


def step(x):
    return (x if not x%2 else 3*x+1)//2


def packets():
    count = 0
    for p in (5,7,11,13,17,29,31,53,101,331):
        for x in [p, 2**28*p, p*p, p**4*14, 27, 63728127]:
            # Terminate on an odd state to include the last departure.
            a = [x]
            while len(a) < 120 or a[-1]%2 == 0:
                a.append(step(a[-1]))
            a.append(step(a[-1]))
            starts = [i for i,y in enumerate(a) if y%p == 0
                      and (i == 0 or a[i-1]%p)]
            ends = [i+1 for i,y in enumerate(a[:-1]) if y%p == 0 and y%2]
            assert all(3**(s-f+1) >= p for s,f in zip(starts[1:],ends))
            expected = set(starts) | set(ends)
            for k in range(1,5):
                terms = [F(1,y**k) for y in a]
                filt = [terms[0]] + [u-(1<<k)*v for u,v in zip(terms[1:],terms)]
                assert {i for i,c in enumerate(filt) if c.denominator%p == 0} == expected
                count += len(a)
            # If the combination is integral, the top coefficient
            # must contain the full p part, even with cancellation.
            for y in [p,p*p,p**3*8]:
                q = y
                while q%p == 0:
                    q //= p
                for b,c in product(range(-4,5), repeat=2):
                    for d in [b, -b*y-c*y*y, 2*y*y*y-b*y-c*y*y]:
                        if F(d+b*y+c*y*y,y**3).denominator%p == 0:
                            continue
                        assert d % (y//q) == 0
    return count


def coeff(a, b, n):
    return sum(a[i]*b[n-i] for i in range(n+1))


def taylor():
    tests = 0
    for n in range(3,20):
        x, y = [[rng.randint(-9,9) for _ in range(2*n)] for _ in range(2)]
        a,b = [u[:n]+[0]*n for u in (x,y)]
        xx, aa = [[coeff(u,u,i) for i in range(2*n)] for u in (x,a)]
        xy = [coeff(x,y,i) for i in range(2*n)]
        for h in range(n):
            # Exact difference of x^2*y before row 2n.
            diff = coeff(xx,y,n+h)-coeff(aa,b,n+h)
            assert diff == sum(2*(x[n+i]-a[n+i])*xy[h-i]
                         +(y[n+i]-b[n+i])*xx[h-i] for i in range(h+1))
            tests += 1
    return tests


def interpolate():
    # Simultaneous restrictions to affine roots and the time polynomial
    # P(t)=(t-1)(t+2). Clear denominators and verify lcm at actual points.
    count = 0
    for x in (27,97,871,6171,837799):
        y = x
        a,b,c = 1,1,0
        offsets = []
        for t in range(100):
            if y%2:
                a,c = 3*a,3*c+b
            b *= 2
            y = step(y)
            if c%2 and (2*y)%3 == 1:  # arrivals at odd departures
                offsets.append((t+1,a,b,c,y))
            if len(offsets) == 8:
                break
        assert len(offsets) == 8
        l = isqrt(2*len(offsets))
        mon = list(product(range(l+1),repeat=2))
        rows = [[F(-c,a)**i*(r-t)**j for i,j in mon]
                for t,a,b,c,y in offsets for r in (1,-2)]
        sol = Matrix(rows).nullspace()[0]
        scale = lcm(*(int(z.q) for z in sol)) * lcm(*(a**l for t,a,b,c,y in offsets))
        pol = [int(z*scale) for z in sol]
        assert any(pol)
        for n in range(3,103):
            value = sum(v*x**i*n**j for v,(i,j) in zip(pol,mon))
            divs = [gcd(y,(n+t-1)*(n+t+2)) for t,a,b,c,y in offsets]
            assert value % lcm(*divs) == 0
            count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    print("packet rows",packets(),"Taylor identities",taylor(),
          "interpolation lcms",interpolate())
