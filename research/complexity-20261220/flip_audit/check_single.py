"""Interval enclosures for the two prefactors and exact finite toggle checks.

Uses only integer arithmetic and Fraction. Does not check any limit theorem.
"""
from fractions import Fraction as Q
from math import isqrt


class Interval:
    def __init__(self, low, high=None):
        self.lo = Q(low)
        self.hi = Q(low if high is None else high)
        assert self.lo <= self.hi

    def __add__(self, other):
        other = wrap(other)
        return Interval(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-wrap(other))

    def __rsub__(self, other):
        return wrap(other) + (-self)

    def __mul__(self, other):
        other = wrap(other)
        products = [x*y for x in (self.lo, self.hi) for y in (other.lo, other.hi)]
        return Interval(min(products), max(products))

    __rmul__ = __mul__

    def inverse(self):
        assert self.lo > 0
        return Interval(1 / self.hi, 1 / self.lo)

    def __truediv__(self, other):
        return self * wrap(other).inverse()

    def __rtruediv__(self, other):
        return wrap(other) * self.inverse()

    def sqrt(self):
        scale = 10**36
        lower = isqrt(int(self.lo * scale**2))
        upper = isqrt(int(self.hi * scale**2)) + 1
        assert self.lo >= 0
        return Interval(Q(lower, scale), Q(upper, scale))


def wrap(value):
    return value if isinstance(value, Interval) else Interval(value)


def series(x, alternating):
    """atan(x) or atanh(x) with a geometric remainder."""
    assert abs(x) <= Q(1, 2)
    terms = 48
    a = x
    total = Q(0)
    for j in range(terms):
        total += a / (2*j + 1)
        a *= -x*x if alternating else x*x
    rem = abs(a)/((2*terms+1)*(1-x*x))
    return Interval(total - rem, total + rem)


def log_integer(m):
    return 2 * series(Q(m-1, m+1), False)


PI = 16 * series(Q(1, 5), True) - 4 * series(Q(1, 239), True)
MU = 1 - log_integer(3)/(2*log_integer(2))
R = (1 - MU).sqrt()


def atan_near_one(y):
    x = (y-1)/(y+1)
    return PI/4 + Interval(series(x.lo, True).lo, series(x.hi, True).hi)


def primitive(z):
    slope = Interval(z/(1-z)).sqrt()
    # arcsin(sqrt(z)) = atan(sqrt(z/(1-z))).
    return (2/PI) * ((z-1/MU)*atan_near_one(R*slope) + R*atan_near_one(slope)/MU)


def constants():
    middle = 6 * (primitive(Q(2, 3)) - primitive(Q(1, 3)))
    whole = 2*R/(1+R)
    for name, value in [('middle', middle), ('whole', whole)]:
        digits = 18
        scale = 10**digits
        lower = int(value.lo * scale)
        upper = int(value.hi * scale)+1
        assert 0 < lower < upper == lower + 1 < scale
        print(f"{name} prefactor in ({lower}, {upper}) / 10^{digits}")
    assert Q(9275116040809, 10**13) < middle.lo <= middle.hi < Q(9275116040810, 10**13)
    assert Q(9419188351754, 10**13) < whole.lo <= whole.hi < Q(9419188351755, 10**13)


def hit(x, target, time):
    for j in range(time + 1):
        if x == target:
            return 1
        if j < time:
            x = (3*x+1)//2 if x % 2 else x//2
    return 0


def finite(n, target):
    size = 1 << n
    values = [hit(size+x, target, 5*n) for x in range(size)]
    spectrum = values[:]
    for i in range(n):
        stride = 1 << i
        for x in range(size):
            if not x & stride:
                a, b = spectrum[x], spectrum[x+stride]
                spectrum[x], spectrum[x+stride] = a+b, a-b
    assert sum(y*y for y in spectrum) == size * sum(values)
    observed = []
    for i in range(n):
        step = 1 << i
        changes = sum(values[x] != values[x ^ step] for x in range(size))
        unilateral = sum(values[x] != values[x+step]
                         for x in range(size) if not x & step)
        energy = sum(spectrum[x]**2 for x in range(size) if x & step)
        assert 2*unilateral == changes
        assert changes*size == 4*energy
        observed.append(changes)
    middle = [c for i, c in enumerate(observed) if n <= 3*i < 2*n]
    print(f"n={n} target={target} hits={sum(values)}"
          f" D_mid={Q(sum(middle), size*len(middle))}"
          f" D_all={Q(sum(observed), size*n)}")


if __name__ == "__main__":
    constants()
    for bits in (6, 9, 12, 15):
        for b in (1, 5):
            finite(bits, b)
