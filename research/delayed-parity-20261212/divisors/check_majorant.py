"""Exact dispersion algebra and grouped larger-sieve tests."""
from itertools import combinations
from fractions import Fraction
from math import gcd, lcm


def prime_support(x):
    assert x
    out = set()
    p = 2
    while p * p <= x:
        if not x % p:
            out.add(p)
            while not x % p:
                x //= p
        p += 1
    if x > 1:
        out.add(x)
    return out


def dispersion():
    coefficients = {1: 6, 3: -5, 5: 4, 9: 2, 15: -3, 25: 1, 35: 3, 49: -1}
    P = lcm(*coefficients)
    row = [sum(b for d, b in coefficients.items() if not x % d) for x in range(P)]
    assert min(row) >= 0
    mean = sum(Fraction(b, d) for d, b in coefficients.items())
    assert mean == Fraction(sum(row), P)
    divisors = [r for r in range(1, P + 1) if not P % r]
    phi = {r: sum(gcd(r, v) == 1 for v in range(r)) for r in divisors if r <= max(coefficients)}
    # Squared average multipliers over all reduced characters of period r.
    costs = []
    for h in (1, 3, 8, 20, 55):
        blocks = [sum(row[x - v] for v in range(h)) for x in range(P)]
        mass = Fraction(sum(b * b for b in blocks), P * h * h) - mean * mean
        multipliers = {}
        predicted = Fraction(0)
        for r in phi:
            q, residue = divmod(h, r)
            all_modes = Fraction(r * (q * q * (r - residue) + (q + 1) ** 2 * residue), h * h)
            assert all_modes >= 1
            multipliers[r] = all_modes - sum(multipliers[d] for d in multipliers if not r % d)
            assert 0 <= multipliers[r] <= phi[r]
            if r > 1:
                assert multipliers[r] <= Fraction(r, h)
                c = sum(Fraction(a, d) for d, a in coefficients.items() if not d % r)
                predicted += c * c * multipliers[r]
        assert mass == predicted
        costs.append(mass)
    return len(costs), costs[-1]


def assigned_rows():
    # Root weights include both repeated and singleton roots.
    pools = [{5, 7, 11, 13, 31}, {5, 7, 17, 19, 23, 31}, {7, 11, 23, 29}]
    word = (2, 3, 1, 1, 2, 2, 1, 3, 1)
    shifts = [0]
    total = 0
    for a in word:
        shifts.append(3 * shifts[-1] + 2 ** total)
        total += a
    tests = 0
    max_collision = 0
    for s in range(80):
        roots = {}
        for j, C in enumerate(shifts):
            for p in pools[((s >> (j % 7)) + j) % 3]:
                z = (-C * pow(3 ** j, -1, p)) % p
                roots.setdefault((p, z), set()).add(j)
        linear = sum(len(w) for w in roots.values())
        D = sum(len(w) ** 2 for w in roots.values())
        collisions = sum(len(prime_support(abs(3 ** j * shifts[i] - 3 ** i * shifts[j])) - {2, 3})
                         for i, j in combinations(range(len(shifts)), 2))
        assert D <= linear + 2 * collisions
        max_collision = max(max_collision, D - linear)
        X = list(range(1 + s, 750 + s))
        r = {key: sum(x % key[0] == key[1] for x in X) for key in roots}
        second = sum(v * v for v in r.values())
        assert sum(len(w) * r[key] for key, w in roots.items()) ** 2 <= D * second
        assert second <= len(X) * (D + 10 * len(X))
        tests += 1
    assert max_collision
    return tests, max_collision


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("Smoothed exact spectral checks and final variance", dispersion())
    print("Assigned larger-sieve rows and largest extra collision count", assigned_rows())


if __name__ == "__main__":
    main()
