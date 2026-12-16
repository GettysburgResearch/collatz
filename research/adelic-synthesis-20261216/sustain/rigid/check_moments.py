"""Finite checks for MOMENTS.md. Run with Python 3, without -O."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import log, prod


def valuation(n, prime):
    assert n
    v = 0
    while n % prime == 0:
        n //= prime
        v += 1
    return v


def trajectory(start, length):
    assert start > 0 and start % 2
    x, s, b = [start], [0], [Fraction(0)]
    for i in range(length):
        t = 3 * x[-1] + 1
        e = valuation(t, 2)
        x.append(t >> e)
        b.append(b[-1] + Fraction(2**s[-1], 3**(i + 1)))
        s.append(s[-1] + e)
    for j, y in enumerate(x):
        assert (2**s[j]) * y == (3**j) * (start + b[j])
        for i in range(j):
            z = b[j] - b[i]
            assert z.denominator == 3**j
            assert valuation(z.numerator, 2) == s[i]
            t = (2**(s[j] - s[i])) * y - (3**(j - i)) * x[i]
            assert 0 < t <= 3**(j - i) * 2**(s[j] - s[i])
    return x, s, b


def factor_small(n):
    factors = Counter()
    p = 2
    while p * p <= n:
        while n % p == 0:
            factors[p] += 1
            n //= p
        p += 1
    if n > 1:
        factors[n] += 1
    return factors


def projections(start, m):
    x, s, _ = trajectory(start, m)
    h, j = log(max(x)), m * log(3) + s[-1] * log(2)
    f = (h + j * (1 + log(1 + h / log(2)))) / log(2)
    rows = [factor_small(y) for y in x]
    for p in set().union(*rows):
        v = [row[p] for row in rows]
        assert sum(v) <= f + 1e-10
        for level in range(1, max(v) + 1):
            count = sum(a >= level for a in v)
            assert (count - 1) * level * log(p) <= j + 1e-10


def moments(start, m, k):
    _, _, b = trajectory(start, m)
    z = [int(a * 3**m) for a in b]
    powers = [[a**h for a in z] for h in range(1, k + 1)]
    bound = 3**(k * (k + 1) // 2)
    count = 0
    for prefix in product(range(1 - bound, bound), repeat=m):
        c = prefix + (-sum(prefix),)
        if abs(c[-1]) >= bound or not any(c):
            continue
        assert any(sum(u * v for u, v in zip(c, p)) for p in powers)
        count += 1
    return count


def labelled(start, m, k):
    x, s, b = trajectory(start, m)
    bound = 3**(k * (k + 1) // 2)
    assert start >= 4 * (m + 1) * bound * max(1, b[-1])**(k + 1) * 3**(k*m)
    table = [[y**a for a in range(bound)] for y in x]
    keys = set()
    for a in product(range(bound), repeat=m + 1):
        key = (prod(row[t] for row, t in zip(table, a)), sum(a),
               sum(i * t for i, t in enumerate(a)), sum(i * t for i, t in zip(s, a)))
        assert key not in keys
        keys.add(key)
    return len(keys)


if __name__ == "__main__":
    for x0 in range(1, 502, 2):
        projections(x0, 10)
    tests = sum(moments(x0, m, k)
                for x0 in (3, 5, 19, 27, 61, 127)
                for m, k in ((6, 1), (3, 2)))
    labels = sum(labelled(x0, m, k)
                 for x0 in (2**82 - 1, 2**82 + 27)
                 for m, k in ((6, 1), (2, 2)))
    print("PASS", 251, "projection tests,", tests,
          "balanced coefficient vectors,", labels, "distinct labels")
