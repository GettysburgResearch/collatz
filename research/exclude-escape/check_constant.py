"""Exact trit and Euler checks, and a small floating-point illustration."""
from fractions import Fraction
from math import expm1, factorial, fsum, log


def step(h):
    """Solve h_new(y) = h_new(2y)/2 + odd(y) around doubling orbits."""
    q = 3 * len(h)
    odd = [Fraction(3, 2) * h[(2 * y - 1) // 3 % len(h)]
           if y % 3 == 2 else Fraction() for y in range(q)]
    new = [None] * q
    for start in range(q):
        if new[start] is not None:
            continue
        orbit = [start]
        v = (2 * start) % q
        while v != start:
            orbit.append(v)
            v = (2 * v) % q
        value = Fraction()
        for y in reversed(orbit):
            value = value / 2 + odd[y]
        value /= 1 - Fraction(1, 2**len(orbit))
        for y in orbit:
            new[y] = value
            value = 2 * (value - odd[y])
        assert value == new[start]
    assert sum(new) == q
    for y in range(q):
        assert new[y] == new[2 * y % q] / 2 + odd[y]
        assert (new[y] > 0) == (y % 3 != 0)
    return new


def rows(h):
    q = 3 * len(h)
    for r in range(1, q + 1):
        a = h[2 * r % len(h)] / 2
        b = (Fraction(3, 2) * h[(2 * r - 1) // 3 % len(h)]
             if r % 3 == 2 else Fraction())
        assert (a * b > 0) == (r % 9 in (2, 8))
        if a * b:
            yield r, a, b


def illustration(h, t):
    """Approximate J_n(t) - t c_n by summing to 200000 plus a tail."""
    def one(r, a, b):
        q = 3 * len(h)
        a, b = t * float(a), t * float(b)
        f = lambda y: expm1(-a / y) * expm1(-b / y)
        limit = 200000
        direct = fsum(f(y) for y in range(r, limit, q))
        y = r + ((limit - r + q - 1) // q) * q
        assert (a + b) / y < 0.1
        integral = y * fsum(
            ((-(a + b) / y)**j - (-a / y)**j - (-b / y)**j)
            / (factorial(j) * (j - 1)) for j in range(2, 14))
        main = (a * log((a + b) / a) + b * log((a + b) / b)) / q
        return direct + integral / q + f(y) / 2 - main

    return fsum(one(*r) for r in rows(h))


if __name__ == "__main__":
    h = [Fraction(1)]
    for n in range(1, 8):
        h = step(h)
        q = 3 * len(h)
        correction = sum(Fraction(1, 2) - Fraction(r, q)
                         for r, _, _ in rows(h))
        assert correction == -Fraction(1, 9)
        print(f"depth {n}: modulus {q}, exact correction {correction}")
        if n <= 3:
            print("  Numerical J_n(t) - t c_n for t = 1000:", illustration(h, 1000))
