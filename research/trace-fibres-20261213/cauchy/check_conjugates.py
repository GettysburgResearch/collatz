"""Finite root-of-unity checks for CONJUGATES (1)--(3), Python 3.10+.

For roots of orders N=2^n and M=3^n evaluate at w away from poles.
Compute the logarithmic derivative directly on each factor, in units
of pi*i.  Everything takes place in a prime field.
"""
from math import comb, isqrt


def factors(n):
    for i in range(2, isqrt(n) + 1):
        if n % i == 0:
            yield i
            while n % i == 0:
                n //= i
    if n > 1:
        yield n


def grade(x, n):
    q = 0
    for _ in range(n):
        e = x % 2
        q += e
        x = (3**e * x + e) // 2
    return q


def intercept(w, n):
    # Return 2^n times V_n, with branches taken from a word w.
    t = 0
    for i in range(n):
        e = (w >> i) & 1
        t = 3**e * t + (e << i)
    return t


def check(n):
    N = 2**n
    M = 3**n
    p = next(h * N * M + 1 for h in range(2, 2000)
             if next(factors(h * N * M + 1)) == h * N * M + 1)
    g = next(u for u in range(2, p)
             if all(pow(u, (p-1)//q, p) != 1 for q in factors(p-1)))
    a = pow(g, (p-1)//N, p)
    b = pow(g, (p-1)//M, p)
    v = [intercept(w, n) for w in range(N)]
    q = [grade(x, n) for x in range(N)]
    norm = 1
    # These are conjugates on the coefficients, with w=g fixed.
    for u in range(1, N, 2):
        left = 0
        for h in range(M):
            w = g * pow(b, h, p) % p
            z = [pow(a, u*x, p) * pow(w, 3**(n-q[x]), p) % p
                 for x in range(1, N)]
            if h == 0:
                for x, t in enumerate(z, start=1):
                    norm = norm * pow(1-t, 3**q[x], p) % p
            # d/dz log(P)/(pi*i), subtracting N-1 before division by N
            L = sum(2*t*pow(t-1, -1, p) for t in z) - (N-1)
            assert L % p == sum((t+1)*pow(t-1, -1, p) for t in z) % p
            left += L
        # e(z-u V_n) = g^M a^(-u 2^n V_n); omit the all-zero word.
        right = 0
        for c in v[1:]:
            t = pow(g, M, p) * pow(a, -u*c, p) % p
            right += (t+1) * pow(t-1, -1, p)
        assert (left - M*right) % p == 0
    product = 1
    for j in range(1, n+1):
        for k in range(1, j+1):
            degree = 2**(j-1) * 3**(n-k)
            power = 2**(n-j) * 3**k * comb(j-1, k-1)
            product = product * pow(1+pow(g, degree, p), power, p) % p
    assert norm == product
    print(f'n={n} p={p} norm={norm} trit traces={N//2}')


if __name__ == '__main__':
    for n in range(1, 7):
        check(n)
