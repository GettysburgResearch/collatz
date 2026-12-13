"""Finite checks of the ordinary and trace examples in Coincidences.md.

Run python3 -B check_coincidences.py from this folder.
All comparisons are exact. These tests do not certify the uniform bound.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def states(x, n):
    out = [x]
    for _ in range(n):
        x = step(x)
        out.append(x)
    return out


def periodic_checks():
    # There is a unique fixed point of the formal affine word.
    total = 0
    for h in range(2, 12):
        for word in product(range(2), repeat=h):
            a, b = 1, 0
            fixed = []
            for t, bit in enumerate(word, start=1):
                if bit:
                    a, b = 3*a, 3*b+(1 << (t-1))
                fixed.append(F(b, (1 << t)-a))
            for t in range(1, h):
                g = gcd(h, t)
                repeated = all(word[i] == word[i % g] for i in range(h))
                assert repeated == (fixed[t-1] == fixed[h-1])
                total += 1
    print("Prefix comparisons against the formal fixed point", total)


def trace(x, k):
    """Support of the whole trace polynomial on nonzero elements."""
    assert k % 2 == 1 and x > 0
    modulus = (1 << k)-1
    return frozenset((x << j) % modulus for j in range(k))


def reading(x, k):
    return tuple(trace(x+c, k) for c in (1, 2, 3))


def crt(res2, h, residue, odd):
    n = 1 << h
    return res2 + n*(((residue-res2)*pow(n, -1, odd)) % odd + odd)


def crt_checks():
    # Here all small odd degrees can be included, even those sharing divisors.
    degrees = [3, 5, 7, 9, 11]
    odd = lcm(*[(1 << k)-1 for k in degrees])
    target = -pow(2, -1, odd)
    count = 0
    for h in range(2, 9):
        lifts = {}
        for a in range(1 << h):
            word = tuple(t % 2 for t in states(a, h)[:-1])
            lifts[word] = crt(a, h, target, odd)
        assert len(lifts) == (1 << h)
        for tail in product(range(2), repeat=h-1):
            x = states(lifts[(0,)+tail], h)
            y = states(lifts[(1,)+tail], h)
            assert tuple(z % 2 for z in x[:-1]) == (0,)+tail
            assert tuple(z % 2 for z in y[:-1]) == (1,)+tail
            for i in range(h+1):
                assert (x[i]-y[i]) % odd == 0
                for k in degrees:
                    assert reading(x[i], k) == reading(y[i], k)
            count += 1
    print("Single mismatches invisible to all tested traces", count)

    h = 40
    x = states(crt(1, h, 1, odd), h)
    assert all(x[i] > x[i+2] > 1 for i in range(0, h, 2))
    for k in degrees:
        assert all(reading(x[i], k) == reading(x[0], k) for i in range(0, h+1, 2))
    print("Distinct states with equal readings on the repeated 10 word", h//2+1)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    periodic_checks()
    crt_checks()
