"""Finite checks of primitive root averaging and shifted product fibres."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod

from check_symbols import readings


def check(value):
    if not value:
        raise AssertionError()


def fibres():
    by_word = {}
    for x in range(1, 1024, 2):
        xs = readings(x, 4)
        word = tuple((3*a+1)//b for a, b in zip(xs, xs[1:]))
        by_word.setdefault(word, []).append(xs)
    tests = 0
    for e in product(range(-1, 2), repeat=4):
        bound = sum(abs(k) for k in e)
        if not bound:
            continue
        for group in by_word.values():
            values = Counter(prod(Fraction(y)**k for y, k in zip(row, e))
                             for row in group)
            check(max(values.values()) <= bound)
            tests += 1
    return tests


def identities():
    p = 65537
    log = {pow(3, j, p): j for j in range(p-1)}
    check(len(log) == p-1)
    tests = 0
    for x in range(1, 48, 2):
        terms = readings(x, 5)
        for a, b, c, d in product(terms, repeat=4):
            if max(a*b, c*d) >= p:
                continue
            integer = a*b == c*d
            modular = (log[a]+log[b]-log[c]-log[d]) % (p-1) == 0
            check(integer == modular)
            tests += 1
    return tests


if __name__ == "__main__":
    print("Clock and signed product classes", fibres())
    print("Fourth-moment identities", identities())
