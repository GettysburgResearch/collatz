"""Finite word identity and small minimum check for RADIAL.md."""
from fractions import Fraction
from itertools import product


def T(x):
    return (3*x + 1)//2 if x % 2 else x//2


def b(x):
    r = 0
    while x >= 3:
        x //= 3
        r += 1
    return r


def check_words(n):
    outputs = {}
    direct = 0
    least = None
    for x in range(1, 2**n + 1):
        y = x
        bits = []
        leading = 0
        for _ in range(n):
            bits.append(y % 2)
            leading += int(y < 2 * 3**b(y))
            y = T(y)
        assert sum(bits) - b(y) == leading - b(x)
        v = Fraction(2**n * y, 3**sum(bits))
        least = v if least is None else min(least, v)
        outputs[tuple(bits)] = y
        direct += 9**(leading - b(x))
    assert len(outputs) == 2**n
    trits = d = 0
    for w in product((0, 1), repeat=n):
        m = 3**sum(w)
        u = pow(2, -1, m)
        r = 0
        for bit in w:
            r = (3**bit * r + bit) * u % m
        r = r or m
        assert r == outputs[w]
        trits += 9**(sum(w)-b(r))
        d = max(d, sum(w) - b(r))
    assert trits == direct
    assert 3**d * least >= 2**n
    assert 3**d * least < 3 * 2**n
    return trits


def descend(limit):
    worst = 0
    for x in range(2, limit + 1):
        y = T(x)
        steps = 1
        while y >= x and steps <= 10000:
            y = T(y)
            steps += 1
        assert y < x
        worst = max(worst, steps)
    print(f"Strict descent checked at 2..{limit}. Maximum steps {worst}.")


if __name__ == "__main__":
    print("A_n(2), n=0..13", [check_words(n) for n in range(14)])
    descend(2**20)
