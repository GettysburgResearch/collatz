"""Finite consistency checks for DRIFT (3) and the COUNTS twist. Uses NumPy for the FFT.
Floating-point tests supplement the proof, which uses exact identities.
"""
from argparse import ArgumentParser
from itertools import product

import numpy as np


def check_words():
    c = {}
    p = [0]*19
    for w in product(range(1, 7), repeat=3):
        s = sum(w)
        p[s] += 1
        d = 0
        for i, e in enumerate(w):
            d = 2**e*d+3**i
        c[w] = d
        for j in [1, 2]:
            x = (27*j+d)*pow(2, -s, 81) % 81
            for e in w:
                assert (2**e*x-1) % 9 in (3, 6)
                x = (2**e*x-1)//3
            assert x % 3 == j
    assert c[1, 3, 4]-c[5, 2, 1] == 6*27
    assert c[2, 3, 6]-c[6, 2, 3] == 24*27
    return p


def apply(f, twist):
    m = len(f)
    result = np.zeros(3*m, dtype=complex)
    for e in range(1, 7):
        y = np.arange(m)
        x = (3*y+1)*pow(2, -e, 3*m) % (3*m)
        result[x] += twist[e-1]*f/2
    assert np.max(np.abs(result[::3])) == 0
    return result


def check_level(k, p, twisted=False):
    rng = np.random.default_rng(k)
    m = 3**k
    n = m//3
    f = rng.normal(size=m)+1j*rng.normal(size=m)
    f[::3] = 0
    f -= np.tile(f.reshape(3, n).mean(axis=0), 3)
    twist = np.ones(6, dtype=complex)
    if twisted:
        twist[:5] = np.exp(2j*np.pi*rng.random(5))
    shift, total = (24, 11) if twisted else (6, 8)
    g = f
    for _ in range(3):
        g = apply(g, twist)
    src = abs(np.fft.fft(f)/m)**2
    dst = abs(np.fft.fft(g)/(27*m))**2
    assert np.max(src[::3]) < 1e-24
    assert np.max(dst[::3]) < 1e-24
    a = np.arange(n)
    nu = src.reshape(3, n).sum(axis=0)
    lhs = dst.reshape(81, n).sum(axis=0)
    rhs = np.zeros(n)
    loss = abs(1-np.exp(2j*np.pi*shift*a/m))**2/1728
    for t, count in enumerate(p):
        rhs[a*pow(2, t, n) % n] += (count/216-(t == total)*loss)*nu
    assert np.max(lhs-rhs) < 1e-14
    assert abs(np.sum(rhs)-np.sum(nu*(1-loss))) < 1e-12
    print(f"twisted={twisted}, m={k}, prim. classes={2*n//3}, squared-norm ratio={sum(lhs)/sum(nu):.9f}")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--depth", type=int, default=9)
    args = parser.parse_args()
    counts = check_words()
    for k in range(2, args.depth+1):
        check_level(k, counts)
        check_level(k, counts, True)
