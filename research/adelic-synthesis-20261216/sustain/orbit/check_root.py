"""Finite arithmetic and circle-energy checks for ROOT.md. Requires SymPy."""
from itertools import combinations
from math import exp, log, prod, sqrt

import sympy as sp

Y = sp.Symbol('Y')


def order_two(n):
    n = abs(int(n))
    assert n
    return (n & -n).bit_length() - 1


def check(start, n):
    x = start
    powers = [0]
    for _ in range(n):
        a = order_two(3*x + 1)
        x = (3*x + 1) >> a
        powers.append(powers[-1] + a)
    p = sp.Poly.from_list([start] + [2**v for v in powers[:-1]], Y)
    assert p.eval(3) == x * 2**powers[-1]
    coeff, fs = p.factor_list()
    assert coeff == 1
    special = [(f, k) for f, k in fs if f.eval(3) % 2 == 0]
    assert len(special) == 1 and special[0][1] == 1
    u = special[0][0]
    assert order_two(u.eval(3)) == powers[-1]
    assert u.degree() * log(6) + 1e-10 >= n * log(3) - log(x)
    z3 = int(p.eval(3)) / 3**n
    assert z3 > start

    for count in range(1, len(fs)+1):
        for subset in combinations(fs, count):
            f = prod(a for a, _ in subset)
            g = p.exquo(f)
            d = f.degree()
            discr = abs(int(f.discriminant()))
            assert discr
            roots = None
            if d <= 14:
                roots = [complex(z) for z in f.nroots(n=16, maxsteps=300)]
            for R in (2, 2.25, 2.75, 3):
                E = log(start + sum(2**v / R**(k+1)
                                    for k, v in enumerate(powers[:-1])))
                D = max((k+1)*log(R) - v*log(2)
                        for k, v in enumerate(powers[:-1]))
                assert order_two(discr)*log(2) + 1e-8 >= (d-1)*(d*log(R)-2*D)
                for t in (0.2, 0.55, 0.9, n/(n+E+D)):
                    delta = log(2/(1+t))
                    L = -log(1-t)
                    B = 2*(d-1)*(D+E) + d*(d-1)*delta + d*L
                    tol = E + n*delta + sqrt(B*L) + 1e-8
                    assert abs(log(int(f.eval(3))) - d*log(3)) <= tol
                    assert abs(log(int(g.eval(3))) - (n-d)*log(3)) <= tol
                    if roots:
                        w = [z/R if abs(z) <= R else R/z.conjugate() for z in roots]
                        energy = -sum(log(abs(1 - t*a*b.conjugate()))
                                      for a in w for b in w)
                        assert -1e-8 <= energy <= B + 1e-8
    return d, u.degree(), len(fs)


if __name__ == '__main__':
    samples = [(s, n) for s in range(1, 80, 2) for n in (1, 2, 5, 8, 11)]
    samples += [(s, 3) for s in (51, 455, 905, 955)]
    samples += [(2**m - 1, m) for m in (6, 9, 12, 15, 18, 24, 30)]
    checks = [check(*pair) for pair in samples]
    print(len(checks), 'prefixes,', sum(k > 1 for _, _, k in checks),
          'with more than one distinct factor')
