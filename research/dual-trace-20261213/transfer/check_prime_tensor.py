"""Exact finite checks of PRIME.md. Uses only the Python standard library."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import gcd, isqrt


def check(condition, *data):
    if not condition:
        raise AssertionError(data)


def tensor_residue(digits, m, p):
    # Literal repeated convolution, independent of Frobenius simplification.
    counts = Counter({0: 1})
    for _ in range(m):
        new = Counter()
        for v, count in counts.items():
            for digit in digits:
                new[v + digit] += count
        counts = new
    return {v: count % p for v, count in counts.items() if count % p}


def cycles(a, b, digits, m, R):
    # The Frobenius graph may branch at 2. All its closed walks are in
    # [1, floor(mR)], and iterative pruning leaves a permutation.
    rows = {}
    for x in range(1, int(m * R) + 1):
        rows[x] = [
            (a*x + m*c) // b for c in digits if (a*x + m*c) % b == 0
        ]
    live = set(rows)
    while True:
        incoming = {y for x in live for y in rows[x]}
        new = {x for x in live & incoming if any(y in live for y in rows[x])}
        if new == live:
            break
        live = new
    perm = {}
    for x in live:
        targets = [y for y in rows[x] if y in live]
        check(len(targets) == 1, "branch", m, x)
        perm[x] = targets[0]
    check(set(perm.values()) == live, "permutation")
    result = []
    while live:
        x = min(live)
        cycle = []
        while x in live:
            live.remove(x)
            cycle.append(Fraction(x, m))
            x = perm[x]
        check(Fraction(x, m) == cycle[0], "closure")
        result.append(tuple(cycle))
    return set(result)


def cells(a, b, digits, R):
    s = 1
    while (int(R) + 1) * len(digits)**s >= b**s:
        s += 1
    B = b**s
    inv = pow(a, -s, B)
    allowed = set()
    for word in product(digits, repeat=s):
        c = sum(a**(s-1-i) * b**i * v for i, v in enumerate(word))
        for t in range(int(R) + 1):
            allowed.add((t + inv*c) % B)
    check(len(allowed) < B, "missing cell")
    return B, allowed


def order(ratio, m):
    x = ratio % m
    d = 1
    while x != 1:
        x = (x * ratio) % m
        d += 1
    return d


def check_coset(cycle, a, b, p, B, allowed):
    M = cycle[0].denominator
    check(M > 1 and p > 3 and all(x.denominator == M for x in cycle), "denominator")
    ratio = a * pow(b, -1, M) % M
    inv = pow(B, -1, M)
    reps = [(x.numerator * inv) % M for x in cycle]
    for x, h, k in zip(cycle, reps, reps[1:] + reps[:1]):
        check(k == h*ratio % M, "transport")
        u, r = divmod(B*h, M)
        check(u in allowed and r == x.numerator % M and 0 < r < M, "cell")
    check(len(set(reps)) == order(ratio, M), "full coset")
    d = order(ratio, p)
    value = b**d - a**d
    power = 1
    while value % p == 0:
        power *= p
        value //= p
    check(M <= B*power, "stabilization")


def main():
    primes = [p for p in range(2, 302) if all(p % d for d in range(2, isqrt(p)+1))]
    cases = tested = extra = 0
    for n, q in ((2, 1), (3, 1), (4, 2), (5, 3), (6, 3)):
        a, b = 3**q, 2**n
        digits = [
            sum(2**i * 3**(q-j-1) for j, i in enumerate(word))
            for word in combinations(range(n), q)
        ]
        R = Fraction(max(digits), b-a)
        B, allowed = cells(a, b, digits, R)
        ordinary = cycles(a, b, digits, 1, R)
        exceptional = []
        for p in primes:
            m, previous = p, ordinary
            while m <= 301:
                if m <= 13:
                    coeff = tensor_residue(digits, m, p)
                    check(coeff == {m*c: 1 for c in digits}, "Frobenius", p, m)
                    tested += 1
                found = cycles(a, b, digits, m, R)
                check(previous <= found, "scaling", p, m)
                if p <= 3:
                    check(found == ordinary, "native powers", p, m)
                for cycle in found - ordinary:
                    check(gcd(cycle[0].denominator, m) == cycle[0].denominator)
                    check_coset(cycle, a, b, p, B, allowed)
                    extra += 1
                if m == p and found != ordinary:
                    exceptional.append(p)
                previous = found
                cases += 1
                m *= p
        print(f"({n},{q}) denominator-prime extras through 301 at {exceptional}")
        if (n, q) == (2, 1):
            check(7 in exceptional and 37 in exceptional, "retained controls")
    print(f"PASS {cases} graphs, {tested} direct tensor reductions, "
          f"{extra} nonintegral cycles counted with repetitions")


if __name__ == "__main__":
    main()
