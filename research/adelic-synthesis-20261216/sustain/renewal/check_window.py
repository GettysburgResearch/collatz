"""Finite checks for COLLISION.md and WINDOW.md. Python 3.10+, standard library.

This is not a check of Bugeaud's theorem or of any all-depth asymptotic.
For small examples below its length range the suffix test is verified
by direct enumeration, with failures reported separately.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations_with_replacement


def require(flag):
    if not flag:
        raise AssertionError("window check failed")


def word(x, n):
    w = 0
    for i in range(n):
        bit = x % 2
        w |= bit << i
        x = (3 * x + 1) // 2 if bit else x // 2
    return w, x


def numerator(w, n):
    b = a = 0
    for i in range(n):
        if (w >> i) & 1:
            b = 3 * b + (1 << i)
            a += 1
    return a, b


def constants():
    # Elementary rational guards used in the written proof.
    require(3**12 > 2**19 and 3**63 < 2**100 and 3**5 < 2**8)
    require(12**2 < 3 * 7**2 and 5**2 > 2 * 3**2)
    require(2 * (4 * 63 * 37)**10 < 100**20)
    require(9**16 < 8**17)
    require(4 + 3 * Fraction(463, 10) * 36 * Fraction(17, 16)**2 < 6000)
    require(5 * 2**3 < 64 and 3**27 * 2**41 < 10 * 8**27)
    require(10 * 8193 * 2 * 25 > 8192 * 64 * 7)
    require((Fraction(9, 10) / 8193 - Fraction(20, 2**18))
            * Fraction(99, 100) > Fraction(2, 2**25))
    require(Fraction(99, 100) * 2**7 > 6 * 20)
    for k, ceiling in [(2**43, 15), (2**44, -20)]:
        bound = (k.bit_length() - 1) + 9 - (
            Fraction(9, 10) - Fraction(1, 4) - Fraction(1, 16)
        ) * Fraction(k, 2**37)
        require(bound < ceiling)


def flips():
    tested = 0
    for n in range(1, 9):
        m = 1 << n
        words = [word(x, n)[0] for x in range(m)]
        require(len(set(words)) == m)
        b = [numerator(w, n) for w in words]
        for x, (a, val) in enumerate(b):
            require((val + 3**a * x) % m == 0)
        # For any fixed a, B_a(w) = -3^a x (mod 2^n).
        # Varying a source translation runs through every shift at each a.
        for shift in range(m):
            weights = 0
            predicted = {}
            for x, w in enumerate(words):
                wp = words[(x + shift) % m]
                changes = w ^ wp
                f = changes.bit_count()
                ones = (w & wp).bit_count()
                # Exact normalized tilt under Bernoulli(2/3), denominator 6^n
                weights += 3**f * 4**ones * 2**(n - f - ones)
                for i in range(n):
                    key = i, w % (1 << i)
                    flip = (changes >> i) & 1
                    require(predicted.setdefault(key, flip) == flip)
                tested += 1
            require(weights == 6**n)
    return tested


def small_windows():
    counts = Counter()
    for k in range(5, 12):
        for ell in (1, 2, 3):
            p, m = k - ell, 1 << k
            part = 1 << p
            for left in (0, m + 5, 10**28 + 17):
                seen = set()
                tables = defaultdict(list)
                for x in range(left, left + m):
                    w, y = word(x, k)
                    require(w not in seen)
                    seen.add(w)
                    u, v = w % part, w >> p
                    a, b = numerator(u, p)
                    c, d = numerator(v, ell)
                    q = a + c
                    require(m * y == 3**q * x + 3**c * b + part * d)
                    counts["starts"] += 1
                    if q <= ell:
                        continue
                    H = 3
                    keep = all((1 << H) * 3**((u % (1 << i)).bit_count())
                               >= 1 << i for i in range(p + 1))
                    if keep:
                        require(3 * b <= p * (1 << H) * 3**a)
                        tables[a, c].append((x, y, u, v, b, d))
                for (a, c), rows in tables.items():
                    residues = defaultdict(list)
                    suffixes = set()
                    for row in rows:
                        x, y, u, v, *_ = row
                        residues[y % part].append(row)
                        suffixes.add((u, y % part))
                    if len(rows) == len(suffixes):
                        counts["injective families"] += 1
                    else:
                        # These toy sizes deliberately violate the length guard.
                        counts["short failing families"] += 1
                    totals = defaultdict(set)
                    diffs = defaultdict(set)
                    q = a + c
                    for bucket in residues.values():
                        for leftrow, rightrow in combinations_with_replacement(bucket, 2):
                            x, y, u, v, b, d = leftrow
                            xp, yp, up, vp, bp, dp = rightrow
                            delta = (yp - y) // part
                            require(m * part * delta == 3**q * (xp - x)
                                    + 3**c * (bp - b) + part * (dp - d))
                            totals[v, vp].add(delta)
                            diffs[v, vp, delta].add(bp - b)
                            counts["paired rows"] += 1
                    for group in totals.values():
                        require((len(group) - 1) * part <= 4 * 3**a)
                    for group in diffs.values():
                        require((len(group) - 1) * 3 <= 2 * p * (1 << H))
                        require(len({b % 3**a for b in group}) == 1)
                    # Cauchy on the accepted residues at an exact barrier
                    accepted = [len(bucket) for r, bucket in residues.items()
                                if 3**(q + word(r, p)[0].bit_count()) * (1 << H)
                                >= 1 << (k + p)]
                    require(sum(accepted)**2 <= len(accepted) *
                            sum(len(group)**2 for group in residues.values()))
    return counts


def long_valuations():
    tests = 0
    for ell in (1, 2, 4, 8, 16, 32):
        k = 8193 * ell
        for q in (ell + 1, k // 2, k):
            power = 3**q
            for t in {1, (1 << ell) - 1, 1 << (ell - 1)}:
                for d in {1, -1, 3**ell - 1, 1 - 3**ell, -3**(ell - 1)}:
                    value = abs(power * t + d)
                    require(value and (value & -value).bit_length() - 1 < 6000 * ell)
                    tests += 1
    return tests


if __name__ == "__main__":
    constants()
    print("arithmetic guards passed")
    print(flips(), "word and shift pairs")
    print(dict(small_windows()))
    print(long_valuations(), "sampled long-clock valuations")
