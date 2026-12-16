"""Finite, exact checks for the bridge notes.  Run python -B check_bridge.py.

The ordinary launches in check_slots are deliberately changed with the test.
They are long prescribed prefixes, not alleged counterexamples.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd


def det(matrix):
    rows = [list(map(F, row)) for row in matrix]
    ans = F(1)
    for j in range(len(rows)):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return F(0)
        if pivot != j:
            rows[pivot], rows[j] = rows[j], rows[pivot]
            ans = -ans
        pivot_value = rows[j][j]
        ans *= pivot_value
        for i in range(j + 1, len(rows)):
            if rows[i][j]:
                scale = rows[i][j] / pivot_value
                for k in range(j, len(rows)):
                    rows[i][k] -= scale * rows[j][k]
    return ans


def rank(matrix):
    rows = [list(map(F, row)) for row in matrix]
    t = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(t, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[pivot], rows[t] = rows[t], rows[pivot]
        for i in range(t + 1, len(rows)):
            if rows[i][j]:
                scale = rows[i][j] / rows[t][j]
                for k in range(j, len(rows[i])):
                    rows[i][k] -= scale * rows[t][k]
        t += 1
    return t


def valuation(x, p):
    assert x
    x = F(x)
    num, den, v = abs(x.numerator), x.denominator, 0
    while num % p == 0:
        num //= p
        v += 1
    while den % p == 0:
        den //= p
        v -= 1
    return v


def reduce_mod(x, modulus):
    x = F(x)
    return x.numerator * pow(x.denominator, -1, modulus) % modulus


def intercept(word):
    c = 0
    for i, bit in enumerate(word):
        c = 3**bit * c + bit * 2**i
    return c


def orbit(x, word):
    vals = [F(x)]
    for bit in word:
        vals.append((3**bit * vals[-1] + bit) / 2)
    return vals


def launch(word, modulus=1):
    """CRT launch with the prescribed word, divisible by the odd modulus."""
    a = 2**len(word)
    seed = -intercept(word) * pow(3, -sum(word), a) % a
    seed += a * ((-seed * pow(a, -1, modulus)) % modulus)
    seed += a * modulus
    vals = orbit(seed, word)
    assert all(y.denominator == 1 for y in vals)
    assert all(int(y) % 2 == bit for bit, y in zip(word, vals))
    assert seed % modulus == 0
    return vals


def fixed(word):
    return F(intercept(word), 2**len(word) - 3**sum(word))


def test_reference(word):
    p, q = len(word), sum(word)
    b = orbit(fixed(word), word * 2)
    assert b[0] == b[p] == b[-1]
    r = rank([[b[i + j] for j in range(p)] for i in range(p)])
    for val in b[:p]:
        assert max(abs(val.numerator), val.denominator) <= 6**r
        assert gcd(val.denominator, 6) == 1
    seq = [3**sum((word * 2)[:i]) for i in range(2 * p)]
    d = rank([[seq[i + j] for j in range(p)] for i in range(p)])
    assert d * q % p == 0
    errors = [p * sum(word[:i]) - q * i for i in range(p)]
    assert max(errors) - min(errors) <= p * (d - 1)
    # Every period run is exactly described by two reference endpoints.
    actual = launch(word * 2)
    for i in range(p):
        a = 3**sum(word)
        assert (actual[i] - b[i]) * a == 2**p * (actual[i + p] - b[i + p])
    return r, d


def test_compression():
    w = list(map(int, "101101110110011001101010001110"))
    vals = launch(w)
    refs = []
    for a, c in zip((0, 7, 19), (7, 19, len(w))):
        part = w[a:c]
        left = fixed(part) if a != 7 else F(13, 11)
        right = orbit(left, part)[-1]
        refs.append((a, c, left, right))
    v = vals[0] - refs[0][2]
    for i in range(1, len(refs)):
        t = refs[i][0]
        v += F(2**t, 3**sum(w[:t])) * (refs[i - 1][3] - refs[i][2])
    assert v == F(2**len(w), 3**sum(w)) * (vals[-1] - refs[-1][3])
    den = 1
    for _, _, left, right in refs:
        den *= left.denominator * right.denominator
    assert v == 0 or valuation(den * v, 2) >= len(w)


def test_filtered_discrepancy():
    # On the word 110, the universal filter is (S^3-1)(S^3-9/8).
    v = [1, 1, 0] * 20
    r, t = 7, 29
    for flip in (0, 1):
        bit = v[t]
        assert bit == flip
        actual_word = v.copy()
        actual_word[t] ^= 1
        actual = launch(actual_word)
        f = [actual[i + 6] - F(17, 8) * actual[i + 3] + F(9, 8) * actual[i]
             for i in range(len(actual) - 6)]
        center = t + 1 - 6
        delta = (1 - 2 * bit) * (actual[t] + F(1, 2))
        mat = [[f[center + i + j - r] / delta for j in range(r + 1)]
               for i in range(r + 1)]
        assert abs(det(mat)) == 1
        for i, row in enumerate(mat):
            for j, x in enumerate(row):
                assert x.denominator & (x.denominator - 1) == 0
                if i + j <= r:
                    assert x == int(i + j == r)
        t += 1
    # A prime-power rank-one tail shows why propagation loses boundary dates.
    for p in (5, 7, 11):
        a, length = 6, 31
        f = [p**(length - i) for i in range(length + 1)]
        assert all(f[i] % p**a == 0 for i in range(length - a + 1))
        for i in range(length - 1):
            assert f[i] * f[i + 2] == f[i + 1] ** 2
        for layer in range(1, a + 1):
            assert all(f[i] % p**layer == 0 for i in range(length - layer + 1))
            assert f[length - layer + 1] % p**layer != 0


def check_slots(order, modulus, occupied, steps):
    """Rational resonant example, including vacant slots and genuine launches."""
    template = list(map(int, "111101111011011001001011"))
    P = len(template)
    assert P == 24 and sum(template) == 16
    assert all(3**sum(template[:i]) > 2**i for i in range(1, P + 1))
    assert intercept(template) == 89188433
    assert intercept(template[13:] + template[:13]) == 414482701
    base = F(3**8, 2**12)
    assert order % 2 == 1
    xi = base**order
    assert reduce_mod(xi, modulus) == 1
    g = 12 * order
    slots = [1 + g * k for k in range(steps + 1)]
    n = slots[-1] + 1
    v = (template * (n // P + 1))[:n]
    b = orbit(fixed(template), v)
    Z = orbit(0, v)
    w = [z - ref for z, ref in zip(Z, b)]
    assert w[13] / (-F(1, 2) - b[13]) == base
    assert w[37] / (-F(1, 2) - b[37]) == base**3
    u = v.copy()
    for i in occupied:
        t = slots[i]
        assert t % P == 13
        assert w[t] / (-F(1, 2) - b[t]) == xi**i
        assert reduce_mod(2 * Z[t] + 1, modulus) == 0
        u[t] ^= 1
    actual = launch(u, modulus)
    assert all(reduce_mod(x - z, modulus) == 0 for x, z in zip(actual, Z))
    A, B = xi.numerator, xi.denominator
    assert valuation(B, 2) == g
    z, gamma = [], []
    delta = 0
    for i, t in enumerate(slots):
        coeff = xi**i / w[t]
        assert valuation(coeff, 2) == 1
        U = coeff * (actual[t] - b[t])
        gamma.append(F(3)**(-delta))
        z.append(gamma[-1] * (U - 1) / (A - B))
        assert valuation(z[-1], 2) == 0
        if i:
            assert B * z[i] == A * z[i - 1] + gamma[i]
        delta += u[t] - v[t]
    l, last = 4, 9
    rows = [[gamma[i + j] for j in range(last)] for i in range(1, l + 1)]
    d = rank(rows)
    if d == l:
        cols = []
        for j in range(last):
            cand = cols + [j]
            if rank([[row[k] for k in cand] for row in rows]) == len(cand):
                cols = cand
        cols.append(last)
        H = [[z[i + j] for j in cols] for i in range(l + 1)]
        D = det([[z[j] for j in cols]] +
                [[gamma[i + j] for j in cols] for i in range(1, l + 1)])
        assert D == B**l * det(H)
        assert D and valuation(D, 2) >= g * l
    else:
        # Consecutive row dependence gives an exact homogeneous projection.
        for h in range(1, l):
            if rank(rows[:h + 1]) == h:
                break
        assert rank(rows[:h]) == h
        cols = []
        for j in range(last):
            cand = cols + [j]
            if rank([[row[k] for k in cand] for row in rows[:h]]) == len(cand):
                cols = cand
        p = [(-1)**i * det([[row[k] for k in cols] for a, row in enumerate(rows[:h + 1])
                             if a != i]) for i in range(h + 1)]
        assert p[-1]
        assert all(sum(p[i] * gamma[j + 1 + i] for i in range(h + 1)) == 0
                   for j in range(last))
        projection = [sum(p[i] * z[j + i] for i in range(h + 1))
                      for j in range(last + 1)]
        assert all(B * y == A * x for x, y in zip(projection, projection[1:]))
        assert projection[0] and valuation(projection[0], 2) >= g * last
    return d, len(str(int(actual[0])))


if __name__ == "__main__":
    count = 0
    for p in range(1, 9):
        for word in product((0, 1), repeat=p):
            test_reference(word)
            count += 1
    print("periodic reference and exact clock tests", count)
    test_compression()
    test_filtered_discrepancy()
    print("compression, triangular filtering and modular boundary controls passed")
    for order, modulus in ((3, 7 * 13 * 31), (5, 11 * 41), (21, 7**2 * 13)):
        for occupied in ((1, 3, 5, 7, 9, 11, 13), (1, 5, 7, 13)):
            print("slot modulus, occupied, correction rank and launch digits",
                  modulus, occupied, *check_slots(order, modulus, occupied, 16))
