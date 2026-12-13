"""Small finite controls for the quadratic-character comparison."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def path(x, k):
    states = [x]
    for _ in range(k):
        states.append(step(states[-1]))
    return states


def words(x, k):
    return tuple(t % 2 for t in path(x, k)[:-1])


def affine(w):
    q, c = [0], [0]
    for i, b in enumerate(w):
        c.append(3**b * c[-1] + 2**i * b)
        q.append(q[-1] + b)
    return q, c


def chi(x, p):
    y = pow(x, (p - 1) // 2, p)
    return -1 if y == p - 1 else y


def tv(counts, d):
    n = sum(counts.values())
    den = 2**d
    missing = den - sum(0 not in key for key in counts)
    return Fraction(
        missing * n
        + sum(abs(den * value - (n if 0 not in key else 0))
              for key, value in counts.items()),
        2 * n * den,
    )


def check_constants():
    count = 0
    for k in range(13):
        n = 2**k
        found = set()
        total = 0
        for w in product((0, 1), repeat=k):
            q, c = affine(w)
            key = (q[-1], c[-1] % n)
            assert key not in found
            found.add(key)
            x = -c[-1] * pow(3**q[-1], -1, n) % n
            assert words(x, k) == w
            assert 0 <= c[-1] <= 3**k - 2**k
            total += c[-1]
            count += 1
        assert 4 * total == k * n * n
    return count


def check_punctures():
    pairs = bad = 0
    for p in (5, 7, 11, 13, 17, 19):
        for k in range(1, 8):
            for x in range(1, 2**k + 1):
                w = words(x, k)
                q, _ = affine(w)
                states = path(x, k)
                dates = [0] + [j + 1 for j, b in enumerate(w) if b]
                roots = {}
                for a in dates:
                    aa = 2**(k-a) * 3**q[a]
                    for u in (0, 1, p-1):
                        z = -u - states[a] * pow(aa, -1, p)
                        roots[a, u] = z % p
                        assert path(x + 2**k * (u + z % p), a)[a] % p == 0
                for (a, u), root in roots.items():
                    for (j, v), other in roots.items():
                        if j <= a:
                            continue
                        c = affine(w[a:j])[1][-1]
                        target = (u-v) * 2**(k-a) * 3**q[j]
                        same = (c - target) % p == 0
                        assert same == (root == other)
                        pairs += 1
                        bad += int(same)
    return pairs, bad


def check_signs():
    checks = 0
    for p in (5, 7, 11, 13, 17, 19, 23):
        for k in range(1, 6):
            for x in range(1, 2**k + 1):
                q, _ = affine(words(x, k))
                dates = [0] + [j for j in range(1, k + 1) if q[j] > q[j-1]]
                states = path(x, k)
                slopes = [2**(k-j) * 3**q[j] for j in dates]
                roots = [(-states[j] * pow(a, -1, p)) % p
                         for j, a in zip(dates, slopes)]
                vectors = []
                for z in range(p):
                    values = path(x + 2**k * z, k)
                    assert all(values[j] == a*z + states[j]
                               for j, a in zip(dates, slopes))
                    symbols = tuple(chi(values[j], p) for j in dates)
                    assert symbols == tuple(chi(a, p) * chi(z-r, p)
                                            for r, a in zip(roots, slopes))
                    vectors.append(symbols)
                d = len(dates)
                assert tv(Counter(vectors), d) >= 1 - Fraction(p, 2**d)
                if len(set(roots)) != d:
                    continue
                for mask in range(1, 2**d):
                    totals = 0
                    for vec in vectors:
                        h = 1
                        for j, b in enumerate(vec):
                            if mask >> j & 1:
                                h *= b
                        totals += h
                    assert abs(totals) <= isqrt((mask.bit_count()-1)**2 * p)
                    checks += 1
    return checks


if __name__ == "__main__":
    print("Prefix constant checks", check_constants())
    print("Puncture pairs and collisions", check_punctures())
    print("Complete untwisted character sums", check_signs())
