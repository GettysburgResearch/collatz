"""Finite exact controls for ENERGY.md. Run python3 -B check_energy.py."""
from collections import Counter
from math import comb

from check_current import require
from check_trit import trit


def binom(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def diff(n, k):
    return binom(n, k) - binom(n, k - 1)


def diff2(n, k):
    return diff(n, k) - diff(n, k - 1)


def check_derivatives():
    count = 0
    for n in range(81):
        for k in range(n + 2):
            require((n + 1) * diff(n, k) ==
                    (n + 1 - 2 * k) * binom(n + 1, k))
            count += 1
    return count


def check_shifts():
    # Verify the finite shift expansion in (6) with binomial numerators.
    count = 0
    for h in range(1, 13):
        s = 2 * h ** 2
        r = s - h
        for k in range(s + 2):
            for a in range(h + 1):
                actual = binom(r, k - a)
                linear = binom(r, k) - a * diff(r, k)
                remainder = sum((a - 1 - u) * diff2(r, k - u)
                                for u in range(a - 1))
                require(actual == linear + remainder)
                count += 1
            # Verify the resulting derivative error bound, with common
            # factor 2^s and without using the Gaussian estimate.
            top = (1 << h) * max(abs(diff2(r, k - u)) for u in range(h + 1))
            for d in range(h // 2 + 1, h + 1):
                twice_delta = 2 * d - h
                error = (twice_delta * diff(s, k)
                         - 2 * (binom(s, k) - (1 << h) * binom(r, k - d)))
                require(abs(error) <= 4 * h * h * top)
    return count


def check_expansion(n):
    # Clear a common factor 2^n y in (2). Cover every positive least
    # output representative, also comparing repeats far beyond a grade.
    counts = Counter((w.bit_count(), trit(w, n)) for w in range(1 << n))
    checks = 0
    for y in range(1, 3 ** n + 1):
        expected = [3 ** k * counts[k, y % (3 ** k) or 3 ** k]
                    for k in range(n + 1)]
        actual = [comb(n, k) for k in range(n + 1)]
        paths = [(y, 0)]
        for j in range(n):
            nxt = []
            for x, q in paths:
                charge = (3 * int(x % 3 == 2) - 1) * 3 ** q
                for a in range(n - j):
                    actual[1 + q + a] += charge * comb(n - 1 - j, a)
                nxt.append((2 * x, q))
                if x % 3 == 2:
                    nxt.append(((2 * x - 1) // 3, q + 1))
            paths = nxt
        require(actual == expected)
        checks += len(expected)
    return checks


if __name__ == '__main__':
    print("Trit endpoint expansions:", sum(check_expansion(n) for n in range(9)))
    print("Binomial derivative identities:", check_derivatives())
    print("Shift expansions:", check_shifts())
