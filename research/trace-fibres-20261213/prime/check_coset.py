"""Exact cross-row identity and trit address examples over F_3.

The small field is deliberately outside Lichtman's large-field hypothesis.
No test of an asymptotic estimate is intended.
"""
from collections import Counter
from itertools import product


def words(n):
    return list(product(range(3), repeat=n))


def add(x, y):
    return tuple((i + j) % 3 for i, j in zip(x, y, strict=True))


def dot(x, y):
    return sum(i * j for i, j in zip(x, y, strict=True)) % 3


def primes(n):
    """Monic polynomials with constant term first, leading one omitted."""
    ans = set(words(n))
    for d in range(1, 1 + n // 2):
        for u, v in product(words(d), words(n - d)):
            c = [0] * (n + 1)
            for j, x in enumerate(u + (1,)):
                for k, y in enumerate(v + (1,)):
                    c[j+k] += x*y
            ans.discard(tuple(r % 3 for r in c[:-1]))
    return ans


def record(f):
    a = 1 + sum(3**(i + 1) * b for i, b in enumerate(reversed(f)))
    d = len(f) + 1
    if a % 2 == 0:
        a += 3**d
    elapsed = 0
    y = a
    for j in range(d-1, -1, -1):
        y += 3**j
        while y % 2 == 0:
            y //= 2
            elapsed += 1
    assert y > 0 and y % 2 == 1
    return elapsed, y, a % (3**d)


def run(n=6, m=2):
    irr = primes(n)
    H, V = words(n-m), words(m)
    rows = {h: [g for g in V if g+h in irr] for h in H}
    records = {f: record(f) for f in words(n)}
    tests = pairs = 0
    high = (0,)*(n-m-1) + (1,)
    for D in H:
        weights = {h: (records[(0,)*m+h][0] % 5) - 2 for h in H}
        by_shift = Counter()
        for z in V:
            for f in irr:
                other = add(f, z+D)
                if other in irr:
                    by_shift[z] += weights[f[m:]]
                    pairs += 1
                if D == high and z == (0,)*m:
                    u, v = records[f][2], records[other][2]
                    assert v == u + (3 if u % 9 != 7 else -6)
        for w in V:
            # Store separately the three coefficients of cube roots of unity.
            lhs, rhs = [0]*3, [0]*3
            for z in V:
                lhs[-dot(w, z) % 3] += by_shift[z]
            for h in H:
                for g in rows[h]:
                    for v in rows[add(h, D)]:
                        rhs[(dot(w, g) - dot(w, v)) % 3] += weights[h]
            assert lhs == rhs
            tests += 1
    assert pairs == len(irr)**2
    print(f"n={n} m={m} primes={len(irr)} pairs={pairs} identities={tests}")


if __name__ == "__main__":
    for n in range(3, 7):
        run(n, 2)
