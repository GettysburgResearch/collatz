"""Rational interval checks for RECORDS.md, including the pressure column."""
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import lru_cache

SCALE = 10**24


def down(x):
    return Q((x * SCALE).__floor__(), SCALE)


def up(x):
    return -down(-x)


@dataclass(frozen=True)
class Box:
    lo: Q
    hi: Q

    def __add__(self, other):
        other = box(other)
        return Box(down(self.lo + other.lo), up(self.hi + other.hi))

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-box(other))

    def __rsub__(self, other):
        return box(other) + (-self)

    def __mul__(self, other):
        other = box(other)
        pp = [x * y for x in [self.lo, self.hi] for y in [other.lo, other.hi]]
        return Box(down(min(pp)), up(max(pp)))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = box(other)
        assert 0 < other.lo
        return self * Box(down(1 / other.hi), up(1 / other.lo))

    def __rtruediv__(self, other):
        return box(other) / self

    def inside(self, lo, hi):
        return Q(lo) < self.lo and self.hi < Q(hi)


def box(x):
    return x if isinstance(x, Box) else Box(Q(x), Q(x))


@lru_cache(None)
def logq(q):
    """log(q) = 2 atanh((q-1)/(q+1)). Use a geometric tail bound."""
    assert Q(1, 3) < q <= 3
    x = (q-1) / (q+1)
    val = Q(0)
    term = 2 * x
    for j in range(48):
        val += term / (2*j+1)
        term *= x*x
    err = abs(term) / (1-x*x)
    return Box(down(val-err), up(val+err))


def log(x):
    b0 = box(x)
    return Box(logq(b0.lo).lo, logq(b0.hi).hi)


a, b = log(2), log(3)
alpha = a / b


def I(r):
    return a + r*log(r) + (1-r)*log(1-r)


g0 = I(alpha) / a


def parameters(x):
    d = log(x/(1-x)) / b
    v = 1 - x/alpha
    intercept = I(x)/a + d*v
    z = 1 - intercept/g0
    return d, v, intercept, z


def cost(p, theta):
    return -theta * log(3*p) - (1-theta) * log(1-p)


def check_row(theta, x, capstr, pstr):
    theta, x = Q(theta), Q(x)
    d, _, intercept, z = parameters(x)
    ell = 1 - theta/alpha
    cap = a*ell*(1 - (intercept-d*ell)/(1-z*(1-ell)))
    tol = Q(1, 2 * 10**8)
    assert cap.inside(Q(capstr)-tol, Q(capstr)+tol)
    low, high = Q(pstr)-tol, Q(pstr)+tol
    assert Q(1, 2) < low < high < theta
    assert cost(low, theta).lo > cap.hi
    assert cost(high, theta).hi < cap.lo
    print(f"theta={theta} cap={capstr} p={pstr}")


def main():
    assert Q(".5478")**10000 * 3**5478 < 1
    cutoff = 1 / (1 + alpha*(1-alpha)*(4*b + 2*(1-alpha)*b*b))
    assert cutoff.hi < Q(".449")
    x = Q(".5435")
    _, v, _, z = parameters(x)
    assert z.inside(".4510", ".4512")
    assert (I(x)/a/v).hi < Q(".0395")
    assert g0.lo > Q(".0500")
    for row in [
        (".520", ".5140", ".12149309", ".50543436"),
        (".539", ".5230", ".10010956", ".50616371"),
        (".548", ".5262", ".09001647", ".50606627"),
        (".556", ".5290", ".08108075", ".50583002"),
        (".580", ".5361", ".05454339", ".50453022"),
        (".600", ".5412", ".03280805", ".50297358"),
        (".610", ".5435", ".02208831", ".50207728"),
        (".620", ".5435", ".01147441", ".50111592"),
        (".625", ".5435", ".00620856", ".50061339"),
    ]:
        check_row(*row)


if __name__ == "__main__":
    main()
