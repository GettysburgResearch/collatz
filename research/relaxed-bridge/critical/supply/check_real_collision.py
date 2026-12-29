"""Arithmetic checks for RealCollision.md. Python 3, standard library only."""

from decimal import Decimal, getcontext
from fractions import Fraction
from itertools import product

getcontext().prec = 80


def constants():
    # 0.63092 < r < .631, so p_c < .75 and the slope b at .75 is < .024.
    assert 3**63092 < 2**100000 < 3**63100
    assert 631**2 < 3*369**2
    assert 3**122 * 36908**250 < 63092**250
    x = Fraction(631*369, 10**6)
    assert sum(x**j / j for j in range(1, 7)) > Fraction(264, 1000)


def intercept(w):
    a = 1
    b = 0
    for bit in w:
        b = 2*b + bit*a
        a *= 3**bit
    return b


def flips():
    # Use deterministic high-growth examples with selected mixed pairs.
    thresholds = [Decimal(2*j+2).exp() for j in range(1, 12)]
    w, positions, power = [], [], 1
    while len(positions) < 10:
        if power >= thresholds[len(positions)] * (1 << len(w)):
            positions.append(len(w))
            w.extend([0, 1])
            power *= 3
        else:
            w.extend([1, 1])
            power *= 9
    offsets = []
    for word in product([0, 1], repeat=len(positions)):
        for bit, i in zip(word, positions):
            w[i:i+2] = [bit, 1-bit]
        offsets.append(intercept(w))
    offsets.sort()
    assert min(y-x for x, y in zip(offsets, offsets[1:])) > 2 << len(w)
    return len(w), len(offsets)


def rotation(n):
    total = 0
    for w in product([0, 1], repeat=n):
        if 3**sum(w) >= 1 << n:
            continue
        good = 0
        for i in range(n):
            v = w[i:]+w[:i]
            if all(3**sum(v[:j]) <= 1 << j for j in range(1, n+1)):
                good += 1
        assert 3**sum(w) * (1 << good) >= 1 << n
        total += 1
    return total


if __name__ == "__main__":
    constants()
    print("bits and separated configurations", flips())
    print("negative-endpoint words checked", sum(rotation(n) for n in range(1, 13)))
