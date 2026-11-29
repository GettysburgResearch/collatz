"""Certify the critical-row margins in the generic-prime large-sieve estimates."""
from fractions import Fraction as F


def log_bounds(x):
    assert x >= 1
    t = (x-1)/(x+1)
    terms = 24
    lo = sum(2*t**(2*j+1)/(2*j+1) for j in range(terms))
    tail = 2*t**(2*terms+1)/((2*terms+1)*(1-t*t))
    return lo, lo+tail


def main():
    lo, hi = F(630,1000), F(632,1000)
    assert 3**630 < 2**1000 < 3**632
    x2 = hi*hi + (1-hi)**2
    y2 = 3*hi**2 + 2*(1-hi)**2
    h_lower = hi*log_bounds(1/hi)[0] + (1-hi)*log_bounds(1/(1-hi))[0]
    b_upper = log_bounds(F(2))[1] + hi*log_bounds(F(3,2))[1]
    assert lo > F(1,2) and hi < 1
    assert log_bounds(y2)[1]/2 < F(20,100)
    assert log_bounds(1/x2)[0]/2 > F(30,100)
    assert log_bounds(F(3))[1]/4 < F(28,100)
    assert h_lower > F(65,100) and b_upper-h_lower < F(30,100)
    print("critical-grade localization and five exact logarithmic margins passed")


if __name__ == "__main__":
    main()
