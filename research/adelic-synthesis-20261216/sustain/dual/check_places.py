"""Exact common denominators, two local expansions and ranks. Python 3.10+."""
import argparse
from math import gcd
from functools import reduce


def layer(old, B):
    # Solve the entire doubling cycle for the integral vector B_q h_q.
    t = len(old)
    L = 3*t
    v = 4**(2*t)-1
    new_B, r = divmod(v, L)
    assert not r and new_B % B == 0 and gcd(new_B//B, 6*B) == 1
    c = 9*(new_B//B)
    z, total = 1, 0
    for _ in range(2*t):
        total *= 4
        if z % 3 == 2:
            total += c * old[(2*z-1)//3 % t]
        z = 2*z % L
    assert z == 1
    first, r = divmod(total, v)
    assert r == 0
    out = [0]*L
    x = first
    for _ in range(2*t):
        assert x > 0 and not out[z]
        out[z] = x
        x = 4*x - (c * old[(2*z-1)//3 % t] if z%3 == 2 else 0)
        z = 2*z % L
    assert x == first and z == 1
    assert sum(out) == L*new_B
    assert all(out[i]+out[i+t]+out[i+2*t] == 3*(new_B//B)*old[i] for i in range(t))
    return out, new_B


def rank_mod(row,p):
    # Rank of the cyclic shifts via Euclidean algorithm in F_p[X].
    m = len(row)
    a,b = [p-1]+[0]*(m-1)+[1], [x % p for x in row]
    while b and not b[-1]:
        b.pop()
    while b:
        inv = pow(b[-1], -1, p)
        while len(a)>=len(b):
            c = a[-1]*inv % p
            shift = len(a)-len(b)
            for j,y in enumerate(b):
                a[shift+j] = (a[shift+j] - c*y) % p
            while a and not a[-1]:
                a.pop()
        a,b = b,a
    return m-len(a)+1


def small_factors(n):
    ans = []
    for p in range(5,4000,2):
        if n % p == 0:
            ans.append(p)
            while n % p == 0:
                n //= p
    return ans


def binary_series(q, bits):
    # Iterate the backward recurrence in the ring mod 2^bits.
    mod = 2**bits
    a = [1]
    for i in range(1,q+1):
        L = 3**i
        b = [0]*L
        for j in reversed(range((bits+1)//2)):
            b = [(4*b[(z+L*(z%2))//2]-9*(a[(z-1)//3] if z%3 == 1 else 0))%mod
                 for z in range(L)]
        a = b
    return a


def run(depth):
    a,B,D = [1],1,1
    primes = {}
    for q in range(1,depth+1):
        old,B0,D0 = a,B,D
        a,B = layer(old,B0)
        L = len(a)
        m = 2*len(old)
        common = reduce(gcd, a, B)
        D = B//common
        assert D % D0 == 0 and (B//B0) % (D//D0) == 0
        if q <= 9:
            assert common == (1 if q<=4 else 163)  # finite cancellation control
        delta = 0
        for z,x in enumerate(a):
            if z%3:
                assert x%3 == 0 and x%9 != 0
            v = x-(B//B0)*old[z%len(old)]
            assert v % 9**(q-1) == 0
            delta += (z*(v % (L*9**(q-1))))
        assert delta % (L*9**(q-1)) == 0
        if q<=7:
            assert [x%2**32 for x in a] == [B*x%2**32 for x in binary_series(q,32)]
        for z in range(1,min(L,10000)):
            b = 0
            while 3**b < 2*z+1:
                b += 1
            j = 0
            while q>b+j and 3**(q-b-j)>2**((j+1)**2):
                j+=1
            assert not a[z] % 4**j
        if q<=6:
            primes[q] = small_factors(D//D0)
            col = [a[pow(2,j,L)]//common for j in range(m)]
            for i in range(1,q+1):
                for p in primes[i]:
                    r = rank_mod(col,p)
                    mi = 2*3**(i-1)
                    assert (r == 1 if q == i else 2*mi+1 <= r <= m-mi+1)
                    print("rank",q,i,p,r)
        print("depth, trit classes, denominator bits, cancelled bits, small quotient",
              q,L,D.bit_length(),common.bit_length()-1,common if common.bit_length()<100 else "large")


if __name__ == "__main__":
    args = argparse.ArgumentParser()
    args.add_argument("--depth",type=int,default=7,choices=range(1,10))
    run(args.parse_args().depth)
