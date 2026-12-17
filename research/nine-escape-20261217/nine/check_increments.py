"""Finite exact identities in INCREMENTS.md. Run with python3 -B check_increments.py."""
from fractions import Fraction as F
from itertools import product

from check_flux import next_mass
from check_transfer import shortcut, require


def chi(x):
    return (-1, 0, 1)[x % 3]


def oddpart(x):
    return x // (x & -x)


def returns(x, m):
    x = oddpart(x)
    w = F(1)
    for _ in range(m):
        w *= F(3 * x, 3 * x + 1)
        x = oddpart(3 * x + 1)
    return x, w


def increment(y, n):
    # The omitted infinite tails repeat modulo three in the decoded input
    # because 2**period == 1 mod 3**n, including the n-1 inverse divisions.
    period = 2 * 3**(n - 1)
    den = ((1 << period) - 1)**(n - 1)
    num = legal = 0
    for gaps in product(range(1, period + 1), repeat=n - 1):
        x, total = y, 0
        for g in gaps:
            x = (x << g) - 1
            if x % 3:
                break
            x //= 3
            total += g
        else:
            stop, weight = returns(x, n - 1)
            require(stop == y)
            require(weight / x == F(3**(n - 1), y << total))
            num += chi(x) << ((n - 1) * period - total)
            legal += 1
    return F(num * 3**(n - 1), den * y), legal


def check_increments():
    a = [F(1)]
    cells = decoded = 0
    for n in range(1, 4):
        b = next_mass(a)
        for y in range(1, 2 * 3**n, 2):
            exact, legal = increment(y, n)
            require(exact == (b[y % len(b)] - a[y % len(a)]) / y, y, n)
            cells += 1
            decoded += legal
        a = b
    return cells, decoded


def check_marks():
    checked = 0
    for x in range(1, 301):
        z, w, q = x, F(1), 0
        for r in range(10):
            for m in range(r, 12):
                stop, weight = returns(x, m)
                stop2, weight2 = returns(z, m - q)
                require((stop, weight) == (stop2, w * weight2), x, m, r)
                checked += 1
            if z % 2:
                w *= F(3 * z, 3 * z + 1)
                q += 1
            z = shortcut(z)
    return checked


def check_boundary():
    # Test (7) with the finite weight w_m on the left and w_{m+1}
    # on its incoming term, summing all inverse gaps by periodicity.
    cells = 0
    for m in range(5):
        direct = incoming = outgoing = F(0)
        for y in range(1, 301, 2):
            weight = returns(y, m)[1]
            direct += chi(y) * weight / y
            outgoing += weight / y
            for g in (1, 2):
                scaled = (y << g) - 1
                if scaled % 3 == 0:
                    x = scaled // 3
                    incoming += F(4, 3) * returns(x, m + 1)[1] / x
            require(direct == incoming - outgoing, y, m)
            cells += 1
    return cells


if __name__ == "__main__":
    count, legal = check_increments()
    print(f"Trit increments: {count}, legal decoded representatives: {legal}")
    print(f"Shortcut mark splittings: {check_marks()}")
    print(f"Signed harmonic boundaries with finite weights: {check_boundary()}")
