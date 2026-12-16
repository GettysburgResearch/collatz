"""Finite identities in RAMPS.md, DYADIC.md and SHELLS.md."""

from cmath import exp, pi
from fractions import Fraction
from itertools import product
from math import cos, log2
from random import Random


def signed(residue, modulus):
    return (residue + modulus // 2) % modulus - modulus // 2


def valuation_3(a):
    assert a != 0
    b = 0
    while a % 3 == 0:
        b += 1
        a //= 3
    return b


def orbit(x, n):
    digits = []
    for _ in range(n):
        u = x & 1
        digits.append(u)
        x = ((1 + 2 * u) * x + u) // 2
    return digits, x


def test_products():
    # Group by the sums of the first disjoint pairs. Each unpaired
    # final bit is held fixed. Sum absolute Fourier coefficients.
    for n in range(1, 11):
        d = 1 << n
        digits = [orbit(x, n)[0] for x in range(d)]
        weights = [complex((i * 7) % 5, (i * 5) % 11) for i in range(n + 1)]
        lip = max(abs(a - b) for a, b in zip(weights, weights[1:]))
        for k in range(1, d, 2):
            chars = [exp(2j * pi * ((k * x) % d) / d) for x in range(d)]
            for pairs in sorted({n // 2, (n - 1) // 2}):
                grouped = {}
                for word, ch in zip(digits, chars):
                    cs = tuple(word[2*i] + word[2*i+1] for i in range(pairs))
                    key = cs, tuple(word[2*pairs:])
                    grouped[key] = grouped.get(key, 0j) + ch
                predicted = 0.0
                for (cs, _), measured in grouped.items():
                    q = 0
                    mag = 1.0
                    for i, c in enumerate(cs):
                        if c == 1:
                            step = 1 << (n - 2*i)
                            r = k * pow(3, -q-1, step) % step
                            mag *= 2 * abs(cos(pi * r / step))
                        q += c
                    predicted += mag
                    assert abs(abs(measured) - mag) < 1e-10
                if pairs == (n-1) // 2:
                    coef = sum(wt * weights[sum(bits)] for wt, bits in zip(chars, digits))
                    assert abs(coef) <= predicted * lip / 2 + 1e-9


def test_residuals():
    rng = Random(41)
    for n in range(8, 130):
        d = 1 << n
        for _ in range(20):
            b0 = rng.randrange(1 + int((n - 1) / log2(3)))
            k = signed(3**b0 * (2 * rng.randrange(101) + 1), d)
            b = valuation_3(k)
            u = [rng.randrange(2) for _ in range(n)]
            p = [0]
            for x in u:
                p.append(p[-1] + x)
            phase = []
            for i in range(n // 2):
                step = d >> (2*i)
                a = signed(k * pow(3, -p[2*i]-1, step), step)
                phase.append(Fraction(a, step))
                if abs(100 * a) <= step:
                    assert 3*a == signed(k * pow(3, -p[2*i], step), step)
                    if i and abs(100 * phase[-2]) <= 1:
                        assert phase[-2].numerator == 3**(p[2*i]-p[2*i-2]) * a
            tstar = n - log2(abs(k) // 3**b)
            if p[int(tstar)] >= b:
                B = p.index(b)
                if tstar - B < 8:
                    continue
                t = B + B % 2
                r = p[t] - b
                for i in range(int((tstar - B) / 8)):
                    m = 3**(p[t+2*i] - p[t] + 1 + r)
                    raw = Fraction((k // 3**b) * 4**i, (1 << (n - t)))
                    frac3 = Fraction(raw.numerator * pow(raw.denominator, -1, m) % m, m)
                    assert (raw / m - frac3 - phase[t//2+i]).denominator == 1
            else:
                J = next(t for t in range(n + 1) if abs(k) * 2**t >= d * 3**p[t])
                remaining = b - p[J]
                assert remaining >= 1
                assert -1e-9 <= J - tstar + log2(3) * remaining <= 1 + 1e-9
                t = J + J % 2
                for i in range(remaining // 8):
                    raw = Fraction(k * 2**(t+2*i), d * 3**(p[t+2*i]+1))
                    assert (raw - phase[t//2+i]).denominator == 1


def test_progressions():
    for m, b in product(range(1, 6), range(4)):
        modulus = 2**m * 3**b
        for x in range(modulus):
            digits, out = orbit(x, m)
            digits2, out2 = orbit(x + modulus, m)
            assert digits == digits2
            assert out2 - out == 3**(sum(digits) + b)


if __name__ == "__main__":
    test_products()
    test_residuals()
    test_progressions()
    print("Paired magnitudes, residual coordinates and progression steps agree.")
