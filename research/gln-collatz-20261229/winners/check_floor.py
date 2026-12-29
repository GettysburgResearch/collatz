"""Exact 2^22 floor and log bound below 0.61.

Adapted from PR 228 at 40982e3712b42f081b0a94d6fc763b48c5deb10c,
research/ordinary-20261202/escape/check_odd_occupation.py.
Changes are the floor, first grid value, final rational threshold,
and exhaustive descent to make the floor local to this check.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb

FLOOR = 2**22
LAST = 512
SUBDIVISIONS = 2


def ceildiv(x, y):
    return -(-x // y)


@lru_cache(maxsize=None)
def compositions(total, length):
    return comb(total - 1, length - 1)


def outside_count(x, h, k):
    # (3 + 1/FLOOR)^k <= numerator / FLOOR for k <= LAST.
    numerator = 3**k * (FLOOR + 2*k)
    lower_factor = h * FLOOR
    max_total = (x * numerator // lower_factor).bit_length() - 1
    count = 0
    for total in range(k, max_total + 1):
        first = max(FLOOR + 1, ceildiv(lower_factor << total, numerator))
        places = ceildiv(x - first, 1 << (total + 1))
        # Every three consecutive members of this dyadic class cover mod 3.
        count += compositions(total, k) * ceildiv(2*places, 3)
    return count


def certificate():
    grid = [(a << n) // SUBDIVISIONS for n in range(22, LAST)
            for a in range(SUBDIVISIONS, 2*SUBDIVISIONS)] + [1 << LAST]
    occupied = {FLOOR: 0}
    integral = F(0)
    for left, x in zip(grid, grid[1:]):
        n = x.bit_length() - 1
        best = (x - FLOOR) // 2 + 1
        for b in range(1, 9):
            h = max(x >> b, FLOOR)
            for d in (0, 1, 2, 3, 4, 6):
                # Choice of test clock is arbitrary; every candidate is valid.
                k = max(1, 1000 * (n - b - d) // 1585)
                best = min(best, k + occupied[h] + outside_count(x, h, k))
        occupied[x] = best
        integral += F(best*(x-left), left*x)
    finite = integral + F(occupied[grid[-1]], grid[-1])
    A = 3 + F(1, FLOOR)
    chi1, chi2 = F(967,1000), F(981,1000)
    if not (A**3 < (2*chi1)**5 and F(5,4)**5 < chi2**5*F(3,2)**3):
        raise ArithmeticError("power comparisons")
    tail = (F(2*LAST+2, 2**LAST) + 2*A*chi1**LAST/(1-chi1)
            + chi2**LAST/(1-chi2))
    # A first odd departure divisible by three may occur once.
    bound = (finite + tail + F(1,FLOOR))/3
    if not bound < F(61,100):
        raise ArithmeticError("final bound")
    print(f"upper bound on log correction, rounded UP to 1e-12: {ceildiv(bound.numerator*10**12,bound.denominator)}/1000000000000")


def small_floor():
    """First descent, allowing odd starts and skipping the intermediate even steps."""
    top = 0
    for x in range(3, FLOOR + 1, 2):
        y = x
        for t in range(1, 1025):
            a = 3*y + 1
            y = a // (a & -a)
            if y < x:
                top = max(t, top)
                break
        else:
            raise ArithmeticError(x)
    print("first odd descent through", FLOOR, "maximum odd steps", top)


if __name__ == '__main__':
    small_floor()
    certificate()
