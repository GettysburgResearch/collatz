"""Bounded exact arithmetic for Motion.md. Python 3.10+ without -O."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def small_floor():
    maximum = 0
    for x in range(2, 257):
        y = x
        for n in range(1, 1001):
            y = (3*y+1)//2 if y % 2 else y//2
            if y < x:
                maximum = max(maximum, n)
                break
        else:
            raise AssertionError(x)
    print('strict drops to 256, maximum steps', maximum)


def cost(B, n, gamma, cap):
    # Keep multiplicities of running minimum pairs (date, count),
    # representing h exactly by the numerator scaled to denominator 2^n.
    assert (3*B+1)**gamma.numerator < B**gamma.numerator * 2**gamma.denominator
    weight = Counter({(1, 1 << n): 1})
    for j in range(2, n+1):
        fresh = Counter()
        for (q, minimum), multiplicity in weight.items():
            for r in (q, q+1):
                fresh[r, min(minimum, 3**r << (n-j))] += multiplicity
        weight = fresh
    assert sum(weight.values()) == 1 << (n-1)
    C = (1 + F(1, 3*B))**n
    first = sum(w*h for (_, h), w in weight.items())
    second = sum(w*h*h for (_, h), w in weight.items())
    R = (C*first + C*C*second/B) / (3 << (2*n))
    assert R < cap
    print('floor', B, 'n', n, 'correction', float(R),
          'gain >', 2*(gamma-F(1, 2)-cap))


def reverse(q, bits):
    k = list(q)
    count = 0
    for t in reversed(range(len(bits))):
        k[t] = min(q[t], k[t+1]-bits[t])
        loss = int(k[t+1]-bits[t] > q[t])
        assert k[t+1]-k[t] == bits[t]+loss <= 1
        count += loss
    return count, k[0]


def all_pairs(n):
    # Test every reference and every fair walk, including low references.
    walks = list(product((0, 1), repeat=n))
    for path in walks:
        q = [0]
        for v in path:
            q.append(q[-1]+v)
        count = start = 0
        for bits in walks:
            a, b = reverse(q, bits)
            count += a
            start += b
        assert 2*(count+start) == (2*q[-1]-n)*len(walks)
    print('reverse identity for', len(walks)**2, 'pairs at length', n)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    small_floor()
    cost(256, 4, F('.63'), F('.12'))
    # This second floor is supplied by the separately replayed floor.cpp.
    cost(1 << 34, 31, F('.63092'), F('.01589'))
    all_pairs(8)
