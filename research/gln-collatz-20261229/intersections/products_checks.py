"""Reproducible small tests for Products, OddProducts, Reflections and TritSupply.

No asymptotic statement is inferred from these checks. Python 3.10+.
"""
from collections import Counter
from itertools import product
from math import log2


def entropy(values):
    c = Counter(values)
    n = c.total()
    return log2(n) - sum(x * log2(x) for x in c.values()) / n


def offset(gaps):
    a, b, c = 1, 1, 0
    for g in gaps:
        b *= 3
        c = 3*c + a
        a <<= g
    return a, b, c


def check_reflections():
    trials = 0
    for a, b in product(range(5), range(4)):
        m = (1 << a) * 3**b
        for h in (1, 2, 3):
            # Exhaust all mixed (x,z) inputs to the decoder. We avoid
            # inverting 2 or 3, by tabulating P and the derived linear row R.
            words = [offset([g]*h) for g in (1, 2, 4)]
            for (_, B, C), (D, _, F) in product(words, repeat=2):
                seen = {}
                for x in range(m):
                    if a and x % 2 == 0:
                        continue
                    for z in range(m):
                        if b and z % 3 == 0:
                            continue
                        key = (x*z % m, (B*F*x-C*D*z) % m)
                        assert key not in seen
                        seen[key] = x, z
                        trials += 1
    print("reflected mixed-prime row tests", trials)


def check_isometries():
    trials = 0
    for n in range(1, 9):
        m = 2**n
        for u, v, e in product((-3, -1, 1, 3), (-1, 1, 3), (0, 1)):
            image = {(((1+2*e)*u*x + u*e+v) * pow(2*u*x+v, -1, m)) % m
                     for x in range(e, m, 2)}
            assert len(image) == m//2
            trials += m//2
        for g in (1, 2, 3, 5):
            image = {(3*x*pow((x << g)-1, -1, m)) % m
                     for x in range(1, m, 2)}
            assert len(image) == m//2
            trials += m//2
    print("binary ratio isometry tests", trials)


def check_trits():
    trials = 0
    discrepancy = 0.0
    for size in range(1, 7):
        for gaps in product((1, 2, 5), repeat=size):
            def g(i):
                return gaps[i % size]

            def word(i, length):
                return tuple(g(j) for j in range(i, i+length))

            def z(i, m):
                a, _, c = offset(word(i-m, m))
                return c * pow(a, -1, 3**m) % 3**m

            def h(f):
                return entropy(f(i) for i in range(size))

            for length in range(4):
                rows = [[(z(i, m), word(i, length)) for i in range(size)]
                        for m in range(7)]
                diffs = []
                for left, right in zip(rows, rows[1:]):
                    increment = entropy(right)-entropy(left)
                    first = h(lambda i: (left[i], g(i+length))) - entropy(left)
                    second = h(lambda i: (right[i], g(i-1))) - entropy(right)
                    err = abs(increment - first + second)
                    discrepancy = max(discrepancy, err)
                    assert err < 1.e-10
                    diffs.append(increment)
                    trials += 1
                assert sum(abs(a-b) for a, b in zip(diffs, diffs[1:])) <= (
                    2 * entropy(gaps) + 1.e-10)
    print("cyclic trit identities", trials, "max float error", discrepancy)


if __name__ == "__main__":
    check_reflections()
    check_isometries()
    check_trits()
