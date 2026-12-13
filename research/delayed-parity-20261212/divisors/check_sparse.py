"""Small exact tests for SPARSE, SIEVE, FACTORS, CELLS. No asymptotic claims."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations_with_replacement, combinations
from math import gcd, lcm, prod


def path(x, m):
    q = 0
    states = [(x, q)]
    for _ in range(m):
        q += x % 2
        x = x // 2 if not x % 2 else (3 * x + 1) // 2
        states.append((x, q))
    return states


def survival(m, c):
    hits = 0
    comparisons = 0
    A = {}
    for i in range(m + 1):
        for horizon in range(m + 1):
            # Cache the event by the residue at this date.
            row = [path(x, horizon)[-1] != path(x + c, horizon)[-1]
                   for x in range(2 ** horizon)]
            A[i, horizon] = [row[path(x, i)[-1][0] % (2 ** horizon)]
                             for x in range(2 ** (2 * m))]
    for dates in combinations_with_replacement(range(m + 1), 3):
        gaps = [v - u for u, v in zip(dates, dates[1:])] + [m]
        product = [A[i, k] for i, k in zip(dates, gaps)]
        counts = sum(all(bits) for bits in zip(*product))
        original = sum(all(bits) for bits in zip(*(A[i, m] for i in dates)))
        assert original <= counts
        assert counts * (2 ** (2 * m)) ** 2 == prod(sum(row) for row in product)
        hits += counts - original
        comparisons += 1
    return comparisons, hits


def selberg(primes, cutoff):
    subsets = [s for r in range(len(primes) + 1) for s in combinations(primes, r)
               if prod(s) <= cutoff]
    mu = {prod(s): (-1) ** len(s) for s in subsets}
    phi = {prod(s): prod(p - 1 for p in s) for s in subsets}
    G = sum(Fraction(1, phi[r]) for r in mu)
    lam = {d: sum(Fraction(d * mu[r // d] * mu[r], phi[r]) for r in mu if not r % d) / G
           for d in mu}
    assert lam[1] == 1
    coefficients = defaultdict(Fraction)
    for d in mu:
        assert sum(lam[e] / e for e in mu if not e % d) == mu[d] / (phi[d] * G)
        for e in mu:
            coefficients[lcm(d, e)] += lam[d] * lam[e]
    assert sum(value / d for d, value in coefficients.items()) == 1 / G
    for x in range(2048):
        W = sum(value for d, value in coefficients.items() if not x % d)
        assert W == sum(lam[d] for d in mu if not x % d) ** 2
        assert W >= int(gcd(x, prod(primes)) == 1)
    return len(coefficients), G


def sets(X, primes):
    hits = defaultdict(int)
    moment = defaultdict(int)
    for x in X:
        factors = [p for p in primes if not x % p]
        key = prod(factors)
        hits[key] += 1
        for r in range(len(factors) + 1):
            for s in combinations(factors, r):
                moment[prod(s)] += 1
    for d in moment:
        assert hits[d] == sum((-1) ** sum((k // d) % p == 0 for p in primes) * m
                              for k, m in moment.items() if not k % d)
    return hits, moment


def cells():
    # A short exact cell and the inverse formula for indicator distributions.
    t = 23
    j = 10
    y = 41
    X = list(range(1, 2 ** t * y // (3 ** j) + 1))
    E = []
    for x in X:
        p = path(x, t)
        if p[-1] == (y, j) and max(11 * i - 20 * q for i, (_, q) in enumerate(p[:-1])) < 11 * t - 20 * j:
            assert 0 <= 2 ** t * y - 3 ** j * x < 6 * 2 ** t
            E.append(x)
    assert E
    primes = [11, 13, 17, 19, 23, 29, 31]
    a, b = sets(X, primes)
    c, d = sets(E, primes)
    distance = sum(abs(len(E) * a[k] - len(X) * c[k]) for k in a)
    errors = sum(abs(len(E) * b[k] - len(X) * d[k]) for k in b)
    assert distance <= 2 ** len(primes) * errors
    return len(X), len(E), distance


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("Shortened fusion triples and excess hits",
          [survival(5, c) for c in (-17, -3, 1, 2, 81)])
    print("Selberg lcm counts and G", [selberg((5, 7, 11, 13, 17), b) for b in (50, 200, 1200)])
    print("Interval size, cell count, scaled sum distance", cells())


if __name__ == "__main__":
    main()
