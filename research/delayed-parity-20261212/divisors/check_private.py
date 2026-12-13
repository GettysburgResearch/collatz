"""Finite tests for PRIVATE.md and SATURATION.md with integer weights."""
from itertools import combinations, product
from math import gcd


def prime_support(n):
    n = abs(n)
    assert n
    p = 2
    result = set()
    while p * p <= n:
        if n % p == 0:
            result.add(p)
            while not n % p:
                n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        result.add(n)
    return result


def affine_branch(word):
    clock, powers, Cs = [0], [1], [0]
    for a in word:
        Cs.append(3 * Cs[-1] + 2 ** clock[-1])
        powers.append(powers[-1] * 3)
        clock.append(clock[-1] + a)
    return powers, Cs, clock


def branch_polynomials(word, quadratic):
    powers, Cs, clock = affine_branch(word)
    polynomials = []
    for a, b, k in zip(powers, Cs, clock):
        if quadratic:
            raw = (a * a, 2 * a * b, b * b + 4 ** k)
        else:
            raw = (0, a, b)
        g = gcd(*raw)
        assert prime_support(g) <= {2, 3}
        polynomials.append(tuple(u // g for u in raw))
    return polynomials


def shared_roots(word, quadratic):
    polys = branch_polynomials(word, quadratic)
    weights = {}
    repeated = {}
    resultants = {}
    for i, j in combinations(range(len(polys)), 2):
        a, b, c = polys[i]
        d, e, f = polys[j]
        R = ((a * f - c * d) ** 2 - (a * e - b * d) * (b * f - c * e)
             if quadratic else b * f - c * e)
        assert R
        resultants[i, j] = abs(R)
        for p in prime_support(R):
            # The normalized powers of 3 are units outside three.
            if p == 3:
                candidates = range(3)
            elif not quadratic:
                candidates = [(-c * pow(b, -1, p)) % p]
            else:
                u, v = (a * e - b * d) % p, (a * f - c * d) % p
                if u:
                    candidates = [(-v * pow(u, -1, p)) % p]
                elif v:
                    candidates = []
                else:
                    assert p < 50000
                    candidates = range(p)
            for y in candidates:
                if (a * y * y + b * y + c) % p == (d * y * y + e * y + f) % p == 0:
                    repeated.setdefault((p, y), set()).update((i, j))
    for pair, xs in repeated.items():
        assert len(xs) >= 2
        p, y = pair
        assert xs == {i for i, (a, b, c) in enumerate(polys) if (a * y * y + b * y + c) % p == 0}
    h = len(polys)
    origins = list(range(1, 2049))
    estimates = 0
    for J in (set(range(h)), set(range(0, h, 2)), {0}, {h - 1}):
        weights = {pair: len(xs & J) for pair, xs in repeated.items() if xs & J}
        D = sum(w * w * (p.bit_length() - 1) for (p, y), w in weights.items())
        upper = sum(2 * (1 + int(quadratic)) * (R.bit_length() - 1)
                    * len({i, j} & J) for (i, j), R in resultants.items())
        assert D <= upper
        # Test (6) on the half with the largest weighted sums.
        scores = [sum(w * (p.bit_length() - 1) for (p, y), w in weights.items() if (x - y) % p == 0)
                  for x in origins]
        E = sorted(origins, key=lambda x: scores[x - 1], reverse=True)[:len(origins) // 2]
        n = {pair: sum((x - pair[1]) % pair[0] == 0 for x in E) for pair in weights}
        second = sum(k * k * (p.bit_length() - 1) for (p, y), k in n.items())
        assert sum(scores[x - 1] for x in E) ** 2 <= D * second
        assert second <= 11 * len(E) ** 2 + D * len(E)
        estimates += 1
    return estimates, len(repeated), max([len(xs) for xs in repeated.values()] + [0])


def projections():
    # Pivot matrix diag(2,3), two more rows (5,-7) and (-1,4).
    a = (1, 0, -1, 2)
    primes = [p for p in range(7, 151) if prime_support(p) == {p}]
    hits = illegal = 0
    for u, v in product(range(7), repeat=2):
        w = (6 * u, 6 * v, -6 + 15 * (u - 1) - 14 * v, 12 - 3 * (u - 1) + 8 * v)
        j = next((i for i, x in enumerate(w) if x not in range(0, 37, 6)), None)
        if j is not None:
            candidates = set.union(*(prime_support(w[j] - 6 * r) for r in range(7)))
            illegal += 1
        for p in primes:
            x = ((u - a[0]) * pow(2, -1, p)) % p
            y = ((v - a[1]) * pow(3, -1, p)) % p
            predicted = (u, v, (a[2] + 5 * x - 7 * y) % p, (a[3] - x + 4 * y) % p)
            assert predicted == tuple((z * pow(6, -1, p)) % p for z in w)
            if max(predicted) <= 6:
                hits += 1
                if j is None:
                    assert predicted == tuple(z // 6 for z in w)
                else:
                    assert p in candidates
    assert 0 < illegal < 49 and hits > 0
    return len(primes) * 49, hits


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    tests, pairs, maximal = 0, 0, 0
    for word in product((1, 2), repeat=5):
        for quad in (True, False):
            n, m, a = shared_roots(word, quad)
            tests += n
            pairs += m
            maximal = max(maximal, a)
    assert maximal >= 3
    print("Checked", tests, "sieve tests and", pairs, "shared residues, maximum multiplicity", maximal)
    print("Projection tests and hits", projections())


if __name__ == "__main__":
    main()
