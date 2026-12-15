"""Exact phase and age calculations behind LAGS. No asymptotic claim."""

from fractions import Fraction
from math import exp, log2


def align(phase1, phase2, period, k):
    return any((phase1+j) % period == phase2 for j in range(k))


def phase_count(period, k):
    return sum(align(i, j, period, k)
               for i in range(period) for j in range(period))


def check_phase(period):
    rates = [Fraction(phase_count(period, k), period**2)
             for k in range(0, 39)]
    for k, value in enumerate(rates):
        assert value == min(1, Fraction(k, period))
    for k in range(1, len(rates)-1):
        assert k*(2*rates[k]-rates[k+1]-rates[k-1]) == (k == period)


def check_ray():
    count = 0
    for t1 in range(0, 25):
        for t2 in range(0, 25):
            for deadline in range(max(t1, t2), 36):
                u, v = deadline-t1, deadline-t2
                lag = next(t for t in range(37) if u+t == v or v+t == u)
                assert lag == abs(t1-t2)
                count += 1
    return count


def check_integral():
    # In the variable v the limiting density is 2*mu*v*exp(-mu*v*v).
    gamma = log2(3)
    mu = 1-gamma/2
    scale = gamma/mu**1.5
    for s in (scale, 2*scale, 3*scale):
        upper = s*mu/gamma
        step = upper/100000
        area = sum(2*mu*v*exp(-mu*v*v)*step
                   for v in ((i+0.5)*step for i in range(100000)))
        assert abs(area - (1-exp(-mu**3*s*s/gamma**2))) < 2e-10


if __name__ == "__main__":
    for d in range(1, 38):
        check_phase(d)
    n = check_ray()
    check_integral()
    print(f"37 period inversions, {n} ray shifts, 3 Gaussian integral checks")

