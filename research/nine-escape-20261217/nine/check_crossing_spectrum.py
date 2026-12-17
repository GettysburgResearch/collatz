"""Exact finite controls for CROSSING_SPECTRUM.md.

Run with python3 -B check_crossing_spectrum.py. No spectral limit is tested.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import chain, product
from math import prod

from check_minima import critical_clock
from check_transfer import words, numerator, require


def crossing_words(depth):
    for d in range(1, depth + 1):
        s = critical_clock(d) - 1
        for pos in words(d, s):
            if all(t >= critical_clock(i) for i, t in enumerate(pos[:-1], 1)):
                yield tuple(b-a for a, b in zip((0,) + pos, pos))


def affine(word):
    a, b = F(1), F(0)
    for gap in word:
        a *= F(3, 1 << gap)
        b += a/3
    return a, b


def split(word):
    remaining = []
    total = 0
    for gap in word:
        remaining.append(gap)
        total += gap
        if 1 << total < 3**len(remaining):
            yield tuple(remaining)
            total = 0
            remaining = []
    require(not remaining, word)


def mod(value, modulus):
    return value.numerator * pow(value.denominator, -1, modulus) % modulus


def check_pressure():
    entries = list(crossing_words(10))
    q0 = q1 = q2 = F(0)
    for word in entries:
        a, b = affine(word)
        d, clock = len(word), sum(word)
        require(1 < a <= F(3, 2))
        require(a * a / 3**d == prod(F(3, 4**k) for k in word), word)
        require(a / 3**d == F(1, 1 << clock), word)
        require(0 < b <= d*a/3, word)
        q0 += F(1, 3**d)
        q1 += a / 3**d
        q2 += a*a / 3**d
    require(0 < q0 < q1 < q2 < 1)
    return len(entries), (q0, q1, q2)


def check_images():
    letters = list(crossing_words(4))
    maps = {}
    overlap = Counter()
    q2 = sum(affine(w)[0]**2 / 3**len(w) for w in letters)
    for m in range(5):
        mass = F(0)
        for parts in product(letters, repeat=m):
            word = tuple(chain.from_iterable(parts))
            require(tuple(split(word)) == parts)
            a, b = affine(word)
            d, clock = len(word), sum(word)
            if word:
                pos = tuple(sum(word[:j]) for j in range(1, d+1))
                require(numerator(pos, clock) == b * (1 << clock), word)
                require(0 < b <= d*a/3, word)
                require(all(affine(word[:j])[0] < a for j in range(d)))
                # The fixed-total multiplicity is bounded by 1+d/3.
                key = d, clock, mod(b, 3**d)
                overlap[key] += 1
                require(3*(overlap[key]-1) <= d)
            require((a, b) not in maps)
            maps[a, b] = m, d
            mass += a*a / 3**d
        require(mass == q2**m)

    center = next(
        y for y in range(30)
        if len({a*y + b for a, b in maps}) == len(maps)
    )
    centers = [a*center+b for a, b in maps]
    k = next(
        k for k in range(1, 50)
        if len({mod(t, 3**k) for t in centers}) == len(centers)
    )
    # The images of the cylinder center + 3^k Z_3 are disjoint already
    # at resolution 3^k. Check the p=2 norm factors through all levels.
    support = defaultdict(set)
    norms = Counter()
    for (a, b), (m, d) in maps.items():
        image = mod(a*center+b, 3**k)
        require(all(image not in values for values in support.values()))
        support[m].add(image)
        norms[m] += a*a / 3**d
    require(all(value == q2**m for m, value in norms.items()))
    return len(maps), center, k, max(overlap.values())


def check_cylinders():
    tests = 0
    for k in range(5):
        base = 3**k
        for b in range(base):
            for j in range(8):
                bits = set()
                for index in range(2**j, 2**(j+1)):
                    x = b + index * base
                    word = 0
                    for t in range(j):
                        word += (x % 2) << t
                        x = (3*x + 1)//2 if x % 2 else x//2
                    bits.add(word)
                require(len(bits) == 2**j)
                tests += 1
    return tests


if __name__ == "__main__":
    print("First crossings and truncated q values", *check_pressure())
    print("Maps, center, separating depth, largest fixed-total overlap", *check_images())
    print("Cylinder octaves", check_cylinders())
