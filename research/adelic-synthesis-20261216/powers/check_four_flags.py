"""Finite controls for FOUR_FLAGS.md. Python 3, standard library only.

No formal verification of the external height comparison is claimed.
Use integer comparisons on log enclosures, including a conservative log test.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import gcd
from decimal import Decimal, localcontext


def require(p):
    if not p:
        raise ValueError("control failed")


def log_interval(x):
    # Sum the series for 2 atanh((x-1)/(x+1)), for 1 <= x <= 3.
    y = Q(x - 1, x + 1)
    require(0 <= y <= Q(1, 2))
    lower = 2 * sum(y ** (2*k+1) / (2*k+1) for k in range(30))
    return lower, lower + 2*y**61 / (61*(1-y*y))


def constants():
    l, u = log_interval(2)
    p, q = log_interval(3)
    d, e = Q(82842712, 10**8), Q(37841422, 10**8)
    require((d/2 + 1)**2 < 2 and (e/2 + 1)**4 < 2)
    require((d-1)*q + e*l > Q(738, 10000))
    require(d + e - 1 > Q(2068, 10000))
    # The gamma+log(2pi) enclosure is from Beal, log bounds section.
    overhead = (2*u - Q(241509272, 10**8) + Q(1, 4))/2
    require(overhead < Q(-389, 1000))
    require(4*(Q(3, 2)*u + q/2 + overhead) < 5)
    require((1 + Q(82843, 2*10**5))**2 > 2)
    require((1 + Q(37842, 2*10**5))**4 > 2)
    require(2**158 < Q(3)**100)


@lru_cache(None)
def simple(value):
    require(value > 0)
    p, out = 2, 1
    while p*p <= value:
        if value % p == 0:
            value //= p
            if value % p:
                out *= p
            while value % p == 0:
                value //= p
        p = 3 if p == 2 else p + 2
    return out * value


@lru_cache(None)
def log_fixed(n):
    # Correctly-rounded Decimal.ln with 50 significant digits. For
    # 1 <= n < 10^100 we enlarge by at least 10^-12 on both sides.
    require(1 <= n < 10**100)
    with localcontext() as ctx:
        ctx.prec = 50
        v = int(Decimal(n).ln() * 10**12)
    return v-1, v+2


def test(B, C):
    require(0 < B < C and gcd(B, C) == 1)
    X, Y = B, C
    b = a = 0
    while X % 3 == 0:
        X //= 3
        b += 1
    while Y % 2 == 0:
        Y //= 2
        a += 1
    require(a >= 4 and b >= 1)
    W = C-B
    require(gcd(X, W) == gcd(Y, W) == 1)
    z = simple(X)*simple(Y)*simple(W)
    # Check (1) with slightly larger coefficients.
    margin = 10**5*(log_fixed(z*C)[0]+5*10**12)
    margin -= 82843*b*log_fixed(3)[1]+37842*a*log_fixed(2)[1]
    require(margin > 0)
    return margin


def main():
    constants()
    n = 0
    best = 10**100
    for x in range(1, 2048, 2):
        y, a, M = x, 0, 0
        for q in range(1, 13):
            M = 3*M+2**a
            z = 3*y+1
            g = (z & -z).bit_length()-1
            y, a = z >> g, a+g
            require(M == 2**a * y-3**q * x)
            h = gcd(x, y)
            require(M % h == 0)
            if q >= 4:
                best = min(best, test(3**q*(x//h), 2**a*(y//h)))
                n += 1
    for a in range(4, 37):
        for b in range(1, a):
            if 3**b < 2**a:
                best = min(best, test(3**b, 2**a))
                n += 1
    # Include near-critical samples on which (1) is nonvacuous.
    for b in (26, 27, 28, 29, 30, 34, 35):
        a = (3**b).bit_length()
        rhs = 82842712*b*log_fixed(3)[0]+37841422*a*log_fixed(2)[0]
        require(rhs > 10**8*(5*10**12+log_fixed(2**a)[1]))
        best = min(best, test(3**b, 2**a))
        n += 1
    print("checked", n, "primitive triple tests, margin floor in 1e-6 units", best//10**11)


if __name__ == "__main__":
    main()
