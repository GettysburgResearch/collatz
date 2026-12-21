"""Exact algebra for signed count profiles and finite moment inversion."""
from fractions import Fraction as F
from math import exp, log2, pi, sqrt


def check_profile():
    # Treat log_2 3 as a symbolic parameter, evaluated at rational points.
    tests = 0
    for gamma in map(F, ("19/12", "65/41", "485/306")):
        mu = 1-gamma/2
        b = gamma/(2*mu)
        for x in range(1, 129):
            y, q = x, 0
            for t in range(70):
                d = y % 2
                u = t+F(2, 3)
                count = q+d*F(2, 3)
                z = u/(b*23)
                assert -z+(2*count-u)/23 == z*(gamma*count/u-1)/mu
                y, q = (3**d*y+d)//2, q+d
                tests += 1
    return tests


def check_interpolation():
    # Invert the first L moments (including the total) on L positions.
    for vals in ((-1, 0, 1), (-1, F(-1, 2000), 0, F(3, 8), 2, F(5, 2))):
        weights = [F((-1)**i, i+2) for i in range(len(vals))]
        moments = [sum(w*x**m for x, w in zip(vals, weights))
                   for m in range(len(vals))]
        for v, w in zip(vals, weights):
            poly = [F(1)]
            for x in vals:
                if x == v:
                    continue
                poly = [(a-x*b)/(v-x) for a, b in zip([0]+poly, poly+[0])]
            assert sum(a*b for a, b in zip(moments, poly)) == w


def check_mixtures():
    # Numerically integrate the two halves separately.
    dz = .0005
    bins = [dz*(j+.5) for j in range(24_000)]
    probs = [exp(-z*z/2)/sqrt(2*pi)*dz for z in bins]
    c = [.5, 1/sqrt(2*pi)]
    for m in range(2, 9):
        c.append((m-1)*c[m-2])
    for law in (((1., -1.),), ((.6, -1.), (.1, -.0001),
                               (.2, 0.), (.1, (log2(3)-1)/(1-log2(3)/2)))):
        for m in range(9):
            ref = c[m]*(1+sum(p*d**m for p, d in law))
            got = sum(w*(v**m+sum(p*(v*d)**m for p, d in law))
                      for v, w in zip(bins, probs))
            assert abs(got-ref) < 1e-7*max(1, abs(ref)), (m, got, ref)


if __name__ == "__main__":
    print("Signed profile evaluations", check_profile())
    check_interpolation()
    check_mixtures()
    print("Interpolation and two-sided mixture checks passed")
