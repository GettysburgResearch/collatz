"""Exact controls for SQUARE and BRANCHES. Run python3 -B check_square.py."""
from collections import Counter
from fractions import Fraction

from check_current import require
from check_energy import binom
from check_trit import trit


def translated(n, k, h):
    return binom(n, k + h) - binom(n, k)


def integrated(n, k, h):
    return sum(binom(n, k + u) for u in range(1, h + 1))


def polarized(e, offset, h):
    # A duration excess e and grade offset applied to the second packet.
    initial = 4 * sum(binom(e, a) * max(0, h - abs(offset - a))
                      for a in range(e + 1))
    total = 0
    for n in range(24):
        grades = range(-h, n + e + 1)
        remaining = 4 * sum(integrated(n + e, k, h)
                            * integrated(n, k - offset, h) for k in grades)
        require(total + remaining == initial * (4 ** n))
        total += sum(translated(n + e, k, h)
                     * translated(n, k - offset, h) for k in grades)
        total *= 4
    return 24


def counts(n):
    return Counter((w.bit_count(), trit(w, n)) for w in range(1 << n))


def grade(row, k, y):
    if k < 0:
        return 0
    m = 3 ** k
    return m * row[k, y % m or m]


def derivative(row, k, y):
    return grade(row, k, y) - grade(row, k - 1, y)


def branches(n):
    # Clear the factor 2^(n+1)y in the branch identity. Include exactly
    # the predecessor states mapping into the tested finite output range.
    old = counts(n)
    new = counts(n + 1)
    checked = 0
    before, after, loss, cross = (Fraction(0) for _ in range(4))
    for y in range(1, 3 ** (n + 1) + 1):
        x = (2 * y - 1) // 3
        for k in range(n + 3):
            a = derivative(old, k, 2 * y)
            b = derivative(old, k - 1, x) if y % 3 == 2 else 0
            c = derivative(new, k, y)
            require(c == a + 3 * b)
            checked += 1
            if y > 64:
                continue
            den = ((1 << (n + 1)) * y) ** 2
            after += Fraction(c ** 2, den)
            before += Fraction(a ** 2, den)
            if b:
                pre = Fraction(b ** 2, ((1 << n) * x) ** 2)
                loss += (1 - Fraction(3 * x, 3 * x + 1) ** 2) * pre
                before += pre
                cross += Fraction(6 * a * b, den)
    require(after - before == cross - loss)
    return checked


if __name__ == '__main__':
    print("Polarized telescoping identities:",
          sum(polarized(e, d, h) for e in range(7)
              for d in range(-3, 8) for h in [1, 2, 5, 12]))
    print("Trit branch identities:", sum(branches(n) for n in range(8)))
    print("Partial energy balances:", 8)
