"""Exact bounded-seed overlaps and small fiber transforms."""

from cmath import exp, pi
from collections import Counter
from fractions import Fraction
from functools import lru_cache


@lru_cache(None)
def words(n):
    if n == 0:
        return [(0, 0)]
    return [(q + i, 3**i * c + i * 2**(n - 1))
            for q, c in words(n - 1) for i in (0, 1)]


def shortcut(x, n):
    q = 0
    for _ in range(n):
        bit = x % 2
        x = (3**bit * x + bit) // 2
        q += bit
    return q, x


def overlap(n):
    # Count every real-trit cell of the image of every word.
    d, m = 2**n, 3**n
    full, folded = Counter(), Counter()
    inv = pow(d, -1, m)
    for q, c in words(n):
        step = 3**q
        for u in range(c, c + step):
            lift, real = divmod(u, d)
            for z in range(c * inv % step, m, step):
                full[u, z] += 1
                folded[real, (z - lift) % m] += 1
    assert sum(full.values()) == 6**n
    one = sum(value**2 for value in full.values())
    two = sum(value**2 for value in folded.values())
    # Independently count the right sides of (4), v >= 0.
    fused = tied = 0
    for v in range(n + 1):
        scale = 3**v
        cost = m // scale * (1 + (v > 0))
        for x in range(d):
            q, a = shortcut(x, n)
            for shift in range(scale):
                p, b = shortcut(scale * x - shift, n)
                if p + v == q:
                    tied += cost
                    if a == b:
                        fused += cost
    assert (one, two) == (fused, tied)


def density(n, x):
    # Unprojected density at a diagonal rational integral at three.
    u = (2**n * x).numerator
    v = (2**n * x).denominator
    return sum(0 <= u - c * v < v * 3**q and (u - c * v) % 3**q == 0
               for q, c in words(n))


def turn(x):
    return exp(2j * pi * float(x % 1))


def fiber(n, length, b, y):
    d, k = 2**length, n - length
    m = 2 * b * d
    # Enumerate all preimages of y under x -> b d x mod 1.
    base = y / (b * d)
    values = []
    for a in range(m):
        x = base + Fraction(2 * a, m)
        values.append(2 * sum(density(n, x + t)
                              for t in range(0, 2 * 3**n // 2**n + 2, 2)))
    # A label (q, z, t) contributes its grade sum times one phase.
    labels = []
    for j in range(b):
        z = (y + j) / b
        for q in range(length + 1):
            offset = z.numerator * pow(3**q, -1, z.denominator)
            seed = Fraction(offset % z.denominator, z.denominator)
            for t in range(2 * 3**k // 2**k + 2):
                weight = density(k, seed + t)
                if weight:
                    index = (3**q * (seed + t) / d - base) * m / 2
                    assert index.denominator == 1
                    labels.append((q, int(index) % m, weight))
    for a in range(m):
        phase = [sum(turn(Fraction(a * c, 2 * d)) for p, c in words(length)
                     if p == q) / d for q in range(length + 1)]
        direct = sum(h * turn(Fraction(a * j, m))
                     for j, h in enumerate(values)) / m
        expanded = sum(phase[q] * turn(Fraction(a * j, m)) * h / b
                       for q, j, h in labels)
        assert abs(direct - expanded) < 1e-11


if __name__ == "__main__":
    for n in range(7):
        overlap(n)
    for n in (3, 5):
        for length in range(n + 1):
            for b in (1, 5):
                for y in (Fraction(0), Fraction(3, 7)):
                    fiber(n, length, b, y)
    print("MOVING_RESIDUES bounded-seed lifts, fusion and fiber transforms passed")
