"""Finite checks for SEPARATION.md and WRONSKIAN.md. Uses SymPy 1.14."""
from fractions import Fraction
from itertools import combinations
from math import gcd
from sympy import Matrix, Poly, diff, expand, resultant, symbols

T, z = symbols('T z')


def check(ok, data):
    if not ok:
        raise ArithmeticError(data)


def weight_range(p, rho):
    w = [rho*j+h for j, h in Poly(p, T, z).monoms()]
    return min(w), max(w)


def test_derivation():
    circuits = 0
    minors = 0
    for e, b, rho in [(2, [1, 1, 0], Fraction(1, 2)),
                      (2, [1, 2, 0], Fraction(2, 3)),
                      (3, [1, 1, 1, 0], Fraction(1, 3)),
                      (3, [1, 2, 1, 0], Fraction(3, 5))]:
        # Eisenstein at z. All but the leading coefficient are negative.
        H = T**e - sum(T**j*z**b[j] for j in range(e))
        l, r = weight_range(H, rho)
        U = T * diff(H, T)
        V = z * diff(H, z)
        def deriv(g):
            return expand(U*z*diff(g, z) - V*T*diff(g, T))
        check(deriv(H) == 0, H)
        rows = []
        a = [1]*(e+1)
        for n in range(e):
            for j, poly in enumerate(a):
                lo, hi = weight_range(poly, rho)
                check(n*l <= lo and hi <= n*r, (H, n, j))
                check(Poly(poly, T).degree() <= n*e, (H, n, j))
            rows.append(a)
            a = [expand(deriv(g) + (b[j]*U-j*V)*g) for j, g in enumerate(a)]
        K = e*(e-1)//2
        D = e*K
        norms = []
        for j in range(e+1):
            M = Matrix([[v for i, v in enumerate(row) if i != j] for row in rows])
            minor = expand((-1)**j * M.det())
            norm = expand(resultant(H, minor, T))
            check(norm != 0, (H, minor))
            lo, hi = weight_range(norm, rho)
            check((D+e*K)*l - rho*e*D <= lo and hi <= (D+e*K)*r - rho*e*D,
                  (H, norm, (lo, hi)))
            # The sign of an order-swapped resultant is immaterial to support.
            norms.append((lo, hi))
            minors += 1
        for i, j in combinations(range(e+1), 2):
            offset = i-j + e*(b[i]-b[j])
            check(all(norms[i][h]-norms[j][h] == offset for h in [0, 1]),
                  (H, i, j, norms))
            check(abs(offset) <= 2*e*K*(r-l), (H, i, j))
        circuits += 1
    return circuits, minors


def test_periods():
    periods = pairings = dets = 0
    for b in range(2, 10):
        for a in range(1, b):
            if gcd(a, b) != 1:
                continue
            m = 3*b
            L = 6*m
            Q = [a*i//b for i in range(L)]
            q = Q[:m+1]
            rho = Fraction(a, b)+Fraction(1, 20*b*m)
            c = Fraction(1, 2*b)
            eta = [j*rho-q[j] for j in range(m+1)]
            # det((U_{i+j})) at z=2, including the exact companion multiplier.
            old = None
            for u in range(7):
                val = Matrix([[2**Q[u+i+j] for i in range(b)] for j in range(b)]).det()
                check(val != 0, (a, b, u))
                if old is not None:
                    check(val == old*(-1)**(b+1)*2**a, (a, b, u, val))
                old = val
                dets += 1
            for k in range(1, min(b, 4)+1):
                for A in combinations(range(b), k):
                    B = [j+b*(1+j%2) for j in A]
                    for side in (A, B):
                        check(all(abs(eta[i]-eta[j]) >= c for i, j in combinations(side, 2)), side)
                    for i in range(b):
                        ea = sorted(Q[i+j]-q[j] for j in A)
                        eb = sorted(Q[i+j]-q[j] for j in B)
                        check(ea == eb and ea[-1]-ea[0] <= 1, (a, b, A, B))
                    d = 0
                    for i in A:
                        partners = [j for j in B if abs(eta[i]-eta[j]) < c/2]
                        check(len(partners) == 1, (i, partners))
                        j = partners[0]
                        check((j-i)*a == b*(q[j]-q[i]), (i, j))
                        d = gcd(d, j-i)
                        pairings += 1
                    check(all(b*(Q[i+d]-Q[i]) == a*d for i in range(L-d)), (a, b, d))
                    periods += 1
    return periods, pairings, dets


if __name__ == '__main__':
    circuits, minors = test_derivation()
    periods, pairings, dets = test_periods()
    print(dict(circuits=circuits, minors=minors, periods=periods, pairs=pairings,
               determinant_steps=dets))
