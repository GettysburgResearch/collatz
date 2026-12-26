"""Integer lifts and repeated suffix changes for Continue.md."""

from fractions import Fraction
from itertools import product
from random import Random


def run(x, j):
    w = []
    for _ in range(j):
        w.append(x & 1)
        x = (3 * x + 1) // 2 if x & 1 else x // 2
    return tuple(w), x


def intercept(w):
    d = 0
    for i, bit in enumerate(w):
        d = 3 * d + (1 << i) if bit else d
    return d


def lift(y, bits):
    base = 1 << bits
    return base + y.numerator * pow(y.denominator, -1, base) % base


def affine(y, a, b, c):
    return Fraction(3) ** a * Fraction(2) ** b * y + c


def replace(rep, offset, j, a, b, c, bits):
    w, last = run(rep, offset + j)
    big_a = max(0, -a)
    big_b = max(0, a + b)
    k, q = 0, 0
    while k < len(w) and (q < big_a or k - q < big_b):
        q += w[-k - 1]
        k += 1
    if q < big_a or k - q < big_b:
        # Here every word bit was part of the guess.
        y = (3 ** sum(w) * rep + intercept(w)) >> len(w)
        assert y == last
        return lift(affine(y, a, b, c), bits), 0, True
    assert k == 0 or q == big_a or k - q == big_b
    r = len(w) - k
    old = intercept(w[r:])
    p, h = k - b, q + a
    assert 0 <= h <= p
    new = (1,) * h + (0,) * (p - h)
    delta = (Fraction(3) ** a * old + (1 << p) * c - intercept(new)) / 3 ** h
    shift = Fraction(1 << r, 3 ** sum(w[:r])) * delta
    x = lift(rep + shift, bits)
    actual, y = run(x, r + p)
    assert actual == w[:r] + new
    assert y % (1 << (bits - r - p)) == lift(affine(last, a, b, c), bits - r - p) % (1 << (bits - r - p))
    return x, r + p, False


if __name__ == "__main__":
    counts = [0, 0]
    for x, j, a, b in product(range(1, 65), range(9), range(-2, 3), range(-2, 3)):
        y = run(x, j)[1]
        c = Fraction(-1, 3)
        target = affine(y, a, b, c)
        if target.denominator % 2 == 0:
            continue
        z, i, direct = replace(x, 0, j, a, b, c, 64)
        assert run(run(z, i)[1], 12)[0] == run(lift(target, 32), 12)[0]
        counts[direct] += 1
    rng = Random(3)
    for _ in range(400):
        actual = rep = rng.randrange(1, 1 << 28)
        offset = 0
        for _ in range(4):
            j = rng.randrange(10)
            w, last = run(actual, j)
            assert w == run(run(rep, offset)[1], j)[0]
            while True:
                a, b = rng.randint(-2, 4), rng.randint(-4, 2)
                target = affine(last, a, b, 0)
                if target.denominator % 2 == 0:
                    continue
                c = Fraction(rng.randint(1, 10)) - (target % 1)
                break
            rep, offset, _ = replace(rep, offset, j, a, b, c, 160)
            actual = int(target + c)
            assert run(actual, 32)[0] == run(run(rep, offset)[1], 32)[0]
    exits = 0
    for u, j, d in product(range(1, 65), range(1, 9), (1, 2)):
        w, y = run(u, j)
        goal = 3 * y - d
        if 0 in w:
            r = j - 1 - w[::-1].index(0)
            gamma = 1 - (2 + d) * Fraction(2, 3) ** (j - r)
            x = lift(u + gamma * Fraction(1 << r, 3 ** sum(w[:r])), 64)
            tape, z = run(x, j)
            assert tape == w[:r] + (1,) * (j - r)
        else:
            z = 3 * ((3 ** j * (u + 1) >> j) - 1) - d
        assert run(z, 24)[0] == run(goal, 24)[0]
        exits += 1
    print(f"Continue: {exits} exit identities")
    print(f"Continue: {counts[0]} suffixes, {counts[1]} whole words, 400 four-change runs")
