"""Finite controls for the spectrum and projected step functions.

Uses exact integer fibre sums and floating point Fourier comparisons
with an explicit tolerance. These checks do not test any limiting law.
"""
from cmath import exp, pi
from math import comb


def check(ok):
    if not ok:
        raise AssertionError("spectral control failed")


def marked(n, x):
    grade = 0
    for _ in range(n):
        b = x % 2
        grade += b
        x = (3**b*x+b)//2
    return grade, 2*(x % 2)-1


def test():
    vectors = modes = samples = tails = 0
    for n in range(1, 8):
        p = 2**(n+1)
        labels = [marked(n, x) for x in range(p)]
        roots = [exp(-2j*pi*x/p) for x in range(p)]
        for q in [None, *range(n+1)]:
            values = [sign if q is None or q == grade else 0
                      for grade, sign in labels]
            fourier = [sum(values[x]*roots[x*h % p] for x in range(p))/p
                       for h in range(p)]
            check(max(abs(z) for z in fourier[::2]) < 1e-10)
            mass = sum(abs(z)**2 for z in fourier)
            wanted = 1 if q is None else comb(n, q)/2**n
            check(abs(mass-wanted) < 1e-10)
            vectors += 1
            for k in range(0, 5):
                d = 3**k
                projected = [sum(values[(1+(x+p*i)//d) % p] for i in range(d))
                             for x in range(p)]
                inv = pow(d, -1, p)
                for x in range(p):
                    check(projected[x] ==
                          sum(values[(x+i)*inv % p] for i in range(1, d+1)))
                    samples += 1
                for c in range(-p//2, p//2):
                    direct = sum(projected[x]*roots[x*c % p] for x in range(p))/(p*d)
                    factor = sum(roots[-i*c % p] for i in range(1, d+1))/d
                    check(abs(direct-fourier[d*c % p]*factor) < 1e-10)
                    modes += 1
                kept = sum(abs(fourier[h])**2 for h in range(-p//2, p//2)
                           if h % d == 0)
                if k:
                    check(kept <= prev+1e-10)
                prev = kept
                tails += 1
    print(dict(vectors=vectors, modes=modes, samples=samples, valuation_tails=tails))


if __name__ == "__main__":
    test()
