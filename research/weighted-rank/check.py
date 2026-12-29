"""Finite algebra tests for the weighted rank argument, standard library."""
from fractions import Fraction as Q
from itertools import product, accumulate
from math import comb
from random import Random


def mult(c,d):
    z = [0]*(len(c)+len(d)-1)
    for i,x in enumerate(c):
        for j,y in enumerate(d):
            z[i+j] += x*y
    return z


def apply(c,v,i):
    return sum(x*v[i+j] for j,x in enumerate(c))


def identities(bits, b, powers, start):
    n = len(bits)
    v = [start]
    P = list(accumulate(powers, initial=0))
    for i,a in enumerate(bits):
        t,rem = divmod(3**powers[i]*v[-1]+a,b)
        assert rem == 0 and t > 0
        v.append(t)
    Z = [Q(z,3**p) for z,p in zip(v,P)]
    A = [Q(a,3**p) for a,p in zip(bits,P[1:])]
    assert all(b*Z[i+1]-Z[i] == A[i] for i in range(n))
    rng = Random(start)
    for d in range(1,n):
        L = n-d
        m = rng.randrange(d+1)
        # Pick quotient coefficients with extra divisibility so C has
        # the required diagonal factors even after differentiation in S.
        Q0 = [rng.randrange(-4,5)*3**P[j+m] for j in range(d-m+1)]
        C = Q0
        for _ in range(m):
            C = mult(C,[-1,b])
        assert all(vj % 3**P[j] == 0 for j,vj in enumerate(C))
        q = [z//3**P[j] for j,z in enumerate(Q0)]
        Y = [apply(Q0,Z,i) for i in range(L+m+1)]
        for i in range(L):
            assert sum(comb(m+1,j)*(-1)**(m+1-j)*b**j*Y[i+j]
                       for j in range(m+2)) == apply(C,A,i)
        value = sum(z*b**(d-j) for j,z in enumerate(Q0))
        rhs = sum(z*b**(u-j)*bits[L+u]*Q(3)**(P[j]+P[L]-P[L+u+1])
                  for j,z in enumerate(q) for u in range(j,d))
        assert value*Q(3)**(P[L]-P[n])*v[n] == rhs+3**P[L]*Y[L]
        if b == 2:
            assert all((b**i*Y[i]*3**i).denominator == 1
                       for i in range(L+m+1))


def cases():
    for x in range(1,257):
        z,bits = x,[]
        for i in range(10):
            bits.append(z%2)
            z = (z*3+1)//2 if z%2 else z//2
        identities(bits,2,bits,x)
    print("256 ordinary paths")


def aligned():
    for e in product([0,1],repeat=8):
        word = [-u for u in e]
        # Solve for the initial integer by reduction modulo 8^8.
        M = 8**8+sum(u*8**i*pow(9,-i-1,8**8) for i,u in enumerate(e)) % 8**8
        identities(word,8,[2]*8,M)
    print("256 aligned paths")
    x = 526749795932863136185945676293561178166870933504
    m = x
    digits = []
    while m % 8 < 2:
        digits.append(m%8)
        m += m//8
    assert len(digits) == 79
    assert (x-1)*9**79 <= m*8**79 <= x*9**79
    identities([-a for a in digits],8,[2]*79,x)
    print("79-digit record replayed")


def strip():
    # Generate long exact stretches for the homogeneous recurrence.
    for m in range(1,7):
        for L in range(1,16):
            w = [8**(L+m-i)*9**i*(i+1)**(m-1) for i in range(L+m)]
            c = [1]
            for _ in range(m):
                c = mult(c,[9,-8])
            assert all(apply(c,w,i) == 0 and w[i]%8**(L-i) == 0
                       for i in range(L))
    print("90 backwards divisibility checks")


if __name__ == "__main__":
    assert __debug__
    cases()
    aligned()
    strip()
