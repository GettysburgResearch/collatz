"""Finite exact arithmetic tests for PASSAGE and TRIT. No numerical extrapolation."""

from fractions import Fraction
from math import log


def odd_step(x):
    assert x > 0 and x % 2 == 1
    y = 3 * x + 1
    a = (y & -y).bit_length() - 1
    return y >> a, a


def shortcut_count(x, k):
    q = 0
    for _ in range(k):
        bit = x & 1
        q += bit
        x = (3 * x + 1 if bit else x) // 2
    return q


def check_sources(bits=18, depth=10):
    checks = 0
    for source in range(1, 1 << bits, 2):
        k = source.bit_length() - 1
        q = shortcut_count(source, k)
        x, a, power = source, 0, 1
        # v / power is H_n(x), evaluated by its affine update.
        v = source
        for n in range(depth + 1):
            assert (x < 2 * power) == (source < (2 << a)) == (q <= n)
            assert v == x << a
            checks += 1
            x, step = odd_step(x)
            v = 3 * v + (1 << a)
            power *= 3
            a += step
    return checks


def stationary_step(density, exponent):
    """Compute h_(n+1) by summing one inverse period per output trit class."""
    size = len(density)
    out = [Fraction(0) for _ in range(3 * size)]
    multiplier = 3**exponent
    period = 2 * size
    denom = (1 << (period * exponent)) - 1
    for z in range(3 * size):
        r = z
        if r % 3 == 0:
            continue
        for a in range(1, period + 1):
            r = (2 * r) % (3 * size)
            if r % 3 == 1:
                out[z] += density[r // 3] * (1 << ((period - a) * exponent))
        assert r == z
        out[z] *= Fraction(multiplier, denom)
    return out


def forward_check(density, exponent):
    """Independently push geometric weights along contracting forward branches."""
    size = len(density)
    modulus = 3 * size
    period = 2 * size
    denom = (1 << (period * exponent)) - 1
    half = pow(2, -1, modulus)
    out = [Fraction(0) for _ in range(modulus)]
    for x, weight in enumerate(density):
        r = 3 * x + 1
        for a in range(1, period + 1):
            r = (half * r) % modulus
            out[r] += weight * (1 << ((period - a) * exponent))
        assert r == 3 * x + 1
    return [entry * Fraction(3**exponent, denom) for entry in out]


def check_density(depth=5):
    checks = 0
    for exponent in (1, 2):
        density = [Fraction(1)]
        for n in range(1, depth + 1):
            result = stationary_step(density, exponent)
            assert result == forward_check(density, exponent)
            density = result
            checks += len(density)
            assert sum(density) == Fraction(3**exponent, 2**exponent - 1) ** n
            edge = sum(density[z % len(density)] / z**exponent
                       for z in range(1, 2 * len(density), 2))
            # One partial ordinary source sum is bounded by its full trit value.
            lower = Fraction()
            for x in range(1, 1 << 10, 2):
                y, elapsed = x, 0
                for _ in range(n):
                    y, a = odd_step(y)
                    elapsed += a
                if y < 2 * len(density):
                    lower += Fraction(len(density), y << elapsed) ** exponent
            assert 0 < lower <= edge
            print(f'u={exponent} n={n} L={float(edge):.10f}   L/n={float(edge/n):.10f}')
    return checks


if __name__ == '__main__':
    print('source and affine checks', check_sources())
    print('trit checks', check_density())
    print('critical background', log(3) / 2)
