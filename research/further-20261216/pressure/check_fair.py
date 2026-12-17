"""Finite checks for the two-step Fourier formula and the elementary bounds.

Floating point checks compare with independent enumeration of the actual
parity sequences. Neither test checks a packet estimate or an asymptotic.
"""
from cmath import exp, pi
from itertools import product
from math import isclose


def character(j, mod):
    return exp(2j*pi*(j % mod)/mod)


def counts(n, x):
    q = 0
    for _ in range(n):
        r = x % 2
        q += r
        x = (3**r*x+r)//2
    return q


def frequencies(n, p):
    w = [counts(n, x) for x in range(1 << n)]
    return [sum((p**k * (1-p)**(n-k))*character(j*x, 1 << n)
                for x, k in enumerate(w)) for j in range(1 << n)]


def lifts(mod, s, p, a, b, c):
    u = 1-p
    for j in range(4):
        t = (s+j*mod)*pow(3, -1, 4*mod)
        r = t*pow(3, -1, 4*mod)
        yield (u*u*a+u*p*(character(-t,4*mod)+character(-2*t,4*mod))*b
               +p*p*character(-5*r,4*mod)*c)


def check():
    for p, n in product([1/3, .48, .5, .52], range(1, 7)):
        mod = 1 << n
        f = frequencies(n, p)
        g = frequencies(n+2, p)
        for s in range(mod):
            args = [f[s*pow(3, -k, mod) % mod] for k in range(3)]
            for j, val in enumerate(lifts(mod, s, p, *args)):
                assert abs(g[s+j*mod]-val) < 1e-12
    print("Two-step identity checked through eight bits")

    mod = 64
    values = [0, 1, -1, 1j, 2-1j]
    checked = 0
    for s in range(mod):
        for a,b,c in product(values, repeat=3):
            y = list(lifts(mod, s, .5, a, b, c))
            h = (abs(a)**2+2*abs(b)**2+abs(c)**2)/4
            assert isclose(sum(abs(z)**2 for z in y),h,abs_tol=1e-12)
            ang = (s*pow(3, -1, mod) % mod)/mod
            assert h-max(abs(z)**2 for z in y) >= (
                abs(b)**2 * min(ang,1-ang)**2 / 16 - 1e-12)
            checked += 1
    print(checked, "Fourier identities and lower bounds for the variance")


if __name__ == "__main__":
    check()
