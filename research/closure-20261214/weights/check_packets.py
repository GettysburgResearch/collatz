"""Exact finite pairing and reversed-phase checks for PACKETS."""

from fractions import Fraction as F
from itertools import product


def trit_fraction(x):
    d = 1
    while x.denominator % (3*d) == 0:
        d *= 3
    return F((x.numerator * pow(x.denominator//d, -1, d)) % d, d)


def dyadic(x):
    return (x-trit_fraction(x)) % 1


def centered(x):
    x %= 1
    return x-1 if x > F(1, 2) else x


def intercept(bits):
    b = F(0)
    q = 0
    for i, bit in enumerate(bits):
        b += bit*F(3**q, 2**(i+1))
        q += bit
    return b, q


def check_source(bits):
    n = len(bits)
    x = 0
    for bit in reversed(bits):
        x = ((2*x-bit) * pow(3, -bit, 2**n)) % 2**n
    phases = (1, -5, 9)
    v = phases[x % len(phases)]
    for t in range(n+1):
        b, q = intercept(bits[:t][::-1])
        y = x
        for bit in bits[:t]:
            assert y % 2 == bit
            y = (3**bit*y+bit)//2
        assert 3**q*F(x, 2**t) + b == y
        z = F(v, 3**q * 2**(n-t))
        assert (dyadic(-z*b)+dyadic(z*y)-F(v*x, 2**n)) % 1 == 0
        assert dyadic(z*y) == (dyadic(z)*y) % 1


def check_lifts(bits, k):
    assert len(bits) % 2 == 0
    b, _ = intercept(bits)
    z = F(1, 4)*F(3)**k
    raw = [z]
    phase = 0
    for i in range(0, len(bits), 2):
        d, g = intercept(bits[i:i+2])
        phase += dyadic(-raw[-1]*d)
        raw.append(raw[-1]*3**g/4)
    assert phase % 1 == dyadic(-z*b)
    for trits in (False, True):
        x = [centered(trit_fraction(y) if trits else y)
             for y in reversed(raw)]
        assert len(x) == len(bits)//2 + 1
        for j, (u, v) in enumerate(zip(x, x[1:])):
            r = sum(bits[len(bits)-2*j-2:len(bits)-2*j])
            a = 3**r*v-4*u
            assert a.denominator == 1 and abs(a) <= 7
            if not trits:
                before = raw[-j-1]-u
                after = raw[-j-2]-v
                assert 3**r*after == 4*before-a


def main():
    for n in range(1, 9):
        for bits in product(range(2), repeat=n):
            check_source(bits)
            if n % 2 == 0:
                for k in (-4, 0, 4):
                    check_lifts(bits, k)
    print("checked source pairings through 8 bits and both reversed lifts")


if __name__ == "__main__":
    main()

