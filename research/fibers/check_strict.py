"""Exact rational enclosures for the scalar steps of Strict and Follower."""
from fractions import Fraction as F
from math import comb


def log2_interval(x):
    """Return rational endpoints via an odd-power geometric majorant."""
    def ln(y):
        assert y > 0
        t = (y - 1) / (y + 1)
        n = 75
        mid = 2 * sum(t ** (2*i+1) / (2*i+1) for i in range(n))
        err = 2 * abs(t) ** (2*n+1) / ((2*n+1) * (1-t*t))
        return mid-err, mid+err
    lo, hi = ln(F(x))
    a, b = ln(F(2))
    vals = [w/z for w in (lo, hi) for z in (a, b)]
    scale = 10**21
    return F((min(vals)*scale)//1, scale), -F((-max(vals)*scale)//1, scale)


def check():
    # The checks below are affine in the logs except for products
    # with gamma. Test all endpoint combinations for gamma and evaluate
    # the remaining expressions in interval arithmetic.
    class Box:
        def __init__(self, lo, hi=None):
            self.l = F(lo)
            self.r = F(lo if hi is None else hi)

        def __neg__(self):
            return Box(-self.r, -self.l)

        def __add__(self, v):
            v = box(v)
            return Box(self.l+v.l, self.r+v.r)

        __radd__ = __add__

        def __sub__(self, v):
            return self + (-v)

        def __rsub__(self, v):
            return -self + v

        def __mul__(self, v):
            v = box(v)
            vals = [a*b for a in (self.l, self.r) for b in (v.l, v.r)]
            return Box(min(vals), max(vals))

        __rmul__ = __mul__

        def __rtruediv__(self, v):
            assert self.l > 0
            return box(v) * Box(1/self.r, 1/self.l)

        def __truediv__(self, v):
            return self * (1/box(v))

    def box(a):
        return a if isinstance(a, Box) else Box(a)

    def log(x):
        return Box(*log2_interval(x))

    def odds(x):
        return log(x/(1-x))

    def entropy(x):
        return -x*log(x)-(1-x)*log(1-x)

    beta, p = F('.54'), F('.50665')
    c, d = F('.2942261'), F('.0493426')
    lo, hi = F('.63092'), F('.63093')
    for gamma in log2_interval(3):
        assert lo < 1/gamma < hi
        g = 1-gamma*beta
        J = lambda x: entropy(p)-odds(p)*(x-p)-gamma*x
        h = J(beta)/g
        assert h.l > F('.99023')
        loss = 1/(1-entropy(lo)) + 1/(1-entropy(F('.33')))
        assert (F(4, 9)*(1-(1-h)*loss)).l > F('.306')
        assert F(9, 14)*odds(beta).r < odds(lo).l
        assert d > g*F(9, 14)*odds(beta).r
        delta = F(9, 14)*F('.3')*(1-entropy(beta))
        assert (entropy(lo)+F(9, 14)*odds(beta)*(hi-beta)).r < (h+delta).l
        for x in [0, hi]:
            for use_G, w in [(True, F('.5239516')), (False, hi)]:
                T = entropy(w) - odds(w)*(x-w)
                v = T-gamma*x if use_G else 0
                margin = J(beta)+g*delta-(g*T+c*(v-J(x))+d*(x-beta))
                assert margin.l > F('.000005')
        assert (1-gamma*p) > F('.196')
        assert (1-entropy(p)).r < F('.00013')
        assert F('1.03')-p*F('2.03')-F('.0002') > F('.001')
        assert F('.66')*gamma > F('1.04')
        assert gamma*gamma*F('.01')*F('.694')/8/(1-gamma/2) < F('.011')
    assert all(comb(10, 2*j) <= comb(5, j)*3**(2*j) for j in range(6))
    print("Strict and Follower numerical comparisons passed")


if __name__ == "__main__":
    check()
