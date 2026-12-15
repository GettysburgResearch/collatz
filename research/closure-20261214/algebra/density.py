"""Finite checks for DENSITY.md. Uses only the standard library."""
from fractions import Fraction
from math import comb


def T(x):
    return (3*x + 1)//2 if x % 2 else x//2


def first_nonpositive(x, horizon):
    s = x
    q = 0
    for j in range(1, horizon + 1):
        q += s % 2
        s = T(s)
        if 2*q <= j:
            return j, q, s
    return None


def is_anchor(x):
    if x % 2 == 0:
        return False
    n = 1
    while 2*x*3**n > 4**n:
        n += 1
    return first_nonpositive(x, 2*n) is None


def check(limit=10):
    count = 0
    for n in range(1, limit + 1):
        num = 0
        slope = Fraction(3**n, 4**n)
        for x in range(1, 4**n, 2):
            out = first_nonpositive(x, 2*n)
            if not out or out[0] != 2*n:
                continue
            _, q, y = out
            num += 1
            beta = y - slope*x
            assert q == n and 0 < beta <= Fraction(1, 2) - slope/3
            s = x
            debt = 0
            for i in range(2*n):
                debt += Fraction(1, s)
                s = T(s)
            assert debt < Fraction(16, y) and 2*x*slope > 1
            assert first_nonpositive(x + 4**n, 2*n) == (2*n, n, y + 3**n)
        assert num == comb(2*n - 2, n - 1)//n
        count += num
    print("Checked", count, "primitive first-return cylinders through", limit, "odd steps.")
    for x in range(1, 100001):
        assert is_anchor(x) == (first_nonpositive(x, 201) is None)
    print("Checked finite anchor cutoff through 100000 starts.")


if __name__ == "__main__":
    check()
