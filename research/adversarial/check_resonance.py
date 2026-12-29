"""Bounded identities for Resonance and Rates. No statistical inference."""
from fractions import Fraction as F
from math import asin, erfc, exp, log, pi, sqrt
from itertools import product


def power(u, v):
    return F(2)**u * F(3)**v


def projected(x, j, k):
    return x*power(-j, k)


def word(x, t):
    q = 0
    for _ in range(t):
        a = x & 1
        q += a
        x = (3**a*x + a)//2
    return q


def rows():
    count = 0
    for p, q in product(range(-6, 7), repeat=2):
        s = power(p, q)
        for j, k in product(range(8, 16), range(7, 13)):
            x = 1234567*s.denominator
            assert projected(x, j, k) == projected(s*x, j+p, k-q)
            assert F(k) - F(j, 2) - (F(k-q) - F(j+p, 2)) == q + F(p, 2)
            count += 1
    print(count, "clock shifts")

    count = 0
    for s in (F(2, 3), F(5, 4), F(1), F(9, 8), F(17, 6)):
        P, Q = s.numerator, s.denominator
        mat = ((Q, 0, 0), (P, 0, Q), (0, Q, 0), (0, P, Q))
        for j in range(4):
            for i in range(j):
                assert any(mat[i][k]*mat[j][l] != mat[i][l]*mat[j][k]
                           for k in range(3) for l in range(k))
        for x, y in product(range(37, 56), repeat=2):
            err = F(7*x-3*y, 257)
            for k, t in product(range(2, 5), range(1, 5)):
                bases = [projected(v/Q, 6, k) for v in (F(x), F(y), err)]
                reduced = [v % (1 << t) for v in bases]
                for row, expected in zip(mat, (x, s*x+err, y, s*y+err)):
                    z = int(sum(i*b for i, b in zip(row, reduced)))
                    z0 = int(projected(expected, 6, k))
                    assert (z-z0) % (1 << t) == 0
                    assert word(z0, t) == word(z, t)
                    count += 1
    print(count, "projected grid evaluations")


def kernel():
    # Direct quadrature of the Gaussian mixture, mean shift zero.
    for d in (.04, .2, .5, .75, .96):
        dt = 1/10000
        val = 2*dt/sqrt(2*pi)*sum(exp(-z*z/2)*erfc(z*sqrt((1-d)/(2*d)))
                                   for z in ((k+.5)*dt for k in range(90000)))
        expected = 2*asin(sqrt(d))/pi
        assert abs(val-expected) < 1e-8
    nu = log(2)-.5*log(3)
    rho = nu/log(2)
    for m, A, L in product(range(1, 100), (100., 1000., 5000.), (5000., 30000.)):
        d = A/L
        t = L/A-1
        D = A/m**2
        for z in (-2, -.25, 0, 1, 2, 3):
            w = erfc(abs(rho*m*sqrt(nu/L) + sqrt((1-d)/2)*z)/sqrt(d))
            assert abs(w-erfc(abs(rho*sqrt(nu/D) + sqrt(t/2)*z))) < 1e-12
    print("Gaussian probabilities and rate normalization passed")


if __name__ == "__main__":
    rows()
    kernel()
