"""Exact carry uniqueness and fixed-grade numerator distribution controls."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, gcd


def center(a, d):
    return (a + d//2) % d - d//2


def check_carries():
    paths = frequencies = 0
    for d in range(5, 152):
        if gcd(d, 6) != 1:
            continue
        length = 1
        while 4**length < d:
            length += 1
        inv4 = pow(4, -1, d)
        for counts in product(range(3), repeat=length):
            seen = set()
            for incoming in range(d):
                r = center(incoming, d)
                large = int(16*abs(r) >= d)
                carry = []
                for k in reversed(counts):
                    before = center(inv4*3**k*r, d)
                    numerator = 4*before - 3**k*r
                    assert numerator % d == 0
                    q = numerator//d
                    assert abs(q) <= 6
                    if 16*max(abs(before), abs(r)) < d:
                        assert q == 0
                    carry.append(q)
                    large += 16*abs(before) >= d
                    r = before
                assert (large == 0) == (incoming == 0)
                assert sum(v != 0 for v in carry) <= 2*large
                assert tuple(carry) not in seen
                seen.add(tuple(carry))
                frequencies += 1
            paths += 1
    print(f"centered carry signatures unique on {paths} count paths, "
          f"{frequencies} frequencies")


def raw_beta(bits):
    value = 0
    for j, b in enumerate(bits):
        if b:
            value = 3*value + 2**j
    return value


def law(n, k, d):
    row = {(0, 0): 1}
    for j in range(n):
        following = Counter()
        for (grade, r), count in row.items():
            if grade + (n-j-1) >= k:
                following[grade, r] += count
            if grade < k:
                following[grade+1, (3*r+2**j) % d] += count
        row = following
    return [row[k, r] for r in range(d)]


def check_counts():
    for n in range(2, 14):
        for k in range(1, n):
            d = (5, 7, 11, 13)[(n+k) % 4]
            words = [w for w in product((0, 1), repeat=n) if sum(w) == k]
            counts = Counter(raw_beta(w) % d for w in words)
            assert law(n, k, d) == [counts[r] for r in range(d)]
            for w in words:
                split = n//2
                u, v = w[:split], w[split:]
                assert raw_beta(w) == 3**sum(v)*raw_beta(u) + 2**split*raw_beta(v)
                if w[0]:
                    assert raw_beta(w) == 3**(k-1) + 2*raw_beta(w[1:])
    for n, k, d in [(40, 24, 25), (72, 45, 31), (144, 90, 77)]:
        row = law(n, k, d)
        total = comb(n, k)
        assert sum(row) == total
        error = max(Fraction(abs(d*count-total), total) for count in row)
        print(f"n={n} k={k} d={d}: exact worst relative error {error}")


if __name__ == "__main__":
    check_carries()
    check_counts()
