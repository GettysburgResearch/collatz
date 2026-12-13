"""Exact, small checks for target-end splittings in JETS.md."""

from fractions import Fraction as F
from functools import lru_cache
from math import comb

W = F(7, 6)
ORDER = 3


def need(condition):
    if not condition:
        raise ArithmeticError("inconsistent strict renewal")


@lru_cache(None)
def paths(t, z):
    """Generate all inverse paths, using no record condition yet."""
    if not t:
        return ((z,),)
    result = []
    for x in [2 * z] + ([(2 * z - 1) // 3] if z % 3 == 2 else []):
        for previous in paths(t - 1, x):
            result.append(previous + (z,))
    return tuple(result)


@lru_cache(None)
def terms(t, z, primitive=False):
    """Explicit forward checks at all dates, beta = 3/5."""
    result = []
    for path in paths(t, z):
        k = 0
        records = [0]
        high = 0
        for i, x in enumerate(path[:-1], 1):
            need((3 * x + 1 if x % 2 else x) == 2 * path[i])
            k += x % 2
            score = 3 * i - 5 * k
            if score > high:
                high = score
                records.append(i)
        if records[-1] != t:
            continue
        if primitive and len(records) != 2:
            continue
        inv = F(1 << t, 3**k)
        x = path[0]
        b = z - x / inv
        need(inv >= 1 and b >= 0)
        result.append((x, k, inv, b))
    return tuple(result)


@lru_cache(None)
def weight(t, k, jet):
    """Value of w^k / lambda(w)^t, optionally Taylor truncated at 1."""
    if not jet or t == 0:
        return W**k / ((1 + W) / 2)**t
    return sum(comb(k, a) * comb(t + b - 1, b) * F(-1, 2)**b * (W - 1)**(a + b)
               for a in range(ORDER + 1) for b in range(ORDER + 1 - a))


def apply(t, z, lo, hi, fn, primitive=False, jet=False):
    return sum((weight(t, k, jet) * fn(x, inv * (lo - b), inv * (hi - b)) / inv
                for x, k, inv, b in terms(t, z, primitive)), F(0))


@lru_cache(None)
def g(t, z, lo, hi, jet=False):
    return apply(t, z, lo, hi, lambda x, l, r: int(l <= 0 < r), jet=jet)


@lru_cache(None)
def correction(t, z, lo, hi, jet):
    return g(t, z, lo, hi, jet) - sum(
        apply(h, z, lo, hi, lambda x, l, r: g(t - h, x, l, r, jet), primitive=True)
        for h in range(1, t + 1))


def check(t, z, lo, hi):
    direct = g(t, z, lo, hi)
    need(correction(t, z, lo, hi, False) == 0)
    residual = sum(apply(i, z, lo, hi,
                         lambda x, l, r: correction(t - i, x, l, r, True))
                   for i in range(t))
    need(g(t, z, lo, hi, True) - direct == residual)
    for cut in {0, t // 2, t - 1}:
        total = F(0)
        for s in range(cut + 1):
            for h in range(cut - s + 1, t - s + 1):
                def pair(x, l, r):
                    return apply(h, x, l, r,
                                 lambda y, a, b: g(s, y, a, b), primitive=True)
                total += apply(t - s - h, z, lo, hi, pair)
        need(direct == total)
    return int(residual != 0)


if __name__ == "__main__":
    tests = [check(t, z, lo, hi)
             for z in range(1, 9) for t in range(1, 10)
             for lo, hi in [(0, 100), (0, F(1, 4)), (F(1, 4), F(1, 2))]]
    need(sum(tests) > 0)
    print("Exact renewal, Taylor correction, crossing splits", len(tests))
    print("Nonzero Taylor corrections", sum(tests))
