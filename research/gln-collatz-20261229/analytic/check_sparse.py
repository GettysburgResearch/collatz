"""Small deterministic checks for Sparse (F2)-(F3) and Products.

Uses only the standard library. The trigonometric identities below use
floating point. All state, residue and cut checks use exact arithmetic.
"""

from cmath import exp, pi
from fractions import Fraction
from random import Random


def run(x, length):
    bits = []
    for _ in range(length):
        bit = x.numerator % 2
        bits.append(bit)
        x = (3**bit * x + bit) / 2
    return x, sum(bits)


def fourier(values):
    n = len(values)
    roots = [exp(-2j * pi * i / n) for i in range(n)]
    return [
        sum(values[i] * roots[(i * h) % n] for i in range(n)) / n
        for h in range(n)
    ]


def mark(j, u, shift):
    out = []
    for x in range(1 << (j + u)):
        y, q = run(Fraction(x), j)
        residue = int(y) % (1 << u)
        out.append((1j) ** ((q + shift) * (3 + residue) + residue))
    return out


def projected(j, u, k, c):
    """Check translation upper at every projected frequency, before averaging c."""
    f = mark(j, u, 0)
    n = len(f)
    m = 1 << (k + u)
    if c:
        f = [(f[(i + c) % n] - f[i]) / 2 for i in range(n)]
    pattern = fourier(f)
    energy = [sum(abs(z) ** 2 for z in pattern[h::m]) for h in range(m)]
    weights = [0.0] * (j - k + 1)
    for s in range(1 << (j - k)):
        a = run(Fraction(s), j - k)
        b = run(Fraction(s + c), j - k)
        if c and a == b:
            continue
        for _, q in (a, b):
            weights[q] += 2.0 ** -(1 + j - k)
    rhs = [0.0] * m
    for q, w in enumerate(weights):
        for h, z in enumerate(fourier(mark(k, u, q))):
            rhs[(3**q * h) % m] += w * abs(z) ** 2
    for e, b in zip(energy, rhs):
        assert e <= b + 1e-11
        if not c:
            assert abs(e - b) < 1e-11
    return m


def centered(value, modulus):
    return (value + modulus // 2) % modulus - modulus // 2


def cut_check(rng, a, r, u):
    n = a * r
    cuts = range(0, n + 1, a)
    # Place a small centered lift at a chosen cut and vary the higher bits.
    anchor = a * rng.randrange(4, r + 1)
    d0 = (n - anchor) // 2
    small = rng.randrange(1 << (anchor + u - 3 * a))
    h = (3**d0 * small + (rng.getrandbits(n - anchor) << (anchor + u + a))) % (
        1 << (n + u)
    )
    previous = None
    edges = 0
    for j in cuts:
        modulus = 1 << (j + u)
        eligible = [d for d in range(n - j + 1) if 4 * abs(2 * d - (n - j)) <= a]
        values = [centered(h * pow(3, -d, modulus), modulus) for d in eligible]
        tests = [int(abs(w) * (1 << (3 * a)) < modulus) for w in values]
        union = sum(tests) - sum(x * y for x, y in zip(tests, tests[1:]))
        assert union == int(any(tests))
        index = tests.index(1) if union else len(eligible) // 2
        d, w = eligible[index], values[index]
        if previous is not None:
            prev_j, prev_d, prev_w, prev_good = previous
            assert 0 <= prev_d - d <= a
            predicted = 3 ** (prev_d - d) * prev_w
            assert (w - predicted) % (1 << (prev_j + u)) == 0
            if union and prev_good:
                assert w == predicted
                edges += 1
        previous = j, d, w, union
    return edges


def product_chart(d, p, j):
    x = Fraction(p, 3**d) + j
    g = 0
    total = 0
    tested = 0
    for length in [2, 1, 4, 2, 3]:
        y, q = run(x, length)
        if g + q >= d:
            break
        modulus = 3 ** (d - g)
        v = p * pow(2, -total, modulus) % modulus
        assert x % 1 == Fraction(v, modulus)
        total += length
        g += q
        modulus = 3 ** (d - g)
        next_v = p * pow(2, -total, modulus) % modulus
        assert y % 1 == Fraction(next_v, modulus)
        # Confirm the fractional rule for arbitrary starting integer parts.
        for z in [0, 1, 5, 13]:
            w, q2 = run((x % 1) + z, length)
            if g - q + q2 < d:
                new_mod = 3 ** (d - (g - q + q2))
                assert w % 1 == Fraction(p * pow(2, -total, new_mod) % new_mod, new_mod)
                tested += 1
        x = y
    return tested


def main():
    rng = Random(823454)
    projections = sum(
        projected(j, u, k, c)
        for j in range(1, 6)
        for k in range(j)
        for u in range(1, 4)
        for c in [0, 1, -3, 11]
    )
    edges = sum(cut_check(rng, 16, 9, 3) for _ in range(120))
    assert edges > 0
    charts = sum(
        product_chart(6, p, j)
        for p in range(1, 3**6)
        if p % 3
        for j in [0, 1, 6]
    )
    print(f"{projections} projected frequencies, {edges} good edges, {charts} chart updates")


if __name__ == "__main__":
    main()
