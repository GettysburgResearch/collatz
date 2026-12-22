"""Finite identities and empirical checks for this packet. Python 3.10+, NumPy."""
import itertools
import math
import random

import numpy as np


def step(x):
    return (3 * x + 1 if x & 1 else x) >> 1


def full(j, b=None):
    """Full sign on 2^(j+1) inputs, with its grade vector."""
    x = np.arange(2 << j, dtype=np.int64)
    q = np.zeros_like(x)
    for _ in range(j):
        r = x & 1
        q += r
        x = (x * (1 + 2*r) + r) >> 1
    f = 1 - 2*(x & 1)
    if b is not None:
        f = f*b[q]
    return f, q


def spec(x):
    return abs(np.fft.fft(x)/len(x))**2


def list_checks():
    rng = np.random.default_rng(71)
    for j in range(15):
        b = np.exp(2j * np.pi * rng.random(j+2))
        a = spec(full(j, b)[0])
        d = spec(full(j, b[1:])[0])
        p = spec(full(j+1, b)[0])
        m = len(a)
        assert abs(1 - p.sum()) < 1e-12
        assert p[::2].sum() < 1e-22
        r = np.arange(m) * 3 % m
        assert np.max(abs(p[r] + p[m+r] - (a[r]+d)/2)) < 1e-12

    # Averaging the binomial coupling over a variable terminal length.
    cases = 0
    for l in range(1, 8):
        a = spec(full(l)[0])
        m = len(a)
        perm = (np.arange(m) * pow(3, -1, m)) % m
        for j in range(10):
            p = spec(full(l+j)[0]).reshape(-1, m).sum(axis=0)
            assert np.max(abs(p - a)) < 1e-12
            a = (a+a[perm])/2
            cases += 1
    print("15 arbitrary phase projections,", cases, "prefix couplings")


def unequal_angles():
    # All Boolean polynomials up to the given degree, ignoring the constant.
    rng = np.random.default_rng(1729)
    checked = 0
    for m, d in [(6, 1), (5, 2), (4, 3)]:
        bits = (np.arange(1 << m)[:, None] >> np.arange(m)) & 1
        terms = np.array([np.prod(bits[:, c], axis=1) for j in range(1, d+1)
                          for c in itertools.combinations(range(m), j)])
        D = 1 << d.bit_length()
        t = np.vstack([rng.random((18, m)), 2.**np.arange(m)/(2 << m),
                       (2*np.arange(m)+1)/(2*D)])
        w = np.exp(2j*np.pi * bits @ t.T) / len(bits)
        cap = np.prod(np.cos(np.pi * abs(D*t - np.rint(D*t))/D), axis=1)
        for i in range(0, 1 << len(terms), 1024):
            ids = np.arange(i, min(i+1024, 1 << len(terms)))
            coeff = (ids[:, None] >> np.arange(len(terms))) & 1
            correlation = abs((1-2*((coeff @ terms) & 1)) @ w)
            assert np.max(correlation - cap) < 1e-12
            checked += correlation.size
    print(checked, "unequal-angle comparisons")


def martingale():
    cases = 0
    for M in range(1, 16):
        n = 1 << M
        q = np.zeros(n, dtype=np.int64)
        total = np.zeros(n)
        x = np.arange(n)
        a = (M - 1)//2
        for j in range(M):
            r = x & 1
            weights = np.array([math.comb(M-1-j, a-i) if a >= i else 0
                                for i in range(j+1)])/(1 << (M-j))
            term = (1-2*r)*weights[q]
            support = np.arange(n) % (1 << (M-j)) == (1 << (M-1-j))
            assert spec(term)[~support].sum() < 1e-22
            total += term
            q += r
            x = (x * (1 + 2*r) + r) >> 1
        event = q <= a
        assert np.all(total == event - event.mean())
        cases += n
    print(cases, "count thresholds, all spectral bands through M=15")


def sample_deadline():
    rng = random.Random(431)
    print("n, trials, G=1, differences from sign at M, differences from sign at m")
    for n in (128, 512, 2048, 8192):
        M = n//4
        B = int(n/math.log2(n))
        cache = {}
        trials = 2048 if n <= 512 else 512
        results = np.zeros(3, dtype=np.int64)
        for _ in range(trials):
            m = rng.randrange(M, M+B)
            p = n-m-1
            if m not in cache:
                r = math.floor((n-1)/math.log2(3) - m/2)
                u = 3**r
                # Verify the floor entirely in integers.
                assert 3**(2*r+m) <= (1 << (2*n-2)) < 3**(2*r+m+2)
                a = ((1 << r)*pow(u, -1, 1 << p) - 1) % (1 << p)
                assert 0 < r < p and u > (1 << p)
                cache[m] = (a, r, u)
            a, r, u = cache[m]
            x = a + ((2**m + rng.getrandbits(m)) << p)
            assert x.bit_length() == n
            # Jump over exactly r increasing and p-r decreasing steps.
            assert (x+1) % (1 << r) == 0
            v = u*((x+1) >> r)-1
            assert v % (1 << (p-r)) == 0
            y = v >> (p-r)
            assert y > x
            if n <= 512:
                z = x
                for i in range(p):
                    assert (z & 1) == (i < r)
                    z = step(z)
                    assert z > x
                assert z == y
            count = 0
            drop = False
            for i in range(1, m+1):
                count += y & 1
                y = step(y)
                drop |= y < x
                if i == M:
                    pred = count*2 < M
            drop |= step(y) < x
            results += (drop, drop != pred, drop != (2*count < m))
        print(n, trials, *results)


if __name__ == "__main__":
    list_checks()
    unequal_angles()
    martingale()
    sample_deadline()
