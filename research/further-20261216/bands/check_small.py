"""Extra low-level calculation for SMALL.md. Needs check_six.py and certify_masks.cpp."""

from collections import defaultdict
from fractions import Fraction
from math import factorial, isqrt

from check_six import DEN, H, bounds, elementary_checks, masks, up

SCALE = 10**18
BASE = 12
FACTOR = 250


def mul(z, w):
    a, b = z
    c, d = w
    return ((a*c-b*d)//SCALE, (a*d+b*c)//SCALE)


def roots():
    # Rational enclosures, with one extra term bounding each Taylor remainder.
    def atan(q):
        return sum(Fraction((-1)**k, q**(2*k+1)*(2*k+1)) for k in range(21))

    a = 8*atan(5)-2*atan(239)
    err = Fraction(10, 5**43)
    y = 4*a/2**BASE
    assert y < Fraction(1, 500)
    c = sum((-1)**k*y**(2*k)/factorial(2*k) for k in range(4))
    s = sum((-1)**k*y**(2*k+1)/factorial(2*k+1) for k in range(4))
    assert SCALE*(err + y**8/factorial(8)) < 1
    first = (int(c*SCALE), -int(s*SCALE))
    powers = [(SCALE, 0)]
    for _ in range(1, 2**BASE):
        powers.append(mul(powers[-1], first))
    return powers


def seeds():
    # For n<=12 evaluate the dyadic recursion at every residue and sum
    # exact sixth powers of upper bounds for the primitive coefficients.
    powers = roots()
    previous = [(SCALE, 0)]
    totals = defaultdict(int)
    for n in range(1, BASE+1):
        N = 1 << n
        inverse = pow(3, -1, N)
        nxt = []
        for v in range(N):
            w = (v*inverse) % N
            left = previous[v % (N//2)]
            right = mul(powers[w << (BASE-n)], previous[w % (N//2)])
            a, b = z = tuple((2*x+y)//3 for x, y in zip(left, right))
            nxt.append(z)
            if v % 2:
                m = min(v, N-v)
                r = 0
                while m % 3 == 0:
                    m //= 3
                    r += 1
                h = n-m.bit_length()-1
                amp = isqrt(a*a+b*b)+1+10**6
                totals[h, r] += amp**6
        previous = nxt
    return totals


def adjusted(value, seed):
    """Round ((value/DEN)^6+FACTOR*seed/SCALE^6)^(1/6) up in DEN units."""
    num = value**6*SCALE**6 + FACTOR*seed*DEN**6
    lo, hi = -1, 2*DEN
    assert num <= (hi*SCALE)**6
    while hi-lo > 1:
        k = (lo+hi)//2
        if (k*SCALE)**6 < num:
            lo = k
        else:
            hi = k
    return hi


def seed_certificate(C, D):
    seed = seeds()
    print('Low levels in millionths, rounded up',
          up(sum(seed.values())*10**6, SCALE**6))
    row = []
    mass = floor_mass = 0
    for h in range(H+1):
        if h == 0:
            row = [0]
        else:
            for r in range(len(row)-1, 0, -1):
                row[r] = up(2*row[r]+row[r-1], 3)
        row[0] = adjusted(C[h], seed[h, 0])
        r = len(row)
        if (3**r).bit_length() == h:
            row.append(adjusted(D[r], seed[h, r]))
            floor_mass += adjusted(D[r], seed[h-1, r])**6
        if h < H:
            mass += sum(x**6 for x in row)
    last = len(row)-1
    assert last == 2584
    energy = Fraction(sum(x*x for x in row), DEN**2)
    residual = energy + Fraction(121, H)+Fraction(100, last)
    heat_tail = Fraction(3, 2)*residual**3
    floor_tail = Fraction(10**6, 5*last**5)
    first = Fraction(FACTOR*seed[-1, 0], SCALE**6)
    value = first+Fraction(mass+floor_mass, DEN**6)+heat_tail+floor_tail
    print('Normalized millionths rounded up, first level, heat rows, extra floors, '
          'squared norm, heat tail, full sum',
          *[up(x.numerator*10**6, x.denominator) for x in
            [first, Fraction(mass, DEN**6), Fraction(floor_mass, DEN**6),
             energy, heat_tail, value]])
    assert value < Fraction(97, 100)


if __name__ == '__main__':
    elementary_checks()
    seed_certificate(*bounds(masks()))
