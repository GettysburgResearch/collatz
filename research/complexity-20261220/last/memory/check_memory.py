"""Finite tests for REUSE and PULSE. Python 3.10+, no packages."""
from collections import defaultdict
from fractions import Fraction
from itertools import permutations, product
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def orbit(x, k):
    q = c = 0
    for j in range(k):
        p = x & 1
        q += p
        c = (3 if p else 1) * c + (p << j)
        x = (3 * x + 1 if p else x) >> 1
    return x, q, c


def packing():
    tested = 0
    for length in range(1, 14):
        groups = defaultdict(set)
        for word in product((0, 1), repeat=length):
            q, c = [0], [0]
            for j, e in enumerate(word):
                q.append(q[-1] + e)
                c.append(c[-1] * 3**e + (e << j))
            b, m = 1 << length, 3**q[-1]
            den = b - m
            # All numerators in this iteration use the same signed denominator.
            z = c[-1]
            phase = min(range(length), key=lambda i: 3**q[i] << (length - i))
            x, y = z, None
            for i, e in enumerate(word):
                if i == phase:
                    y = x
                assert x % 2 == e
                x = (3**e * x + e * den) // 2
            assert x == z
            assert 0 <= 2 * y <= length * max(b, m)
            key = q[-1], z % den, phase, q[phase]
            assert (y - next(iter(groups[key]), y)) % den == 0
            assert y not in groups[key]
            groups[key].add(y)
            assert len(groups[key]) <= 1 + length * max(b, m) // (2 * abs(den))
            tested += 1
    print("periodic words checked", tested)


def generators():
    for w in range(3, 7):
        def gate(x, src, dest):
            return x ^ (((x >> src) & 1) << dest)

        for x in range(1 << w):
            for i, j, k in permutations(range(w), 3):
                y = z = x
                for _ in range(2):
                    y = gate(y ^ (1 << i), i, j)
                    z = gate(gate(z, i, j), j, k)
                assert y == x ^ (1 << j)
                assert z == gate(x, i, k)
    print("NOT and CNOT commutator identities through six wires")


def rows():
    # The three Stérin rows from descent/Collatz_first_descent.md section 2.
    rows = (
        (481830689072578523, 13939505713147609, (0, 1, 2, 3, 4)),
        (186625194282217882, 5399122598275177, (1, 2, 0, 3, 4)),
        (183098079513016552, 5297082114779110, (1, 2, 3, 4, 0)),
    )
    d = (0, 1, 3, 7, 10)
    b, m = 1 << 59, 3**34
    z = []
    for row, (r, s, f) in enumerate(rows):
        residuals = set()
        for i, dx in enumerate(d):
            y, q, c = orbit(r + dx, 59)
            assert q == 34 and y == s + d[f[i]]
            if not row:
                z.append(Fraction(c, b - m))
            residuals.add(b * (d[f[i]] + z[0]) - m * z[i] - c)
        assert len(residuals) == 1
    assert all(z[i] - z[0] == dx for i, dx in enumerate(d))
    # An actual transposition with exponents 0 and 1 and counts 3 and 1.
    z = (Fraction(-65, 17), Fraction(-179, 17))
    labels = tuple((3**(1 - i) * a) % 1 for i, a in enumerate(z))
    for i, a in enumerate(z):
        x = a.numerator * pow(a.denominator, -1, 1 << 80) % (1 << 80)
        y, q, c = orbit(x, 3)
        assert q == 2 + (1 - i) - i
        assert (3**q * a + c) / 8 == z[1 - i]
        assert (8 * labels[1 - i] - 9 * labels[i]) % 1 == 0
        assert (17 * y - z[1 - i].numerator) % (1 << 77) == 0
    assert labels[0] != labels[1]
    print("three five-label rows and a variable-count transposition")


def pulse():
    rng = Random(382722)
    for trial in range(128):
        n = rng.randrange(1, 18)
        width = rng.randrange(2, 11)
        layers = [[(rng.randrange(3), rng.randrange(width), rng.randrange(width))
                   for _ in range(width)] for _ in range(n)]
        inputs = [rng.randrange(2) for _ in range(width)]

        def layer(v, gates):
            return [(v[i], v[i] & v[j], v[i] | v[j])[g] for g, i, j in gates]

        a = [[0] * width for _ in range(n + 1)]
        b = [inputs] + [[0] * width for _ in range(n)]
        logical = inputs
        for t in range(n):
            f = [b[-1]] + [layer(row, spec) for row, spec in zip(b, layers)]
            new = [[x ^ y for x, y in zip(row, old)] for row, old in zip(f, a)]
            a, b = b, new
            logical = layer(logical, layers[t])
            assert b[t + 1] == logical
            assert all(not any(row) for row in b[t + 2:])
    # A permutation with a fully nonlinear branch in each back slot.
    w = 3
    states = set()
    for a, b in product(range(8), repeat=2):
        u = [(b >> i) & 1 for i in range(w)]
        f = u[0] | ((u[1] & u[2]) << 1) | ((u[2] | u[0]) << 2)
        states.add((b, a ^ f))
    assert len(states) == 64
    for i, (bit, base) in enumerate(((0, 0), (1, 4), (2, 0))):
        face = []
        for a, b in product((0, 1 << i), (base, base ^ (1 << bit))):
            u = [(b >> j) & 1 for j in range(w)]
            f = u[0] | ((u[1] & u[2]) << 1) | ((u[2] | u[0]) << 2)
            face.append([(a ^ f) >> j & 1 for j in range(3)])
        delta = [abs(x - y - z + t) for x, y, z, t in zip(*face)]
        assert delta == [2 * (j == i) for j in range(w)]
    print("128 layered pulse circuits, permutation and mixed differences")


def pulse_lifts():
    # A real reusable two-bit map, including positive lifts through 12 rounds.
    b, m = 1 << 17, 3**11
    r, s = 52988, 71621
    for n in range(1, 13):
        mod, y = 1, 0
        for _ in range(n):
            y = r + b * ((y - s) * pow(m, -1, mod) % mod)
            mod *= b
        for a, c in product((0, 1), repeat=2):
            x = y - 4 * a + 3 * c
            for _ in range(n):
                anchor = x + 4 * a - 3 * c
                assert x > 0 and anchor % b == r
                x, q, _ = orbit(x, 17)
                a, c = c, a ^ c
                assert q == 11
                assert x == s + m * ((anchor - r) // b) - 4 * a + 3 * c
    print("all four positive starts through each round count 1 to 12")


def selectors():
    from itertools import combinations
    from math import lcm

    def matching(r):
        gates = []
        for v in (0, 1):
            base = 0
            for length in range(2, r + 1):
                for i in range(length):
                    j = (v - i) % length
                    if i < j:
                        gates.append((base + i, base + j))
                base += length
        return gates

    def wire_order(gates, n):
        image = list(range(n))
        for i, j in gates:
            image[i], image[j] = image[j], image[i]
        seen, order = set(), 1
        for i in range(n):
            if i in seen:
                continue
            start, length = i, 0
            while i not in seen:
                seen.add(i)
                length += 1
                i = image[i]
            assert i == start
            order = lcm(order, length)
        return order, image

    total = 0
    for r in range(2, 10):
        gates = matching(r)
        n = r * (r + 1) // 2 - 1
        assert len(gates) == r * (r - 1) // 2
        order, image = wire_order(gates, n)
        assert order == lcm(*range(1, r + 1))
        base = 0
        for length in range(2, r + 1):
            for i in range(length):
                assert image[base + i] == base + (i - 1) % length
            base += length
        for d in range(4):
            bound = lcm(*range(1, 2 * d + 1))
            for subset in combinations(gates, d):
                order, _ = wire_order(subset, n)
                assert bound % order == 0
                total += 1

    rng = Random(9235)
    for degree in range(4):
        coeffs = {mask: rng.randrange(-2**20, 2**20)
                  for mask in range(256) if mask.bit_count() <= degree}
        values = [sum(c for j, c in coeffs.items() if j & u == j) % 2**17
                  for u in range(256)]
        for u in range(256):
            lifted = 0
            for j in coeffs:
                if j & u == j:
                    lifted += sum((-1)**((j ^ i).bit_count()) * values[i]
                                  for i in coeffs if i & j == i)
            assert lifted % 2**17 == values[u]
    print("sparse swap lists checked", total, "and 1024 interpolation checks")



if __name__ == "__main__":
    packing()
    generators()
    rows()
    pulse()

    pulse_lifts()
    selectors()
