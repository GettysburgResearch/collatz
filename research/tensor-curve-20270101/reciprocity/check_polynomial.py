"""Finite algebra for Polynomial.md and Moments.md. Requires SymPy."""
from fractions import Fraction
from itertools import product
from math import comb
from sympy import Matrix, Poly, resultant, symbols

Z, Y = symbols("Z Y")


def branch(z, bit):
    return (3**bit * z + bit) / 2


def path(z, word):
    for bit in word:
        z = branch(z, bit)
        yield z


def mod(z, p):
    return z.numerator * pow(z.denominator, -1, p) % p


def separated(g):
    def composite(z, bit):
        return g.subs(Z, branch(z, bit))

    delta = Poly(composite(Z, 1) - composite(Z, 0), Z)
    initial = tuple(map(Fraction, delta.ground_roots()))
    assert len(initial) == delta.degree() == 2
    result = []
    for a in range(2):
        result.append(resultant(g - g.subs(Z, Y),
                                composite(Z, a) - composite(Y, 1-a), Y))
    roots = Poly(result[0] * result[1], Z)
    assert sum(roots.ground_roots().values()) == roots.degree()
    exceptional = set(map(Fraction, roots.ground_roots()))
    # All roots have v_2 >= -2, so B=2 works.
    assert all(x.denominator in (1, 2, 4) for x in exceptional)

    def residual(z):
        value = Fraction(1)
        for x in exceptional:
            value *= z-x
        return value

    tested = hits = 0
    for length in range(3, 7):
        words = list(product((0, 1), repeat=length-1))
        values = {
            (bit, w): tuple(residual(list(path(x, (bit,)+w))[-1])
                            for x in initial)
            for bit in (0, 1) for w in words
        }
        for a, b in product(words, repeat=2):
            u, v = values[0, a]
            y, z = values[1, b]
            # Up to leading coefficients, the resultant in U is
            # (u + U*y) * (v + U*z) after removing repeated roots.
            coefficients = (u*v, u*z+v*y, y*z)
            assert any(coefficients)
            tested += 1
            for p in (5, 7, 11, 13, 17, 19, 23, 29, 31):
                common = any(mod(s, p) == mod(t, p) == 0
                             for s, t in ((u, y), (v, z)))
                assert common == all(mod(c, p) == 0 for c in coefficients)
                hits += common
    return tested, hits


def restart(g):
    count = 0
    for period in range(1, 4):
        for w in product((0, 1), repeat=period):
            rows = []
            x, y = Z, Y
            for step in range(15):
                h = Poly(g.subs(Z, x)-g.subs(Z, y), Z, Y)
                rows.append([h.coeff_monomial(m) for m in (Z, Y, Z**2, Y**2)])
                x, y = branch(x, w[step % period]), branch(y, w[step % period])
            assert Matrix(rows[:4]).rank() == Matrix(rows).rank()
            count += 1
    return count


def independent_rows():
    # A row at offset l has binomial terms of distinct degrees.
    # Test independence and the polynomial-in-j recognition criterion.
    count = 0
    for width in range(1, 10):
        basis = Matrix([[comb(j+width, b) for b in range(width+1)]
                        for j in range(width+1)])
        assert abs(basis.det()) == 1
        count += 1

    def g(b, x):
        return x*x if b % 2 == 0 else x*x + x

    for start in (Fraction(-1, 2), Fraction(-1, 4)):
        for a, b in product(product((0, 1), repeat=3), repeat=2):
            left = list(path(start, (0,)+a))
            right = list(path(start, (1,)+b))
            for ell in range(len(left)):
                coefficients = [g(h, left[ell-h])-g(h, right[ell-h])
                                for h in range(ell+1)]
                evaluations = [sum(comb(j+ell, h)*value
                                   for h, value in enumerate(coefficients))
                               for j in range(ell+1)]
                assert any(evaluations) == any(coefficients)
                count += 1
    return count


if __name__ == "__main__":
    total = modular = ranks = 0
    for g in (Z**2, Z**2+2*Z, Z**2-3*Z):
        t, m = separated(g)
        total += t
        modular += m
        ranks += restart(g)
    print(f"{total} path pairs, {modular} modular intersections, "
          f"{ranks} restart ranks, {independent_rows()} binomial tests")
