"""Exact finite-prefix checks for Balanced.md, sections 4 and 5."""
from collections import defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import product

TAIL = F(1, 11)
SUP = 4
GAPS = (1, 2, 3)


def test(y, r):
    return max(F(), SUP - y) * max(F(), y - r - F(1, 23))


def residue(x, m):
    return x.numerator * pow(x.denominator, -1, 3**m) % 3**m


@cache
def tails(m):
    ans = []
    for gaps in product(GAPS, repeat=m):
        z = TAIL
        for g in reversed(gaps):
            z = (1 + 3 * z) / 2**g
        t = min_sum = d = 0
        for i, g in enumerate(gaps, 1):
            t += g
            if 4 * t - 7 * i < min_sum:
                min_sum = 4 * t - 7 * i
                d = i
        ans.append((d, z, F(1, 2**t)))
    return ans


@cache
def barrier(m):
    row = defaultdict(list)
    for d, z, weight in tails(m):
        if not d:
            row[residue(z, m)].append((z, 3**m * weight))
    return row


def threshold(k):
    j = 0
    while 3 ** (j + 1) <= 2**k:
        j += 1
    return j


def forward(k, j, a, b, m):
    """Dyadic y directly from its trit class, without ordinary trajectories."""
    ans = [F()] * (m + 1)
    for d, z, weight in tails(m):
        r = b + a * z
        start = residue(2**k * r, j)
        for u in range(start, SUP * 2**k + 1, 3**j):
            ans[d] += F(3**j, 2**k) * weight * test(F(u, 2**k), r)
    return ans


def backward(n, k, a, b, m):
    """Force ordinary binary steps from x, then only use fresh barrier tails."""
    ans = [F()] * (m + 1)
    max_y = SUP // a
    for y in range(1, max_y + 1):
        for u, mass in barrier(m)[y % 3**m]:
            ans[0] += a * mass * test(b + a * y, b + a * u)
    # A strict prefix gives x <= Y * 2^t / 3^d and t < 7d/4.
    xmax = max(max_y * 2 ** ((7 * d - 1) // 4) // 3**d
               for d in range(1, m + 1))
    for x in range(1, xmax + 1, 2):
        y, d, gap = x, 0, 0
        for t in range(1, (7 * m - 1) // 4 + 1):
            if y % 2:
                d += 1
                gap = 0
            gap += 1
            if d > m or t * 4 >= 7 * d or gap > max(GAPS):
                break
            y = (3 * y + 1 if y % 2 else y) // 2
            v, w = a * y, F(3**d * x, 2**t * y)
            # Exponentiated exact cutoff (9), avoiding any floating point logs.
            ratio = (x / w) / (2**t * v)
            assert 3 ** (m - d) <= 3**n * ratio < 3 ** (m - d + 1)
            for u, mass in barrier(m - d)[x % (3 ** (m - d))]:
                ans[d] += w * v / x * mass * test(
                    b + v, b + v * (1 - w + w * u / x))
    return ans


def main():
    count = 0
    observed = set()
    for n in (3, 4):
        for k in range(6):
            j = n + threshold(k)
            for bits in product((0, 1), repeat=k):
                a = F(3 ** sum(bits), 2**k)
                b = F()
                for bit in reversed(bits):
                    b = (3**bit * b + bit) / 2
                m = j - sum(bits)
                assert m > 0 and 3**j > SUP * 2**k
                direct = forward(k, j, a, b, m)
                assert direct == backward(n, k, a, b, m)
                observed.update(d for d, value in enumerate(direct) if value)
                count += 1
    assert observed >= {0, 1, 2, 3}
    print("prefixes", count, "nonzero cuts", sorted(observed))


if __name__ == "__main__":
    main()
