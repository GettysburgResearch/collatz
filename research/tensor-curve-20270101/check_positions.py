"""Finite algebra for E6, E7 and Octave. Keep assertions enabled."""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial
from random import Random
from sympy import Matrix, Poly, Symbol

rng = Random(270)


def step(x):
    return x//2 if x%2 == 0 else (3*x+1)//2


def ff(n, c):
    return comb(n,c)*factorial(c)


def polynomial_degrees():
    # Verify the leading Z^{m+h} coefficient used by Recognition.
    z = Symbol('z')
    tested = 0
    for _ in range(25):
        g = [[rng.randrange(-5,6) for _ in range(3)] for _ in range(9)]
        coeff = [[rng.randrange(-3,4) for _ in range(3)] for _ in range(9)]
        coeff[0][0] = 2
        d = [rng.randrange(5) for _ in range(9)]
        h = max(deg-k for k,deg in enumerate(d) if any(coeff[k]))
        w = [[(z**d[k]+(z-1)**d[k])*a for a in coeff[k]] for k in range(9)]
        for m in range(9):
            r = 0
            rhs = 0
            for k in range(m+1):
                t = 1
                for i in range(m-k):
                    t *= (z+m-i)
                r += t*sum(a*b for a,b in zip(g[m-k],w[k]))/factorial(m-k)
                if d[k]-k == h:
                    rhs += F(2*sum(a*b for a,b in zip(g[m-k],coeff[k])),factorial(m-k))
            assert Poly(r,z).nth(m+h) == rhs
            tested += 1
    return tested


def alignment():
    # Lift a common absolute parity window, allowing different initial states.
    # The form has maximum polynomial degree b=2 and power d=2.
    b, d = 2, 2
    cols = []
    word = [rng.randrange(2) for _ in range(48)]
    for offset in [0,2,3,5,9,11,17,21,24,25,27,29,31]:
        states = [F(rng.randrange(1,100),rng.randrange(1,100))]
        for bit in word:
            states.append(((1+2*bit)*states[-1]+bit)/2)
        data = []
        for j in range(32):
            n = j+offset
            data.append(ff(n,2)*states[b+j-2]**2+n*word[b+j+2]+states[b+j])
            data.append(ff(n,1)*states[b+j-1]+states[b+j+3]**2)
        cols.append(Matrix(data))
    rank = Matrix.hstack(*cols).rank()
    assert rank <= (b+1)*(d+1)
    return rank


def periodic():
    # Recurrence on a whole periodic piece for a polynomial in date and state.
    total = 0
    for r in range(1,6):
        for word in product((0,1),repeat=r):
            ratio = F(3**sum(word),2**r)
            x = F(23)
            a = []
            for n in range(10*r+4):
                bit = word[n%r]
                a.append(n*n*x*x+(3-n)*x+bit*n+1)
                x = ((1+2*bit)*x+bit)/2
            for k in range(3):
                for _ in range(3):
                    a = [v-ratio**k*u for u,v in zip(a,a[r:])]
            assert a and not any(a)
            total += 1
    return total


def cuts():
    # Centered telescoping on arbitrary segments of ordinary trajectories.
    tested = 0
    for x in (1,3,27,871,6171,837799,2**80-1):
        for _ in range(80):
            length = rng.randrange(5,85)
            states = [x]
            for j in range(length):
                states.append(step(states[-1]))
            cuts = sorted({0,length} | {rng.randrange(length) for _ in range(8)})
            q = [0]
            for y in states[:-1]:
                q.append(q[-1]+y%2)
            u = [2**j*3**(q[-1]-q[j]) for j in range(length+1)]
            rhs = 3**q[-1]*x
            for i,j in zip(cuts,cuts[1:]):
                t = 0
                for k in range(i,j):
                    e = states[k]%2
                    t = (1+2*e)*t+e*2**(k-i)
                c = F(t,2**(j-i)-3**(q[j]-q[i]))
                rhs += c*(u[j]-u[i])
            assert rhs == 2**length*states[-1]
            tested += 1
    return tested


def weighted():
    # The (n!)^r normalization gives binomial^r convolution.
    # The prime derivation need only hold through relative row p-1.
    tested = 0
    for p in (3,5,7,11,13,17,19,23):
        f = [rng.randrange(p) for _ in range(2*p)]
        g = [rng.randrange(p) for _ in range(2*p)]
        for r in range(1,6):
            def conv(a,b,n):
                return sum(comb(n,k)**r*a[k]*b[n-k] for k in range(n+1))
            for j in range(p):
                assert (conv(f,g,p+j)-conv(f[p:],g,j)-conv(f,g[p:],j)) % p == 0
                for b in range(p):
                    for a in (0,1,3):
                        u = ff(p+j,b)**r*(p+j-b)**a*f[p+j-b]
                        v = 0 if j<b else ff(j,b)**r*(j-b)**a*f[p+j-b]
                        assert (u-v) % p == 0
                        tested += 1
    return tested


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions.')
    print('first-difference symbols', polynomial_degrees(), 'window rank', alignment(),
          'periodic recurrences', periodic(), 'cut expansions', cuts())
    print('weighted shift comparisons',weighted())
