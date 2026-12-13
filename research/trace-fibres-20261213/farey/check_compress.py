"""Exact finite checks for COMPRESS.md. Requires Python 3.10+ only."""

from bisect import bisect_right
from fractions import Fraction as Q
from check_return import verify, rounded, lower, flags, run


def floor_alpha(j):
    """j >= 0, alpha = log_2(3) - 1."""
    return (3**j).bit_length() - j - 1


def words(m):
    # A phase at zero, then the m phases {-j alpha}, right-continuous.
    def floor_signed(j):
        return floor_alpha(j) if j >= 0 else -floor_alpha(-j) - 1
    return {tuple(floor_signed(i + 1 - j) - floor_signed(i - j)
                  for i in range(m)) for j in range(m + 1)}


def allowed(d, word):
    last = 0
    for i, letter in enumerate(word):
        z = rounded(letter, d)
        here = (2 << letter) * d - 3 * z
        if i and letter == 0:
            # For the pair (2,1), 8d_start = 9d_after + 2w + 3w'.
            verify((last * here < 0) == (before % 9 in (1, 8)),
                   d, before, last, here)
            if last * here < 0:
                return False
        last = here
        before, d = d, z
    return True


def check_masks():
    total = 0
    for m in range(1, 10):
        factors = words(m)
        verify(len(factors) == m+1, m)
        for w in factors:
            tests = sum(1 for i, x in enumerate(w) if i and not x)
            actual = sum(allowed(d, w) for d in range(1, 3**m+1))
            verify(actual == 7**tests * 3**(m - 2*tests), m, w, actual)
            total += 3**m
    return total


def neighbors(k):
    a, b, c, d = 0, 1, 1, 1
    while min(b, d) <= k:
        if a+c <= floor_alpha(b+d):
            a, b = a+c, b+d
        else:
            c, d = a+c, b+d
    return Q(a, b), Q(c, d)


def check_chains():
    count = profiles = 0
    for bound in range(2, 110):
        m = 1
        while 3**m < bound:
            m += 1
        e = [d for d in range(1, bound+1)
             if any(allowed(d, w) for w in words(m))]
        if not e:
            continue
        pair = [tuple(max(0, bisect_right(e, rounded(t, d)) - 1)
                      for d in e) for t in (0, 1)]
        q = neighbors(max(m, len(e)+1))
        w, v = map(lower, q)
        verify(w[:m] == v[:m], bound)
        verify(flags(run(pair, w)) == flags(run(pair, v)), bound)
        count += 1
        for slope in q:
            a, b = slope.numerator, slope.denominator
            word = lower(slope)
            for d in e:
                if not allowed(d, word[:m]):
                    continue
                x = d
                row = [0]*b
                for i, t in enumerate(word):
                    row[i*a % b] = x
                    x = rounded(t, x)
                    if x not in e:
                        break
                else:
                    if x == d:
                        verify(2*row[-1] - row[0] == 1, bound, slope, row)
                        profiles += 1
    return count, profiles


if __name__ == '__main__':
    print('residue tests', check_masks())
    print('compressed chains and exact profiles', check_chains())
