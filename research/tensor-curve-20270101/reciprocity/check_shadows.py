"""Finite algebra in Shadows.md. Requires SymPy."""
from fractions import Fraction as F
from itertools import product
from math import prod
from sympy import Matrix, Poly, resultant, symbols

u, z = symbols("u z")


def trajectory(x, bits):
    value = F(x)
    for e in bits:
        value = (3**e * value + e) / 2
    return value


def words(max_length):
    for d in range(1, max_length+1):
        yield from product((0, 1), repeat=d)


def power_tests():
    tested = 0
    for w in words(8):
        a = F(3**sum(w), 2**len(w))
        b = trajectory(0, w)
        center = b / (1-a)
        assert a.denominator == 2**len(w)
        assert trajectory(center, w) == center
        for h in range(1, 7):
            x = F(11, 7)
            assert trajectory(x, w*h) == center + a**h * (x-center)
            tested += 1
    return tested


def transport_tests():
    f = z**2 - (u**2+1)
    checked = 0
    for w in words(5):
        r = len(w)
        a = F(3**sum(w), 2**r)
        b = trajectory(0, w)
        exact = (z-b)**2 - a**2*((u-r)**2+1)
        swapped = exact.subs({u: u+r, z: a*z+b})
        assert resultant(f, swapped, z) == 0
        checked += 1
        for label in (z**2 - u-1, f):
            g = label.subs({u: u+r, z: a*z+b})
            res = Poly(resultant(f, g, z), u)
            assert not res.is_zero and res.degree() <= 4
            for n in (0, 1, 5):
                assert res.eval(n) == resultant(f.subs(u, n), g.subs(u, n), z)
            checked += 1
    return checked


def obstruction_tests():
    # The full list is needed. Every proper sublist has a common root.
    for d in range(1, 9):
        polys = [Poly(prod(z-j for j in range(d+1) if j != i), z)
                 for i in range(d+1)]
        matrix = Matrix(d+1, d+1, lambda i, j: polys[j].nth(i))
        determinant = matrix.det()
        assert determinant
        weights = matrix.inv()[:, 0] * determinant
        assert all(value.is_integer for value in weights)
        total = sum(weight * poly.as_expr()
                    for weight, poly in zip(weights, polys))
        assert Poly(total, z).as_expr() == determinant
    return d


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    print("block powers", power_tests(), "transport pairs", transport_tests(),
          "obstruction matrices", obstruction_tests())
