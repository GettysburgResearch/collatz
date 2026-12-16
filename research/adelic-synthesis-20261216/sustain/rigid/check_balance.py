"""Finite integer checks and independent floating-point Fourier checks for BALANCE."""

import cmath
from fractions import Fraction
from math import log2, pi


def check_sources(bits=14, depth=10):
    count = 0
    gamma = log2(3)
    d = 2 - gamma
    for y in range(1, 1 << bits, 2):
        k = y.bit_length() - 1
        x = y
        A = 0
        h = Fraction(y)
        for q in range(1, depth + 1):
            m = 3*x + 1
            a = (m & -m).bit_length() - 1
            z = m >> a
            old = A >= k
            A += a
            H = Fraction(z << A, 3**q)
            assert H / h == Fraction(m, m-1)
            assert (A >= k) == (z < 2 * 3**q)
            signed = 0
            for b in range(a):
                zz = z << b
                assert ((zz << (a-b))-1)//3 == x
                assert Fraction(3**q, zz << (A-b)) == 1 / H
                sign = 1 if zz % 2 else -1
                assert (zz < 2*3**q) == (A-b >= k)
                if zz < 2*3**q:
                    signed += sign
            if old:
                assert signed == 2-a
                expected = d + log2(z) - log2(x) - log2(H/h)
            elif A >= k:
                assert signed == 1-A+k
                expected = d + log2(z) - gamma*q + 1-d+k-log2(H)
            else:
                expected = 0
            assert abs(expected - signed) < 1e-11
            x, h = z, H
            count += 1
    return count


def push(table, u):
    """Sum the period in the geometric variable, with rational arithmetic."""
    size = 3 * len(table)
    period = 2 * len(table)
    half = pow(2, -1, size)
    out = [Fraction(0)] * size
    for x, h in enumerate(table):
        z = 3*x+1
        for a in range(1, period+1):
            z = z*half % size
            out[z] += h * (1 << ((period-a)*u))
    factor = Fraction(3**u, (1 << (period*u))-1)
    return [factor*b for b in out]


def alternating(r, L, u, terms=50):
    """Euler transform of sum_(j>=0) (-1)^j (r+jL)^(-u)."""
    vals = [(r+j*L)**(-u) for j in range(terms)]
    out = 0.0
    for j in range(terms):
        out += vals[0] / (2 << j)
        vals = [a-b for a, b in zip(vals, vals[1:])]
    return out


def kernel(z, u):
    if u == 1:
        return cmath.log(1+z)
    # K_2(t) = integral_0^1 log(1+z*x)/x dx at z=e(t).
    def f(x):
        return cmath.log(1+z*x)/x if x else z

    def simpson(a, b):
        return (b-a)*(f(a)+4*f((a+b)/2)+f(b))/6

    def split(a, b, whole, eps, depth):
        c = (a+b)/2
        left = simpson(a, c)
        right = simpson(c, b)
        err = left+right-whole
        if abs(err) < 15*eps or depth == 0:
            return left+right+err/15
        return (split(a, c, left, eps/2, depth-1)
                + split(c, b, right, eps/2, depth-1))
    return split(0, 1, simpson(0, 1), 1e-11, 18)


def check_modes(depth=5):
    for u in (1, 2):
        table = [Fraction(1)]
        prev = alternating(1, 1, u)
        for q in range(1, depth+1):
            table = push(table, u)
            L = len(table)
            assert sum(table) == L
            h = list(map(float, table))
            parity = sum((1 if r%2 else -1)*h[r%L]*alternating(r, L, u)
                         for r in range(1, L+1))
            primitive = 0j
            for k in range(L):
                if k%3:
                    z = cmath.exp(2j*pi*k/L)
                    phi = sum(w*z**b for b, w in enumerate(h))/L
                    primitive += phi*kernel(z.conjugate(), u)
            err = abs(parity-prev-primitive)
            assert err < 3e-9
            print(f'u={u} q={q}  signed={parity:.8f}  error={err:.1e}')
            prev = parity


if __name__ == '__main__':
    print('tagged source cases', check_sources())
    check_modes()
