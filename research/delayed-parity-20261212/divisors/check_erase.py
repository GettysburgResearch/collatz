"""Finite multiplicity and dyadic-block checks in ERASE and SIGNS."""
from math import isqrt
from collections import Counter


def prime_lists(n):
    factors = [[] for _ in range(n + 1)]
    primes = []
    for p in range(2, n + 1):
        if factors[p]:
            continue
        primes.append(p)
        power = p
        while power <= n:
            for x in range(power, n + 1, power):
                factors[x].append(p)
            power *= p
    return [tuple(reversed(f)) for f in factors], primes


def controls(n):
    factors, primes = prime_lists(n)
    tested = repeated = 0
    mu = [int(len(f) == len(set(f))) * (-1) ** len(f) for f in factors]
    for x in range(1, n + 1):
        f = factors[x]
        assert (-1) ** len(f) == sum(mu[x // (d * d)]
                                     for d in range(1, isqrt(x) + 1) if x % (d * d) == 0)
        for k in range(1, len(f) + 2):
            candidates = []
            for p in sorted(set(f)):
                m = x // p
                row = (n + 1, *factors[m], 0, 0)
                if row[k] <= p <= row[k - 1]:
                    candidates.append((m, p))
            if k <= len(f):
                p = f[k - 1]
                m = x // p
                assert candidates == [(m, p)]
                tested += 1
                if f.count(p) > 1:
                    repeated += 1
                else:
                    assert mu[x] == -mu[m]
                    assert sorted(Counter(f).values()) == sorted([1, *Counter(factors[m]).values()])
            else:
                assert not candidates
    assert repeated > 0
    return len(primes), tested, repeated


def partition(lo, hi):
    blocks = []
    while lo < hi:
        size = 1
        while lo % (size * 2) == 0 and lo + 2 * size <= hi:
            size *= 2
        blocks.append((lo, size))
        lo += size
    return blocks


def intervals(n):
    factors, primes = prime_lists(3 * n)
    completed = boundaries = 0
    for k in range(1, 9):
        for m in range(2, n):
            row = (3 * n, *factors[m], *([0] * 10))
            lo = max(row[k], (n + m - 1) // m)
            hi = min(row[k - 1] + 1, (3 * n + m - 1) // m)
            blocks = partition(lo, hi)
            assert all(v <= 2 for v in Counter(size for _, size in blocks).values())
            assigned = {p for p in primes if any(b <= p < b + width for b, width in blocks)}
            actual = {p for p in primes if n <= p * m < 3 * n
                      and len(factors[p * m]) >= k and factors[p * m][k - 1] == p}
            assert assigned == actual
            if any((p in actual) != (row[k] * m <= n <= row[k - 1] * m)
                   for p in primes if n <= p * m < 3 * n):
                assert any(n <= q * m <= 3 * n for q in factors[m])
                boundaries += 1
            completed += 1
    assert boundaries
    return completed, boundaries


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print("Primes, insertion events, repeated-prime events", controls(12000))
    print("Dyadic decompositions and rank-boundary changes", intervals(640))


if __name__ == "__main__":
    main()
