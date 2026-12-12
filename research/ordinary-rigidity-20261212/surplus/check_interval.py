"""Exact-rational interval checks for DENSITY.md. Python 3, no packages."""
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import lru_cache


def check(test):
    if not test:
        raise ValueError("failed rational inequality")


@dataclass(frozen=True)
class Interval:
    lo: Q
    hi: Q

    def __add__(a, b):
        b = iv(b)
        return Interval(a.lo + b.lo, a.hi + b.hi)

    __radd__ = __add__

    def __neg__(a):
        return Interval(-a.hi, -a.lo)

    def __sub__(a, b):
        return a + (-iv(b))

    def __rsub__(a, b):
        return (-a) + b

    def __mul__(a, b):
        b = iv(b)
        values = [x*y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
        return Interval(min(values), max(values))

    __rmul__ = __mul__

    def __truediv__(a, b):
        b = iv(b)
        check(b.lo > 0)
        return a * Interval(1/b.hi, 1/b.lo)

    def __rtruediv__(a, b):
        return iv(b) / a

    def round_out(a):
        d = 1 << 75
        return Interval(Q((a.lo*d)//1, d), Q(-((-a.hi*d)//1), d))


def iv(a):
    if isinstance(a, Interval):
        return a
    check(isinstance(a, (int, Q)))
    return Interval(Q(a), Q(a))


def reduced_log(x):
    check(1 <= x <= 2)
    z = (x-1)/(x+1)
    value = Q(0)
    power = z
    for j in range(30):
        value += 2*power/(2*j+1)
        power *= z*z
    # Bound the positive tail of 2 atanh(z) by a geometric series.
    return Interval(value, value + 2*power/(61*(1-z*z))).round_out()


LN2 = reduced_log(Q(2))


@lru_cache(None)
def log_point(x):
    check(isinstance(x, Q) and x > 0)
    n = x.numerator.bit_length() - x.denominator.bit_length()
    if Q(2)**n > x:
        n -= 1
    return n*LN2 + reduced_log(x / Q(2)**n)


def ln(a):
    a = iv(a)
    return Interval(log_point(a.lo).lo, log_point(a.hi).hi)


def lg(a):
    return (ln(a)/LN2).round_out()


def entropy(x):
    check(0 < x < 1)
    return -x*lg(x)-(1-x)*lg(1-x)


def line(y):
    b = lg((1+2*y)/(1-y))/(3*y)
    a = entropy((1+2*y)/3)+(2-2*y)/3+b*y*y
    return a, b


GAMMA = lg(3)
LINES = [line(y) for y in (Q(1, 2), Q(3, 4), Q(7, 8))]
CUTS = [Q(1), Q(7, 4), Q(43, 16)]


def integral(c):
    check(c.lo > 1)
    total = iv(0)
    for i, (a, b) in enumerate(LINES):
        left = CUTS[i]
        if c.hi <= left:
            break
        check(c.lo >= left)
        right = c
        if i+1 < len(CUTS):
            cut = CUTS[i+1]
            if c.lo >= cut:
                right = iv(cut)
            else:
                check(c.hi <= cut)
        total += (a-b)*(right-left)+b*ln(right/left)
    return total


def endpoint(theta, k, s):
    h = entropy(theta)
    delta = Q(1, k) if k else Q(0)
    c = (1-delta)/(theta*GAMMA)
    w = lg((1+s*s)**k + (2*s)**k)/k-2*theta*lg(s)-h if k else iv(0)
    margin = h-w-theta*GAMMA-theta*integral(c)
    return (margin.lo*10**6)//1


def main():
    check(LN2.hi < Q(7, 10))
    for _, b in LINES:
        check(0 < b.lo <= b.hi < Q(17, 10))
    for i in (1, 2):
        x = 1 - 1/CUTS[i]
        a, b = LINES[i]
        aa, bb = LINES[i-1]
        check((a-b*x).lo > (aa-bb*x).hi)
    rows = [
        ("0.125", "0.15625", 6, "0.343"),
        ("0.15625", "0.20", 6, "0.39"),
        ("0.20", "0.25", 6, "0.46"),
        ("0.25", "0.54", 0, "1"),
        ("0.54", "0.56", 40, "1.2"),
    ]
    previous = Q(1, 8)
    least = 10**6
    for left, right, k, s in rows:
        check(Q(left) == previous and Q(right) > previous)
        check(k >= 2 or (not k and previous >= Q(1, 4)))
        margins = [endpoint(Q(t), k, Q(s)) for t in [left, right]]
        print(left, right, *margins)
        least = min(least, *margins)
        previous = Q(right)
    check(previous == Q(14, 25) and least > 10)
    print(f"PASS, minimum certified slack after exponent change >= {least-10} / 1000000")


if __name__ == "__main__":
    main()

