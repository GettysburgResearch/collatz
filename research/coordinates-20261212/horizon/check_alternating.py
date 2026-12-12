"""Finite checks for signed real and dyadic ends of shortcut words."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import floor
from random import Random


def code(w):
    value = 0
    for j, e in enumerate(w):
        value = 3**e * value + 2**j * e
    return value


def check_words():
    for n in range(11):
        maps = defaultdict(dict)
        for w in product(range(2), repeat=n):
            c, a = code(w), sum(w)
            x = -c * pow(3**a, -1, 2**n) % 2**n
            y = x
            for j, e in enumerate(w):
                key = a, j + 1
                r = c % 2**(j + 1)
                assert maps[key].setdefault(r, w[:j+1]) == w[:j+1]
                assert maps[key].setdefault(w[:j+1], r) == r
                assert e == y % 2
                y = (3**e * y + e) // 2
            assert 2**n * y == 3**a * x + c


def check_signed(rng):
    for _ in range(2000):
        length, blocks, s = rng.randrange(1, 9), rng.randrange(1, 9), rng.randrange(1, 8)
        B = 2**length
        N = B**blocks
        counts = [rng.randrange(length+1) for _ in range(blocks)]
        c = [rng.randint(-5, 5) for _ in range(s)]
        words = [[] for _ in range(s)]
        u = []
        for a in counts:
            v = 0
            for j in range(s):
                w = [1]*a + [0]*(length-a)
                rng.shuffle(w)
                v += c[j] * code(w)
                words[j] += w
            u.append(v)
        I = sum(cj * code(w) for cj, w in zip(c, words))
        Rn = Fraction(rng.randint(-1000, 1000), rng.randrange(1, 60))
        R = Rn
        for a, v in reversed(list(zip(counts, u))):
            R = (v + B * R) / 3**a
        assert 3**sum(counts) * R == I + N * Rn
        left = (3**sum(counts) * R / N) % 1
        assert floor(N * left) == (I + floor(N * (Rn % 1))) % N


def check_path():
    # Redraw from the exact finite endpoint fibers on a small rational mesh.
    for n in range(1, 8):
        N = 2**n
        items = defaultdict(list)
        for w in product(range(2), repeat=n):
            for a in range(N):
                r = Fraction(2*a+1, 2*N)
                start = (code(w) + N * r) / 3**sum(w)
                b = floor(3**sum(w) * start) % N
                items[sum(w), b].append((a, code(w)))
        delta = p = 0
        for (_, b), states in sorted(items.items()):
            options = [(a, I) for a, I in states if a == p]
            if options:
                a, I = options[0]
                p, J = states[-1]
                assert b == (a + I) % N == (p + J) % N
                delta += I - J
                assert delta % N == p


if __name__ == "__main__":
    check_words()
    check_signed(Random(20261212))
    check_path()
    print("Prefix, signed composition, real endpoints and alternating paths verified.")
