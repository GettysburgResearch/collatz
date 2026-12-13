"""Exact finite inequalities for ROTATIONS.md. Run with Python 3."""

from fractions import Fraction as F


def check(value):
    if not value:
        raise ValueError("failed rotation check")


def log_interval(n, terms=110):
    """Use log n = 2 atanh((n-1)/(n+1)) with a geometric tail bound."""
    t = F(n - 1, n + 1)
    partial = sum(2 * t**k / k for k in range(1, 2 * terms, 2))
    tail = 2 * t**(2 * terms + 1) / ((2 * terms + 1) * (1 - t*t))
    return partial, partial + tail


def arithmetic():
    l2, u2 = log_interval(2)
    l3, u3 = log_interval(3)
    low, high = l3 / u2, u3 / l2
    check(l2 > F(69, 100))
    check(F(158496, 100000) < low < high < F(158497, 100000))
    # Adjacent Farey bounds. The first implies N >= 114 billion.
    # The second gives log_2 S < 86 under N <= 2^43.
    for a, b, c, d, gap, threshold in (
        (103768467013, 65470613321, 10439860591, 6586818670,
         1/(3 * 2**71 * l2), 114_000_000_000),
        (9767196315401, 6162414764360, 8573543875303, 5409303924479,
         F(1, 2**86), 2**43)
    ):
        check(b*c - a*d == 1)
        check(F(a,b) < low < high + gap < F(c,d))
        check(a+c > threshold)
    check(137_500_000_000 * low > 217_000_000_000)
    g = F(1585, 1000)
    # Two long arcs or six shorter arcs at N >= 2^36.
    for r, length in ((31, F(2**36, 6)), (10, 2**18)):
        check(27 * 36 * sum(g**i for i in range(r+1)) < length)
    # Medium shifts.
    check(63 * 50 < 256 * 18 * l2)
    check(63 * 50 < 5000 * l2)
    check(63 * (15 * 36 + 4002) * 2**18 < 114_000_000_000)
    # For the medium-shift proof use 37 in this first branch.
    check(63 * (15 * 37 + 4002) * 2**18 < 114_000_000_000)
    check(126 * (15 * 36 + 2**18 + 2) < 2**36)
    check(2_300_000_000 * (15 * 43 + 206) < 2**43)


SCALE = 10**9
RHO = 10**5


def updiv(n, d):
    return -((-n) // d)


def advance(p, k, v):
    """Upper envelope of u and 1 + factor*u, with upward rounding."""
    if v >= 0:
        num = 1585 * k * 10**9 + p
        den = 10**12 * p
    else:
        num = 1584 * k
        den = 1000 * p
    return max(v, SCALE + updiv(v * num, den))


def check_table():
    # None denotes an impossible terminal constraint.
    best60 = best62 = best_factor = 0
    for p in range(1, 256):
        k0 = p * 100000 // 158496 + 1
        check(F(158497 * (k0 - 1), 100000 * p) + F(1, 10**12) < 1)
        check(F(158496 * k0, 100000 * p) > 1)
        v = [None] * (p + 1)
        v[k0] = -RHO * SCALE
        for s in range(1, 63):
            updated = [None] * (p + 1)
            for k in range(p + 1):
                choices = [v[i] for i in (k-1,k+1)
                           if 0 <= i <= p and v[i] is not None]
                if choices:
                    updated[k] = advance(p, k, max(choices))
            v = updated
            if s % 2 == 0:
                factor = v[k0] + RHO * SCALE
                check(factor > 0)
                best_factor = max(best_factor, updiv(factor, SCALE))
                bound = updiv((450 + 4*p) * factor, 5 * SCALE)
                best62 = max(best62, bound)
                if s <= 60:
                    best60 = max(best60, bound)
    check(best60 < 114_000_000_000)
    check(best62 < 217_000_000_000)
    check(best_factor < 2_300_000_000)
    return best60, best62, best_factor


if __name__ == "__main__":
    arithmetic()
    print("rational inequalities passed")
    print("rounded upper bounds for s <= 60, s <= 62, factor", check_table())
