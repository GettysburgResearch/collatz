"""Finite controls for the chronology and interval duality of BESSEL."""

from fractions import Fraction
from math import comb


def advance(x, bit):
    return (3**bit * x + bit) / 2


def parity(x):
    assert x.denominator % 2
    return x.numerator % 2


def oriented_seed(seed, d):
    v, z = seed
    slope = Fraction(3)**d
    modulus = slope.denominator
    offset = -z.numerator * pow(z.denominator, -1, modulus) % modulus
    h = Fraction(offset, modulus)
    h -= (slope * v + h) // 1
    assert 0 <= slope * v + h < 1
    assert (slope * z + h).denominator % 3 != 0
    return slope, h


def words(m):
    values = [(0, 0)]
    for j in range(m):
        values = [(q + bit, 3**bit * c + bit * 2**j)
                  for q, c in values for bit in (0, 1)]
    return values


def launches(n, seed):
    grades = [words(m) for m in range(n + 1)]
    for u in range(2**n):
        tag = [(Fraction(u), seed, 0)]
        for _ in range(n):
            x, y, q = tag[-1]
            bit = parity(x)
            tag.append((advance(x, bit),
                        tuple(advance(v, bit) for v in y), q + bit))
        z, (real, trit), count = tag[-1]
        for t, (x, y, q) in enumerate(tag[:-1]):
            m = n - t
            representations = []
            for b, c in grades[m]:
                v = (2**m * real - c) / 3**b
                w = (2**m * trit - c) / 3**b
                if 0 <= v < 1 and w.denominator % 3:
                    representations.append(count - b)
            arms = []
            for a in range(count - m, count + 1):
                slope, h = oriented_seed(y, a - q)
                state, grade = slope * x + h, a
                for _ in range(m):
                    bit = parity(state)
                    state = advance(state, bit)
                    grade += bit
                if grade == count and state == z:
                    arms.append(a)
            assert sorted(representations) == arms


def duality(n):
    # Integer-count reflection determinant with diagonal completion.
    # Double all positions so that reverse endpoints have odd parity.
    denom = 2**n

    def kernel(x, y):
        z = y - x
        return comb(n, z // 2) if not z % 2 and 0 <= z <= 2*n else 0

    for b in range(0, 8, 2):
        forward = []
        for x in range(0, 2*n + b + 1, 2):
            total = 0
            for y in range(x + 2, 2*n + b + 1, 2):
                weight = (kernel(0, x) * kernel(b, y)
                          - kernel(0, y) * kernel(b, x))
                assert weight >= 0
                total += weight
                forward.append((x, y, weight))
            assert total <= denom * kernel(0, x)
            forward.append((x, x, denom * kernel(0, x) - total))
        assert sum(w for _, _, w in forward) == denom**2
        for c in range(-3, 2*n + b + 2, 2):
            for d in range(c + 2, 2*n + b + 4, 2):
                observed = sum(w for x, y, w in forward if c < x <= y < d)
                reversed_mass = sum(
                    kernel(u, c) * kernel(v, d) - kernel(v, c) * kernel(u, d)
                    for u in range(c - 2*n, 0, 2)
                    for v in range(b + 1, d + 1, 2))
                assert observed == reversed_mass


if __name__ == "__main__":
    for pair in ((Fraction(11, 5), Fraction(-17, 11)),
                 (Fraction(0), Fraction(0)),
                 (Fraction(8), Fraction(2, 5))):
        launches(6, pair)
    for horizon in range(8):
        duality(horizon)
    print("BESSEL staggered arms and discrete interval duality passed")
