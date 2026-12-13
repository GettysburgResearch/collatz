"""Finite identities used in TWO_STARTS, TWO_LOCAL and TWO_PROFILE."""

from collections import Counter
from itertools import product


SLOPES = [(-1, 1), (5, 7), (-7, 5)]


def run(x, n):
    """Return count, terminal integer and numerator in chronological order."""
    start = x
    count = c = 0
    for k in range(n):
        b = x % 2
        count += b
        c = 3**b * c + b * 2**k
        x = (3**b * x + b) // 2
    assert 2**n * x == 3**count * start + c
    return count, x, c


def slope(a, d, e, modulus):
    return a * pow(d, -1, modulus) * pow(3, e, modulus) % modulus


def heat_and_offsets():
    heat = offsets = 0
    for n, (a, d), e, b in product(range(9), SLOPES, range(-3, 4), [-3, 0, 17]):
        modulus = 2**(n + 1)
        coefficient = slope(a, d, e, modulus)
        actual = Counter()
        predicted = Counter()
        for x in range(modulus):
            y = (coefficient * x + b) % modulus
            end = run(x, n + 1)[0], run(y, n + 1)[0]
            actual[end] += 2
            if x >= 2**n:
                continue

            i, first, _ = run(x, n)
            j, second, _ = run(y, n)
            spin = (-1)**(first + second)
            high = x + 2**n
            other = (coefficient * high + b) % modulus
            ii, upper, _ = run(high, n)
            jj, partner, _ = run(other, n)
            assert (ii, jj) == (i, j)
            assert (upper - first) % 2 == (partner - second) % 2 == 1
            for w, z in product(range(2), repeat=2):
                predicted[i + w, j + z] += 1 + spin * (-1)**(w + z)

            g = e + j - i
            if g < 0:
                continue
            for m in range(1, n):
                h = n - m
                iq, fx, cx = run(x, m)
                jq, fy, cy = run(y, m)
                u, v = i - iq, j - jq
                s, r = g + u - v, min(v, g + u)
                aa, dd = a * 3**max(0, s), d * 3**max(0, -s)
                c = d * 3**(j - r) * b + dd * cy - aa * cx
                assert c % 2**m == 0
                assert (dd * fy - aa * fx - c // 2**m) % 2**h == 0

                # A representative translated by an arbitrary integer.
                numerator = -d * 3**j * b
                translate = 13 * x - 7
                trit = (numerator * pow(2**n, -1, 3**r) + translate) % 3**r
                q = (-trit) % 3**r
                argument = -(numerator + (translate + q) * 2**n)
                assert argument % 3**r == 0
                assert (argument // 3**r - d * 3**(j - r) * b) % 2**n == 0
                offsets += 1

        assert predicted == actual
        heat += 1
    return heat, offsets


def two_numerators():
    checks = 0
    for n in range(1, 7):
        modulus = 2**n
        words = [run(x, n) for x in range(modulus)]
        for (a, d), g in product(SLOPES, range(4)):
            full = Counter()
            affine = Counter()
            for i, _, c in words:
                for j, _, other in words:
                    full[i, j, (d * other - a * 3**g * c) % modulus] += 1

            for x, (i, _, _) in enumerate(words):
                for j in range(n + 1):
                    coefficient = slope(a, d, g + i - j, modulus)
                    mult = d * 3**j
                    for b in range(modulus):
                        y = (coefficient * x + b) % modulus
                        if words[y][0] == j:
                            affine[i, j, (-b * mult) % modulus] += 1
            assert full == affine
            checks += modulus
    return checks


if __name__ == "__main__":
    heat, offsets = heat_and_offsets()
    print(f"{heat} heat recursions, {offsets} suffix offsets, "
          f"{two_numerators()} numerator distributions")
