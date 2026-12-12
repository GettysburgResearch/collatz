"""Independent finite checks for PolynomialPackets.md, using no floating point."""

from itertools import product
from math import comb
from random import Random


def valuation(x):
    assert x
    k = 0
    while x % 3 == 0:
        x //= 3
        k += 1
    return k


def polynomial_test():
    rng = Random(19781193)
    tested = 0
    for a in range(5):
        q = 3**a
        for trial in range(80):
            degree = q if trial % 2 == 0 else rng.randint(1, q)
            # Binomial basis permits arbitrarily high powers of three
            # in the denominator of the ordinary monomial coefficients.
            c = [rng.randint(-20, 20) * 3 ** rng.randint(0, 24)
                 for _ in range(degree)]
            c.append(rng.choice((-1, 1)) * 3 ** rng.randint(0, 24))

            def p(i):
                return sum(x * comb(i, j) for j, x in enumerate(c))

            diff = [p(i + q) - p(i) for i in range(q)]
            k, i = min((valuation(x), i) for i, x in enumerate(diff) if x)
            assert all(x % 3**k == 0 for x in diff)
            for h in range(3):
                j = [i + q * 3**h * v for v in range(8)]
                assert max(j) < 64 * q
                values = [p(t) for t in j]
                assert len({x % 3**(k+h) for x in values}) == 1
                assert len({x % 3**(k+h+2) for x in values}) == 8
                tested += 1
    return tested


def calendar_test():
    tested = 0
    n = 9
    modulus = 3**n
    for b in product((1, 2), repeat=n):
        if "11" in "".join(map(str, b)) or "222" in "".join(map(str, b)):
            continue
        states = set()
        for c in product((1, 2), repeat=n):
            if any(x == 1 and y > z for x, y, z in zip(b, c, c[1:])):
                continue
            y = 0
            for step, tag in zip(b, c):
                y = (3 * y + tag) * pow(2**step, -1, modulus) % modulus
            states.add(y)
        differences = {(x-y) % modulus for x in states for y in states}
        for k in range(n-3):
            h = next(i for i in range(3) if
                     b[n-k-i-2:n-k-i] == (1, 2))
            power = 3**(k+h)
            children = {}
            for z in differences:
                children.setdefault(z % power, set()).add(z // power % 9)
            assert max(map(len, children.values())) <= 7
            tested += 1
    return tested


if __name__ == "__main__":
    print(polynomial_test(), "polynomial and stride cases")
    print(calendar_test(), "exhaustive calendar and depth cases")
