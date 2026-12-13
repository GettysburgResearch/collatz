"""Finite controls for the square-mask rank, affine roots, and sieve weights."""
from fractions import Fraction as F
from math import gcd, isqrt, lcm, prod
from itertools import combinations_with_replacement

from check_symbols import factors, readings
from check_fields import step


def rank(values):
    basis = {}
    for value in values:
        while value:
            key = value.bit_length()
            if key not in basis:
                basis[key] = value
                break
            value ^= basis[key]
    return len(basis)


def relations():
    d = 6
    base = {}
    samples = []
    for x in range(64, 112):
        path = readings(x, d)
        integers = []
        for z in path:
            v = 0
            for p, a in factors(z).items():
                if a % 2:
                    v |= 1 << base.setdefault(p, len(base))
            integers.append(v)
        samples.append((path, integers))
    checks = 0
    for (path, vec), (other, labels) in combinations_with_replacement(samples, 2):
        r = rank([v ^ w for v, w in zip(vec, labels)])
        pairs = [v*w for v, w in zip(path, other)]
        count = 0
        first = d
        for mask in range(1, 2**d):
            z = prod(pairs[i] for i in range(d) if mask >> i & 1)
            if isqrt(z)**2 == z:
                count += 1
                first = min(first, mask.bit_length() - 1)
        assert count == 2**(d-r)-1
        if r < d:
            assert first <= r
        checks += 1
    return checks


def roots():
    count = 0
    for x in range(48, 112):
        z, r, i = x, F(0), 0
        for t in range(14):
            if z % 2:
                assert z == F(3**i, 2**t)*(x+r)
                r += F(2**t, 3**(i+1))
                i += 1
                count += 1
            z = step(z)
    return count


def mu(n):
    counts = factors(n)
    return 0 if any(a > 1 for a in counts.values()) else (-1)**len(counts)


def phi(n):
    return sum(gcd(n, k) == 1 for k in range(1, n+1))


def sieve():
    for z in range(1, 33):
        ts = range(1, z+1)
        g = sum(F(mu(b)**2, phi(b)) for b in ts)
        weights = {d: d * sum(F(mu(b//d)*mu(b), phi(b)) for b in ts
                          if b % d == 0) / g for d in ts}
        assert weights[1] == 1
        for d in ts:
            assert abs(weights[d]) <= d
            assert sum(weights[b]/b for b in ts if b % d == 0) == F(mu(d), phi(d)) / g
        assert sum(weights[d]*weights[e] / lcm(d, e)
                   for d in ts for e in ts) == 1/g
    return z


if __name__ == "__main__":
    print("Pair ranks and square-mask counts", relations())
    print("Exact rational roots", roots())
    print("Selberg weights through cutoff", sieve())
