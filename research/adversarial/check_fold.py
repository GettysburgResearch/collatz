"""Exact lifts, bounded arithmetic checks and normal calibration of Fold.md."""
from math import erf, erfc, isqrt, log2, sqrt
from fractions import Fraction as F


def state(x, n):
    grade = 0
    for _ in range(n):
        b = x & 1
        grade += b
        x = (3*x + 1 if b else x) // 2
    return x, grade


def extended(yq, w, r):
    y, q = yq
    z, h = state(y + 3**q * w, r)
    return z, h + q


def verify():
    num = hit = 0
    for r in range(2, 10):
        m = int(r / (1 - log2(3)/2))
        assert 2**(2*m) <= 2**(2*r)*3**m
        assert 2**(2*(m+1)) > 2**(2*r)*3**(m+1)
        d = isqrt(16 * r)
        assert d < m
        q = state(1 << d, m)
        assert q[0] in (1, 2) and q[1] == (m-d+1)//2
        for w in range(1 << r):
            high = w + (1 << (2*r))
            b = state((high << m) + (1 << d), m+r)
            assert b == extended(q, high, r)
            b0 = extended(q, w, r)
            for x in range(1 << r, 2 << r):
                a = state((high << m) + x, m+r)
                xq = state(x, m)
                assert a == extended(xq, high, r)
                assert (a == b) == (extended(xq, w, r) == b0)
                num += 1
                hit += a == b
    print(num, "lift comparisons,", hit, "mergers")
def spectrum():
    # Finite polynomial extraction, allowing repeated frequencies.
    slopes = [F(q, p) for p in range(1, 18) for q in range(1, p)
              if 3**q < 2**p and 2*q >= p]
    masses = {x: F(slopes.count(x), len(slopes)) for x in set(slopes)}
    assert sum(masses.values()) == 1 and len(masses) < len(slopes)
    # A rational stand-in for 1/gamma only for this algebraic identity.
    lam = {x: 1/(F(631, 1000)-x)**2 for x in masses}
    moments = [sum(masses[x]*lam[x]**k for x in masses)
               for k in range(len(masses))]
    for x in masses:
        poly = [F(1)]
        for y in masses:
            if y == x:
                continue
            d = lam[x] - lam[y]
            poly = [(-lam[y]*a + b)/d for a, b in zip(poly+[0], [0]+poly)]
        assert sum(a*b for a, b in zip(poly, moments)) == masses[x]
    print(len(lam), "distinct test frequencies")


def calibration():
    rho = 1-log2(3)/2
    c = 1/log2(3) - 1/2
    def band(d):
        k = sqrt(2*rho)*c/d
        return (erf(2.5*k)-erf(1.5*k))/2
    top = band(c)
    nxt = band(1/log2(3)-1/log2(10/3))
    assert .07449926 < top < .07449927 and 0 < nxt < .0006
    print("threshold", erfc(.5), "standard", top, "nonstandard cap", nxt)


if __name__ == "__main__":
    verify()
    spectrum()
    calibration()
