"""Exact controls for SHORTBV, CELLWEIGHT and two finite first-hit clusters."""
from fractions import Fraction
from math import gcd, isqrt, lcm, prod


def primes(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def conductors():
    small = primes(100)
    ds = {n: [d for d in range(1, n + 1) if not n % d] for n in range(1, 101)}
    phi = {n: sum(gcd(i, n) == 1 for i in range(n)) for n in ds}
    mu = {n: (0 if any(n % (p * p) == 0 for p in small)
              else (-1) ** sum(n % p == 0 for p in small)) for n in ds}
    J = [p for p in primes(2000) if p > 1421]
    checks = 0
    for q in ds:
        for a in range(q):
            if gcd(a, q) > 1:
                continue
            error = {d: phi[d] * sum((p - a) % d == 0 for p in J) - len(J) for d in ds[q]}
            primitive = {d: sum(mu[d // h] * error[h] for h in ds[d]) for d in ds[q]}
            assert sum(primitive[d] for d in ds[q] if d > 1) == error[q]
            checks += 1
    return checks


def selberg():
    shifts = (0, 2, 6)
    ps = (7, 11, 13, 17)
    k = len(shifts)
    Q = prod(ps)
    ds = {d: [p for p in ps if not d % p] for d in range(1, Q + 1) if not Q % d}
    mu = {d: (-1) ** len(s) for d, s in ds.items()}
    g = {d: Fraction(k ** len(s), d) for d, s in ds.items()}
    u = {d: prod(Fraction(k, p - k) for p in s) for d, s in ds.items()}
    cases = []
    for cutoff in (40, 100, 900):
        support = [d for d in ds if d <= cutoff]
        G = sum(u[r] for r in support)
        weights = {d: sum(mu[r // d] * mu[r] * u[r] for r in support if not r % d) / G / g[d]
                   for d in support}
        assert weights[1] == 1
        assert sum(weights[a] * weights[b] * g[lcm(a, b)]
                   for a in support for b in support) == 1 / G
        exact = 0
        # A fixed binary prefix and an extra odd class coprime to the sieve.
        for i in range(Q):
            x = 35 + 2 ** 10 * 9 * i
            P = prod(x + h for h in shifts)
            W = sum(weights[d] for d in support if not P % d) ** 2
            assert W >= int(gcd(P, Q) == 1)
            exact += W
        assert exact == Q / G
        cases.append(G)
    return cases


def first_hit(x):
    row = [(x, 0)]
    while x != 1:
        bit = x % 2
        x = (3 ** bit * x + bit) // 2
        row.append((x, row[-1][1] + bit))
    return row


def clusters():
    found = []
    P = set(primes(9000))
    for p in sorted(P):
        if p + 2 not in P:
            continue
        rows = [first_hit(p + i) for i in range(3)]
        if len({(len(row), row[-1][1]) for row in rows}) > 1:
            continue
        t, j = len(rows[0]) - 1, rows[0][-1][1]
        if all(11 * i - 20 * k < 11 * t - 20 * j
               for row in rows for i, (_, k) in enumerate(row[:-1])):
            fusion = next(i for i, col in enumerate(zip(*rows)) if len(set(col)) == 1)
            found.append((p, t, j, fusion))
    assert (1997, 35, 15, 17) in found
    assert (8291, 29, 10, 8) in found
    return found


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("Reduced classes for conductor inversion", conductors())
    print("Selberg G checks", selberg())
    print("Finite strict triples with prime endpoints (first, date, grade, fusion)", clusters())


if __name__ == "__main__":
    main()
