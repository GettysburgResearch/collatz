"""Finite tests of the signed rational transfer in TRANSFER.md."""

from fractions import Fraction
from itertools import product


def physical(y: int, n: int) -> tuple[int, int]:
    e = 0
    for _ in range(n):
        if y % 2:
            y = (3 * y + 1) // 2
        else:
            y //= 2
            e += 1
    return y, e


def reflected(w: Fraction, n: int) -> tuple[Fraction, int]:
    assert w.denominator % 2
    c = 0
    for _ in range(n):
        if w.numerator % 2:
            w = (w - 1) / 2
            c += 1
        else:
            w *= Fraction(3, 2)
    return w, c


def test_transport() -> int:
    checked = 0
    for n in range(1, 9):
        for f, m, target, h in product(range(n + 1), range(1, 13), range(1, 8), range(5)):
            delta = Fraction(2**n * (target + 1), 3**(n - f)) - (m + 1)
            shadow, c = reflected(3**h * delta, n)
            y, e = physical(3**h * (m + 1) - 1, n)
            assert e == c
            assert y + 1 == Fraction(3)**(h + f - e) * (target + 1) - shadow
            checked += 1
    return checked


def test_pairing() -> int:
    checked = 0
    for x in range(1, 500):
        n = 0
        z = x
        while z % 2:
            z = (3 * z + 1) // 2
            n += 1
        for i in range(12):
            y = 3**i * (x + 1) - 1
            y1 = 3 * y + 2
            if physical(y, n)[0] % 4 != 2:
                continue
            a, e = physical(y, n + 2)
            b, f = physical(y1, n + 2)
            assert a == b and f == e + 1
            checked += 1
    return checked


def test_small() -> int:
    # The normalized first odd state at cost ≤2 is either 1 or 1+2(2/3)^q.
    checked = 0
    for a in [Fraction(1)] + [1 + 2 * Fraction(2, 3)**q for q in range(160)]:
        image, e = reflected(9 * a, 4)
        # If the second translated start could finish by cost four then
        # both its initial size and its residue after four steps must fit.
        assert 9 * a > 15 or image > 2**(4 - e) - 1
        checked += 1
    for h, c in enumerate([2, 3, 5, 6]):
        assert reflected(Fraction(7, 3) * 3**h, 20) == (0, c)
    return checked


if __name__ == "__main__":
    print("signed rational transfers", test_transport())
    print("pairs at a first interruption", test_pairing())
    print("odd states in the two-fall test", test_small())
