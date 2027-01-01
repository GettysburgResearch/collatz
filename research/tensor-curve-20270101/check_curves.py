"""Exact bounded checks for Curves and Signs. No analytic claims tested."""
from fractions import Fraction as F
from itertools import product
from math import comb
from collections import Counter


def curve(x):
    a, b = (3*x + 1)**2, 9*x*x
    d = 1728*b - a
    c, e = 3*a*d, 2*a*d*d
    disc = -16*(4*c**3 + 27*e**2)
    assert disc == -16*108*a*a*d**3*(a+d)
    assert F(1728*4*c**3, -disc//16) == F(a, b)
    assert (a - x*x) % 3 == 0
    return c, e, disc


def direct_trace(p, model):
    c, e, disc = model
    if disc % p == 0:
        return 0
    counts = Counter(y*y % p for y in range(p))
    n = 1 + sum(counts[(x**3+c*x+e) % p] for x in range(p))
    return p+1-n


def trace(p, model):
    c, e, disc = model
    if disc % p == 0:
        return 0
    t = 0
    for x in range(p):
        z = pow(x**3+c*x+e, (p-1)//2, p)
        t += 1 if z == p-1 else -z
    return t


def bernstein(j, z, side):
    m = 2*4**j+1
    p = (1+z)/2
    b = sum(comb(m, i)*p**i*(1-p)**(m-i) for i in range(m//2+1, m+1))
    r = (1-z*z)**(4**j)
    b = b if side else 1-b
    assert abs(b-int((z > 0) == side)) <= r
    return b, r


def enclosure(values, sides, budget):
    polys = [[bernstein(j, z, side) for j in range(budget+1)]
             for z, side in zip(values, sides)]

    def expand(i, u):
        if i == len(values):
            return 1, 0
        s, error = 0, polys[i][u][1]
        last_b, last_r = 0, 0
        for j in range(u+1):
            b, r = polys[i][j]
            inner, radius = expand(i+1, u-j)
            s += (b-last_b)*inner
            error += radius*(r+last_r if j else 1)
            last_b, last_r = b, r
        return s, error

    value, radius = expand(0, budget)
    assert abs(value-int(all((z > 0) == b for z, b in zip(values, sides)))) <= radius


def run():
    models = [curve(x) for x in range(1, 241) if x % 3]
    tests = 0
    for p in (5, 7, 11, 13, 17, 19, 23, 29, 31, 41, 71, 101):
        for model in models:
            t = trace(p, model)
            assert t == direct_trace(p, model) and t*t <= 4*p
            tests += 1
    blocks = 0
    for z in product(map(F, ('-1', '-1/2', '0', '2/3', '1')), repeat=3):
        for signs in product((False, True), repeat=3):
            enclosure(z, signs, 2)
            blocks += 1
    overlaps = 0
    for n in range(2, 12):
        words = list(product((0, 1), repeat=n))
        for k in range(1, n):
            for shift in range(1, n-k+1):
                assert sum(w[:k] == w[shift:shift+k] for w in words) == 2**(n-k)
                overlaps += 1
    print(f"{len(models)} models, {tests} traces, {blocks} polynomial bounds,"
          f" {overlaps} overlap tests")


if __name__ == "__main__":
    run()
