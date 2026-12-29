"""Numerical cross-check of Count (1) against the unintegrated collision density.

Run with python -B check_count.py. Standard library only. This checks
constants in the calculus, not the scaling limit or a rigorous error bound.
"""

from math import asin, asinh, cos, erfc, exp, pi, sqrt


def mean(b):
    return 1 + (
        asin(sqrt(b)) + sqrt(b * (1-b))
        - asin(sqrt(b)/2) - sqrt(b * (4-b))
        + 3*sqrt(3)*asinh(sqrt(3*b/(4*(1-b))))
    ) / pi


def quadrature(n, end):
    """Gauss-Legendre nodes and weights on [0,end]."""
    for i in range(n):
        z = cos(pi * (i + 0.75)/(n + 0.5))
        for _ in range(20):
            prev, curr = 1.0, z
            for k in range(2, n+1):
                prev, curr = curr, ((2*k-1)*z*curr - (k-1)*prev)/k
            deriv = n*(prev-z*curr)/(1-z*z)
            step = curr/deriv
            z -= step
            if abs(step) < 2e-15:
                break
        else:
            raise ArithmeticError("quadrature root failed")
        yield end*(1+z)/2, end/((1-z*z)*deriv*deriv)


def excess_flux(x, a):
    # Three terms of Count (4) with s=1, omitting 1/(2 sqrt(pi)).
    # Subtract the single-pair limit 2*x*exp(-x*x) before integration.
    return (
        -x*exp(-x*x)*erfc((x+2*a)/sqrt(3))
        -(x+a)*exp(-(x+a)**2)*erfc((a-x)/sqrt(3))
        +a*exp(-a*a)*erfc((2*x+a)/sqrt(3))
    )


def by_collision_integral(b, n):
    # Substitute u=sqrt(s/tau) in Count (2), then use the two gap
    # variables in units sqrt(s). The subtracted term integrates exactly.
    limit = sqrt(b/(1-b))
    times = list(quadrature(n, limit))
    space = list(quadrature(n, 10))
    correction = 0.0
    for a, da in space:
        flux = sum(dx*excess_flux(x, a) for x, dx in space)
        integral = sum(du*u*u*exp(-(a*u)**2) for u, du in times)
        correction += da*a*flux*integral
    return 1 + 4*limit/pi + 8*correction/pi


if __name__ == "__main__":
    for b in (0.01, 0.1, 0.25, 0.5, 0.9, 0.99):
        target = mean(b)
        coarse = by_collision_integral(b, 64)
        fine = by_collision_integral(b, 128)
        assert abs(fine - target) < 1e-10
        assert abs(coarse - fine) < 1e-6
        print(f"b={b:.2f} mean={target:.10f} collision={fine:.10f}")
