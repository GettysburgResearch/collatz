"""Finite dyadic block and denominator tests for LOCATION.md."""

from collections import defaultdict
from fractions import Fraction
from math import ceil
from random import Random


def factors(x):
    p = 2
    ans = []
    while p * p <= x:
        while x % p == 0:
            ans.append(p)
            x //= p
        p += 1
    if x > 1:
        ans.append(x)
    return ans[::-1]


def blocks(a, b):
    """Decompose [a,b) into maximal dyadic pieces."""
    while a < b:
        width = a & -a
        while width > b - a:
            width //= 2
        yield a, width
        a += width


def dyadic(A, N, M, P, B, q, k):
    original = {}
    terms = {}
    assignments = defaultdict(list)
    for x in range(A, A + N):
        fs = factors(x)
        if k > len(fs):
            continue
        p = fs[k - 1]
        m = x // p
        if M <= m < 2 * M and P <= p < 2 * P:
            original[x] = (m, p % q, (x - A) * B // N)
    for j in range(B):
        left = Fraction(A * B + N * j, B)
        right = left + Fraction(N, B)
        for m in range(M, 2 * M):
            fs = [2 * P] + factors(m) + [0] * k
            lo = max(ceil(left / m), P, fs[k])
            hi = min(ceil(right / m), 2 * P, fs[k - 1] + 1)
            levels = defaultdict(int)
            for start, width in blocks(lo, hi):
                levels[width] += 1
                assert levels[width] <= 2
                assignments[j, start, width].append(m)
                for p in range(start, start + width):
                    if len(factors(p)) == 1:
                        assert m * p not in terms
                        terms[m * p] = (m, p % q, j)

    assert original == terms
    pairs = set()
    for (j, start, width), assigned in assignments.items():
        left = Fraction(A * B + N * j, B)
        right = left + Fraction(N, B)
        m_range = [m for m in range(M, 2 * M)
                   if left <= m * start and m * (start + width - 1) < right]
        assert set(assigned) <= set(m_range)
        assert m_range == list(range(min(m_range), max(m_range) + 1))
        assert len(m_range) <= 1 + Fraction(N, B * P)
        for u in range(start, start + width):
            for v in range(start, start + width):
                if (u - v) % q:
                    continue
                key = (j, width, u, v)
                assert key not in pairs
                pairs.add(key)
                assert abs(u - v) <= Fraction(N, B * M)
    return len(original), len(pairs)


def denominators(beta, D, d0, Q):
    assert beta * D > 2
    bad = set()
    for d in range(1, d0 + 1):
        occupied = set()
        for q in range(1, Q + 1):
            v = beta * q * d
            h = round(v)
            if abs(v - h) <= Fraction(1, D):
                assert h and h not in occupied
                occupied.add(h)
                bad.add(q)
        assert len(occupied) <= 2 * beta * d * Q
    assert len(bad) <= 2 * beta * d0 ** 2 * Q
    return len(bad)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    rng = Random(301)
    terms, pairs = 0, 0
    for _ in range(96):
        a, b = dyadic(rng.randrange(1, 1025), 2048, 2 ** rng.randrange(3, 7),
                      2 ** rng.randrange(3, 7), rng.randrange(1, 9),
                      rng.randrange(1, 8), rng.randrange(1, 5))
        terms += a
        pairs += b
    bad = sum(denominators(Fraction(i, 128), 512, 3, 128) for i in range(1, 17))
    assert terms and pairs and bad
    print("Checked 96 partitions,", terms, "rank insertions,", pairs,
          "ordered pairs and", bad, "bad moduli")


if __name__ == "__main__":
    main()
