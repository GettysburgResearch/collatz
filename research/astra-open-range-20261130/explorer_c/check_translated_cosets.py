"""Exact finite checks for translated odd Collatz words and signed cycle phases."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def valuation(value):
    value = abs(value)
    require(value != 0, 'zero valuation')
    return (value & -value).bit_length() - 1


def signed_step(x):
    y = 3 * x + 1
    a = valuation(y.numerator) - valuation(y.denominator)
    return y / 2**a, a


def affine(exponents):
    total, offset = 0, 0
    for a in exponents:
        offset = 3 * offset + 2**total
        total += a
    return total, offset


def check():
    resonances = Counter()
    lower_witnesses = 0
    for length in range(1, 8):
        for exponents in product(range(1, 4), repeat=length):
            total, offset = affine(exponents)
            q = 3**length
            p = 2**total
            if q <= p:
                continue
            c = Fraction(offset, q - p)
            require(c >= 1 and c.numerator % 2 and gcd(c.denominator, 6) == 1,
                    ('resonant shift', c, exponents))
            z = -c
            for expected in exponents:
                z, a = signed_step(z)
                require(a == expected, ('signed exponent', c, exponents, a))
            require(z == -c, ('return', c, exponents))
            resonances[length] += 1
            # Any sufficiently large lift works for each chosen segment. Use the
            # CRT lift directly to keep the check small even for large denominators.
            k = 4 * total + 9
            mod = 2**k
            x = (-c.numerator * pow(c.denominator, -1, mod)) % mod
            if x <= mod:
                x += mod * 128
            initial = Fraction(x) + c
            states = set()
            for j in range(4):
                require(Fraction(x) + c == initial * Fraction(q, p)**j,
                        ('translated geometric progression', exponents))
                for expected in exponents:
                    require(x not in states, ('simple lift', c, exponents, j))
                    states.add(x)
                    out, a = signed_step(Fraction(x))
                    require(a == expected and out.denominator == 1,
                            ('positive exact exponent', x, exponents))
                    x = int(out)
            lower_witnesses += 1
    samples = [Fraction(i, j) for i, j in product(range(1, 10), range(1, 5))]
    checked, cancelled = 0, 0
    for x0 in range(1, 600, 2):
        x = x0
        exponents = []
        for d in range(1, 7):
            y, a = signed_step(Fraction(x))
            exponents.append(a)
            x = int(y)
            total, offset = affine(exponents)
            for c in samples:
                p, q = 2**total, 3**d
                rhs = q*(x0+c) + p*c + (1-3*c)*3**(d-1)
                rhs += sum(3**(d-1-j) * 2**sum(exponents[:j]) for j in range(1, d))
                require(rhs == p*(y+c), ('translated identity', x0, d, c))
                intercept = offset + c*(p-q)
                if 0 < c < 1:
                    require(intercept > 0, ('unit interval', x0, d, c))
                if p*c <= (3*c-1)*3**(d-1):
                    cancelled += 1
                    require(p < q and total < 2*d, ('bounded cancellation', x0, d, c))
                checked += 1
    print('signed resonant words by odd length:', dict(sorted(resonances.items())))
    print('four-period positive lifts:', lower_witnesses)
    print('translated identities:', checked)
    print('bounded-total cancellation candidates:', cancelled)


if __name__ == '__main__':
    check()
