"""Small exact checks for COASTS.md. Run without -O."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from random import Random


def polynomial(exponents):
    exponents = list(exponents)
    out = [0] * (1 + max(exponents))
    for j in exponents:
        out[j] += 1
    return out


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def monic_gcd(a, b):
    a = trim(list(map(F, a)))
    b = trim(list(map(F, b)))
    while b:
        while len(a) >= len(b):
            q = a[-1] / b[-1]
            for j in range(1, len(b) + 1):
                a[-j] -= q * b[-j]
            trim(a)
        a, b = b, a
    return [x / a[-1] for x in a]


def gcd_checks():
    for m in range(2, 6):
        t = polynomial(2**j for j in range(m))
        r = polynomial(3 * 2**j + 2 * 2**k
                       for j, k in combinations_with_replacement(range(m), 2))
        assert monic_gcd(t, t[::-1]) == ([1, 1] if m == 2 else [1])
        assert monic_gcd(r, r[::-1]) == ([1, 0, 0, 1] if m == 3 else [1])


def calendar(qp, y):
    # y plays the role of 2^u.
    h = sum(q for q, p in qp)
    powers = [F(3**j, 1) for j in range(h + 1)]
    b = [int(y * x).bit_length() - 1 for x in powers]
    rates = [x / 2**j for x, j in zip(powers, b)]
    w = [b[i + 1] - b[i] for i in range(h)]
    x = {0: 1}
    p_val = F(1)
    for q, p in qp:
        assert q > max(x)
        p_val *= 1 - F(3**q, 2**p)
        for j, sign in list(x.items()):
            assert b[j + q] == b[j] + p
            x[j + q] = -sign
    assert sum(sign * rates[j] for j, sign in x.items()) == p_val
    assert all(w[j] == 1 for j in x if j < h)
    assert y * rates[h] < F(4, 3)
    d = [-sum(sign * rates[j] for j, sign in x.items() if j > l)
         / (3 * rates[l]) for l in range(h)]
    return h, w, b[-1], d, p_val


def phases():
    rng = Random(321)
    qp = [(5, 8), (12, 19), (41, 65)]
    examples = 0
    for m, depth, y in product((2, 3), range(1, 4),
                               (F(9, 8), F(8, 7), F(7, 6))):
        h, w, b, d, p_val = calendar(qp[:depth], y)
        for _ in range(8):
            # Tags at the first two heights suffice even for three grades.
            g = [rng.randrange(2)]
            for step in w:
                g.append(rng.randrange(g[-1] if step == 1 else 0, 2))
            c = [1 << j for j in g]
            # Choose a positive launch making the endpoint a multiple
            # of its tag with odd quotient. Intermediate states are
            # checked exactly, including the true fold.
            offset = 0
            shift = 0
            for step, tag in zip(w, c):
                offset = 3 * offset + (tag << shift)
                shift += step
            mod = 1 << (b + g[-1] + 1)
            x0 = ((c[-1] << b) - offset) * pow(3**h, -1, mod) % mod
            x0 += mod << 60
            a = F(x0, 1) / y
            s = a / 2**(m - 1)
            x = x0
            for j in range(h + 1):
                assert x % (2 * c[j]) == c[j]
                assert a <= x < 2 * a
                assert s <= x // c[j] < 2**m * s
                if j < h:
                    x, rem = divmod(3 * x + c[j], 2**w[j])
                    assert not rem
            assert (sum(v * z for v, z in zip(c, d)) - p_val * x0) % 1 == 0
            examples += 1
    return examples


if __name__ == "__main__":
    gcd_checks()
    count = phases()
    print("8 polynomial gcds and", count, "phase identities checked")
