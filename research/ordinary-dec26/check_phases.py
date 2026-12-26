"""Finite integer checks for Phases §§2–4, 6."""

from fractions import Fraction


def centered(x):
    return (x + Fraction(1, 2)) % 1 - Fraction(1, 2)


def ternary_phase(k, b, numerator, denominator):
    modulus = 3**b
    return Fraction(k * numerator * pow(denominator, -1, modulus), modulus) % 1


def at(real, k, b, j, q):
    num, den = 3**q, 4**(j + 1)
    x = real * Fraction(num, den)
    v = centered(x + ternary_phase(k, b, num, den))
    return v, x-v


def relations(real, k, b):
    total = zeros = divisible = 0
    for j in range(21):
        for q in range(2*j + 1):
            v, u = at(real, k, b, j, q)
            assert u.denominator % 2
            for h in range(3):
                w, z = at(real, k, b, j+1, q+h)
                diff = 4*z - 3**h*u
                assert diff.denominator == 1
                total += 1
                if max(abs(v), abs(w)) * 40 <= 1:
                    assert not diff
                    zeros += 1
                if u and not u.numerator % 4:
                    assert diff % 4 == 0
                    assert w == centered(3**h*v/4)
                    divisible += 1
    return total, zeros, divisible


def ray():
    count = 0
    for u in (-11, 1, 5):
        for d in range(12):
            for b in range(11):
                for numerator in range(-20, 21):
                    x = Fraction(u * numerator, 3**b)
                    y = ternary_phase(-u * 2**d, b, numerator, 2**d)
                    assert (x+y) % 1 == 0
                    count += 1
    return count


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Please run with assertions enabled')
    data = [relations(Fraction(2**d+3, 5), 0, 0) for d in (5, 17, 42, 63)]
    data += [relations(0, 2**d, b) for d in (1, 7, 23) for b in (8, 19, 30)]
    print('recurrences, good edges and valuation checks',
          tuple(map(sum, zip(*data))), 'ray identities', ray())
