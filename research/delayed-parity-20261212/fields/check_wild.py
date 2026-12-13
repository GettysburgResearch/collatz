"""Exact derivative windows and averages via unit-character orthogonality."""
from collections import Counter
from fractions import Fraction
from math import prod


def check(value):
    if not value:
        raise AssertionError()


def exponents(m):
    e = [1]
    for j in range(1, m):
        e = [-3**j*x + 4**j*y for x, y in zip(e+[0], [0]+e)]
    return e


def orders():
    tests = 0
    for m in range(1, 11):
        e = exponents(m)
        for l in range(1, m+1):
            s = sum(a*Fraction(3, 4)**(j*l) for j, a in enumerate(e))
            check((s == 0) == (l < m))
            tests += 1
    return tests


def values(n, p, m):
    k = n*(2 if p == 2 else 1)
    q = p**k
    xs = [1+3**i*4**(n-i) for i in range(n)]
    e = exponents(m)
    hist = Counter()
    for i in range(n+1-m):
        u = prod(pow(xs[i+j], a, q) for j, a in enumerate(e)) % q
        hist[u] += 1
        depth = 2*(n-i) if p == 2 else i
        if m == 2 and depth >= 3:
            predicted = 2*depth+(-3 if p == 2 else 1)
            check((u == 1) == (predicted >= k))
    if m == 1:
        check(len(hist) == n)
    if m == 2:
        check(abs(hist[1] - n//2) <= 2)
    target = Fraction(m-1, m)
    mse = sum(Fraction(c, n)**2 for c in hist.values())
    mse += target**2 - 2*target*hist[1]/n
    check(mse >= 0)
    return hist[1], mse


if __name__ == "__main__":
    print("Exact log-derivative tests", orders())
    for p in (2, 3):
        for m in (1, 2, 3, 4):
            for n in (16, 32, 64, 128):
                hits, mse = values(n, p, m)
            print("p, m, N, exact identity hits, mean square error",
                  p, m, n, hits, mse)
