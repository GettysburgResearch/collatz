"""Numerical finite checks of the rotating-list and projection bounds in SPECTRUM.md."""

from cmath import exp as cexp
from itertools import product
from math import exp, gcd, isclose, log, pi, tanh
from random import Random


def ratio(y):
    return sum(y)**2 / (len(y) * sum(z*z for z in y))


def cap(d, j):
    v = j * log(3)
    return tanh(v/2) / (d * tanh(v/(2*d)))


def test_variance():
    count = 0
    for d in range(1, 7):
        for j in range(1, 5):
            base = [3**(j*r/d) for r in range(d)]
            assert isclose(ratio(base), cap(d, j), abs_tol=1e-12)
            for m in product(range(-2, 3), repeat=d):
                y = [z * 3**(j*a) for z, a in zip(base, m)]
                assert ratio(y) <= cap(d, j) + 1e-12
                count += 1
    return count


def valuation(m, p):
    assert m > 0 and p > 1
    b = 0
    while m % p == 0:
        m //= p
        b += 1
    return b


def primes(m):
    for p in range(2, m+1):
        if m % p == 0:
            yield p
            while m % p == 0:
                m //= p


def test_group(M, n, rng):
    D = M // gcd(n, M)
    Delta = rng.random()/100
    phases = [(-n*t % M)/M for t in range(M)]
    x = [3**(u+rng.randrange(-1, 2))*exp(rng.uniform(-Delta, Delta)) for u in phases]
    orders = [M // gcd(k, M) for k in range(M)]
    roots = [cexp(-2j*pi*i/M) for i in range(M)]
    checks = 0
    for j in range(1, 5):
        y = [z**j for z in x]
        norm = sum(z*z for z in y)
        pi_k = [abs(sum(z*roots[k*t % M] for t, z in enumerate(y)))**2/(M*norm)
                for k in range(M)]
        assert isclose(sum(pi_k), 1, abs_tol=1e-12)
        layers = {}
        for p in primes(D):
            A, a = valuation(M, p), valuation(D, p)
            for b in range(1, a+1):
                h = M // p**(A-b+1)
                d = p**(a-b+1)
                missing = sum(w for o, w in zip(orders, pi_k) if valuation(o, p) < b)
                projected = 0
                for t in range(h):
                    grid = [(-n*i) % M for i in range(t, M, h)]
                    assert len(set(grid)) == d
                    values = y[t::h]
                    assert ratio(values) <= exp(4*j*Delta) * cap(d, j) + 1e-12
                    projected += sum(values)**2/len(values)
                assert isclose(missing, projected / norm, abs_tol=1e-12)
                layers[p, b] = 1-exp(4*j*Delta)*cap(d, j)
                checks += 1
        for E in range(1, D+1):
            if D % E:
                continue
            lower = sum(log(p)*w for (p, b), w in layers.items() if E % p**b == 0)
            actual = sum(log(gcd(o, E))*w for o, w in zip(orders, pi_k))
            assert actual >= lower - 1e-12
    return checks


if __name__ == "__main__":
    rng = Random(244)
    print(test_variance(), "geometric lists checked")
    cases = [(M, n) for M in (6, 8, 12, 24, 35, 36, 60, 80, 90, 105, 120, 180, 210)
             for n in {1, M//2, round(M*log(2)/log(3)), M//3+1}]
    print(sum(test_group(M, n, rng) for M, n in cases), "prime-power projections checked")
