"""Exact small checks for NINE.md and TRIT_TAIL.md using standard Python."""

from math import comb
from examples import path, shortcut


def stationary_check():
    weights = [0, 8, 16, 0, 11, 4, 0, 2, 22]
    transmitted = [0] * 9
    for residue, weight in enumerate(weights):
        for bit in (0, 1):
            outcome = ((3**bit * residue + bit) * 5) % 9
            transmitted[outcome] += weight
    assert sum(weights) == 63
    assert transmitted == [2 * v for v in weights]


def reverse_words(old, k):
    # Store the numerator B and length t in B/2^t. Adding an earlier
    # one beyond g-1 zeroes transforms B into 2^g B + 3^(k-1).
    latest = 8 * (k - 1) // 5 + 1
    for B, t in old:
        for g in range(1, latest - t + 1):
            yield 2**g * B + 3 ** (k - 1), t + g


def sets(precision):
    out = {0: {0}}
    words = [(0, 0)]
    for k in range(1, precision + 1):
        modulus = 3**k
        words = list(reverse_words(words, k))
        images = {(B * pow(2, -t, modulus)) % modulus for B, t in words}
        assert len(images) <= len(words) <= comb(8 * k // 5, k)
        assert all(v % (modulus // 3) in out[k - 1] for v in images)
        if k >= 2:
            assert all(v % 9 == 8 for v in images)
        out[k] = images
    return out


def small_checks(P):
    assert 301**627 < 2**1000 * 100**627
    assert 3**5 * 5**5 * 3**3 > 8**8
    for x in range(2, 101):
        assert min(path(x, 200)) < x
    max_k = max(P)
    for x in range(1, 2049):
        z = x
        q = high = records = 0
        for j in range(1, 121):
            q += z % 2
            z = shortcut(z)
            height = 8 * q - 5 * j
            if height > high:
                high = height
                records += 1
                for k in range(1, min(q, max_k) + 1):
                    assert z % 3**k in P[k]
            assert height <= 3 * records


def critical_date(N):
    # n = floor(log N / nu), equivalently 4^n <= 3^n N^2.
    n = 0
    while 4 ** (n + 1) <= 3 ** (n + 1) * N**2:
        n += 1
    return n


def sample(N, P, levels):
    n = critical_date(N)
    counts = [0] * len(levels)
    for x in range(N, 4 * N):
        for _ in range(n):
            x = shortcut(x)
        for i, k in enumerate(levels):
            counts[i] += int(x % 3**k in P[k])
    assert counts == sorted(counts, reverse=True)
    return n, counts


if __name__ == "__main__":
    stationary_check()
    P = sets(12)
    small_checks(P)
    print("verified the base range, stationary row and record inequalities")
    print("level, size, least nonnegative representative")
    for k in range(2, max(P) + 1):
        print(k, len(P[k]), min(P[k]))
    levels = (2, 4, 8, 12)
    print("N, n_N, denominator, counts for", levels)
    for j in (6, 10, 14, 16):
        N = 2**j
        n, counts = sample(N, P, levels)
        print(N, n, 3 * N, counts)
