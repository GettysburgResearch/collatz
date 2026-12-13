"""Finite checks of POWERS.md for rational roots and the linear exception."""
from fractions import Fraction
from itertools import product
from math import gcd, prod

if not __debug__:
    raise RuntimeError("Run these checks with assertions enabled.")


def intercepts(word):
    clocks, carries = [0], [0]
    for a in word:
        carries.append(3 * carries[-1] + 2 ** clocks[-1])
        clocks.append(clocks[-1] + a)
    return clocks, carries


def repeated(word, k, R):
    clocks, carries = intercepts(word)
    T, A = len(word), sum(word)
    theta = Fraction(carries[-1], 2 ** A - 3 ** T)
    b = theta.denominator
    phi = sum(gcd(u, b) == 1 for u in range(1, b + 1))
    B = A * k * R * phi
    z = max(2, theta.numerator // b + 1)
    x = theta + (z - theta) * 2 ** B
    assert x > 0 and x.denominator == 1
    x = x.numerator
    D = abs(b * z - theta.numerator)
    for m in range(R + 1):
        assert x % 2 and x > 0
        value = abs(b * x - theta.numerator)
        assert value == D * 3 ** (T * m) * 2 ** (B - A * m)
        if m % k == 0:
            root = 3 ** (T * m // k) * 2 ** ((B - A * m) // k)
            assert D * root ** k == value
        if m < R:
            for a in word:
                x, remainder = divmod(3 * x + 1, 2 ** a)
                assert not remainder and x % 2
    return theta


def rank_mod_p(vectors, p):
    basis = {}
    for v in vectors:
        v = list(v)
        for j in range(len(v)):
            a = v[j]
            if a:
                if j in basis:
                    v = [(x - a * y) % p for x, y in zip(v, basis[j])]
                else:
                    basis[j] = [(x * pow(a, -1, p)) % p for x in v]
                    break
    return len(basis)


def check_root_sets(word, roots):
    clocks, carries = intercepts(word)
    preimages = [frozenset(Fraction(2 ** A * a - C, 3 ** i) for a in roots)
                 for i, (A, C) in enumerate(zip(clocks, carries))]
    assert len(set(preimages)) == 8
    alphabet = sorted(set.union(*(set(u) for u in preimages)))
    vectors = [[int(a in u) for a in alphabet] for u in preimages]
    for p in (2, 3, 5, 7):
        assert rank_mod_p(vectors, p) >= 4
    # Check the monic normalizations on an ordinary realization of this word.
    A = clocks[-1]
    mod = 2 ** (A + 1)
    X = 2 ** 100 + ((2 ** A - carries[-1]) * pow(3 ** len(word), -1, mod)) % mod
    for i, (A, C, S) in enumerate(zip(clocks, carries, preimages)):
        x, rem = divmod(3 ** i * X + C, 2 ** A)
        assert not rem and x % 2
        assert prod(x - a for a in roots) == Fraction(3 ** i, 2 ** A) ** len(S) * prod(X - a for a in S)


def main():
    ratios = set()
    examples = 0
    for n in range(1, 4):
        for word in product((1, 2, 3), repeat=n):
            for k in (2, 3, 4, 5):
                ratios.add(repeated(word, k, 11))
                examples += 1
    assert {Fraction(-1), Fraction(1)} <= ratios
    cases = 0
    for word in product((1, 2), repeat=7):
        for roots in ((0,), (1, -1), (0, 1, -1), (-1, Fraction(-5), Fraction(-7))):
            check_root_sets(word, roots)
            cases += 1
    print("Checked", examples, "repeated words using", len(ratios), "periodic roots and", cases, "incidence lists.")


if __name__ == "__main__":
    main()
