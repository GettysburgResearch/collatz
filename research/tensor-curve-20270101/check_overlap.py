"""Exact small algebra for Overlap and Robust. The asymptotics are not tested."""
from collections import Counter
from itertools import product
from math import comb, gcd
import sympy as sp


def auxiliary():
    u, v = sp.symbols('u v')
    checked = 0
    for k in [1, 2, 5, 7]:
        # Three distinct affine pullbacks on two actual trajectories.
        xx, yy, a, b, c, d = 27, 97, 1, 1, 0, 0
        windows = []
        for t in range(3):
            f = (3**t*u+c)**2+a*a
            g = (3**t*v+d)**2+b*b
            assert f.subs(u, 27) == a*a*(xx*xx+1)
            assert g.subs(v, 97) == b*b*(yy*yy+1)
            windows.append((sp.Poly(f, u), sp.Poly(g, v)))
            c, d = 3*c+a, 3*d+b
            xx, yy = 3*xx+1, 3*yy+1
            while xx % 2 == 0:
                a *= 2
                xx //= 2
            while yy % 2 == 0:
                b *= 2
                yy //= 2
        # Direct nullspace in a rectangular monomial basis.
        # A modest degree suffices to check the ideal and derivative identities.
        exps = list(product(range(4*k+1), range(5)))
        conditions = []
        for f, g in windows:
            rem1 = [sp.Poly(u**a, u).rem(f**k) for a in range(4*k+1)]
            rem2 = [sp.Poly(v**a, v).rem(g) for a in range(5)]
            for i, j in product(range(2*k), range(2)):
                conditions.append([rem1[a].nth(i)*rem2[b].nth(j) for a, b in exps])
        ker = sp.Matrix(conditions).nullspace()
        assert len(ker) >= len(exps)-12*k > 0
        for vec in ker[:2]:
            scale = sp.ilcm(*(z.q for z in vec))
            for f, g in windows:
                for j in range(k//2+1):
                    for x0, y0 in [(27, 97), (3, 47), (17, 11)]:
                        value = sum(int(z*scale)*comb(a, j)*x0**(a-j)*y0**b
                                    for z, (a, b) in zip(vec, exps) if a >= j)
                        q = gcd(int(f.eval(x0))**(k-j), int(g.eval(y0)))
                        for p in [2, 3]:
                            while q % p == 0:
                                q //= p
                        assert value % q == 0
                        checked += 1
    return checked


def wronskians():
    u = sp.Symbol('u')
    checked = 0
    for t, x in product(range(5, 16), (3, 5, 11)):
        cols = [1+u, 2+u**2, (u-x)**t+u**2+3+u]
        w = sp.Poly(sp.wronskian(cols, u), u)
        assert not w.is_zero
        assert w.rem(sp.Poly((u-x)**(t-2), u)).is_zero
        assert w.TC() % x**(t-2) == 0
        checked += 1
    return checked


def dilations():
    # Compare the expanded operator with the dilated shifts modulo ell.
    checks = 0
    for ell, n in product((5, 7, 11), range(3, 15)):
        for shifts in product(range(n), repeat=2):
            hs, coeffs = (0, *shifts), (1, 1, -2)
            c = [1]+[0]*(n-1)
            for _ in range(ell):
                c = [sum(a*c[(i-h) % n] for h, a in zip(hs, coeffs))
                     for i in range(n)]
            rhs = Counter()
            for h, a in zip(hs, coeffs):
                rhs[ell*h % n] += a
            assert all((x-rhs[i]) % ell == 0 for i, x in enumerate(c))
            checks += 1
    return checks


if __name__ == "__main__":
    print("auxiliary derivative divisibilities:", auxiliary())
    print("Wronskian multiplicity checks:", wronskians())
    print("finite translation identities:", dilations())
