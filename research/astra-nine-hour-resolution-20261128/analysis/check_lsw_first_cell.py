#!/usr/bin/env python3
"""Exact interval bounds for the real h=0 Letherman–Schleicher–Wood map on [1,2]."""

from dataclasses import dataclass
from fractions import Fraction
from math import factorial

SCALE = 10**12


@dataclass(frozen=True)
class I:
    lo: int
    hi: int

    def __add__(self, other):
        return I(self.lo + other.lo, self.hi + other.hi)

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        products = tuple(a * b for a in (self.lo, self.hi) for b in (other.lo, other.hi))
        return I(min(products) // SCALE, -((-max(products)) // SCALE))

    def __truediv__(self, other):
        assert other.lo > 0
        return self * I(SCALE**2 // other.hi, -((-SCALE**2) // other.lo))


def rat(value):
    q = Fraction(value) * SCALE
    return I(q.numerator // q.denominator, -((-q.numerator) // q.denominator))


def atan_inv(k):
    terms = [Fraction((-1)**j, (2*j+1) * k**(2*j+1)) for j in range(15)]
    low = sum(terms[:-1])
    high = low + terms[-1]
    return I(rat(low).lo, rat(high).hi)


PI = rat(16) * atan_inv(5) - rat(4) * atan_inv(239)
HALF, QUARTER, ONE, TWO = map(rat, (Fraction(1, 2), Fraction(1, 4), 1, 2))
SIN_COEFFS = [rat(Fraction((-1)**j, factorial(2*j+1))) for j in range(12)]
COS_COEFFS = [rat(Fraction((-1)**j, factorial(2*j))) for j in range(13)]
assert Fraction(2**24, factorial(24)) < Fraction(1, SCALE)
assert Fraction(2**25, factorial(25)) < Fraction(1, SCALE)


def poly(coefficients, z):
    acc = coefficients[-1]
    for c in reversed(coefficients[:-1]):
        acc = c + z * acc
    return acc


def trig(x):
    # The angle about 3π/2 is in [-π/2,π/2].
    y = PI * (x - ONE - HALF)
    assert max(abs(y.lo), abs(y.hi)) < 2 * SCALE
    y2 = y * y
    err = I(-1, 1)
    return -(poly(COS_COEFFS, y2) + err), y * poly(SIN_COEFFS, y2) + err


def g_and_derivative(x):
    sine, cosine = trig(x)
    a = HALF * x + QUARTER
    val = x + QUARTER - a * cosine + (HALF - cosine) * sine / PI
    # Exact monotone endpoints imply the image is in [1,2].
    val = I(max(val.lo, SCALE), min(val.hi, 2*SCALE))
    assert val.lo <= val.hi
    return val, sine * (PI * a + TWO * sine)


def main():
    smallest_margin = {}
    for j in range(1000):
        x = I(SCALE + j * SCALE // 1000, SCALE + (j+1) * SCALE // 1000)
        gx, dg = g_and_derivative(x)
        g2, dg2 = g_and_derivative(gx)
        h, dh = g2 - x, dg2 * dg - ONE
        if j < 50 or j >= 950:
            label, margin = 'H prime negative at ends', -dh.hi
        elif j < 450:
            label, margin = 'H negative left', -h.hi
        elif j < 630:
            label, margin = 'H prime positive centrally', dh.lo
        else:
            label, margin = 'H positive right', h.lo
        assert margin > 0, (j, label, margin)
        smallest_margin[label] = min(margin, smallest_margin.get(label, SCALE**2))
    for label, margin in sorted(smallest_margin.items()):
        print(f'{label}: lower margin {margin}/{SCALE}')


if __name__ == '__main__':
    main()
