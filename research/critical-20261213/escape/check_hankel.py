"""Finite exact checks for integer powers and the Hankel argument.

The asymptotic estimates are proved in the note. This control exercises
the identities on small examples where the estimates need not be strong.
Only the Python standard library is needed.
"""

from fractions import Fraction
from itertools import product
from math import gcd

BETA = Fraction(3, 2)


def determinant(rows):
    """Integer determinant via fraction-free elimination."""
    a = [list(row) for row in rows]
    sign = pivot = 1
    for j in range(len(a) - 1):
        if not a[j][j]:
            i = next((i for i in range(j+1, len(a)) if a[i][j]), None)
            if i is None:
                return 0
            a[i], a[j] = a[j], a[i]
            sign = -sign
        for i in range(j+1, len(a)):
            for t in range(j+1, len(a)):
                num = a[i][t] * a[j][j] - a[i][j] * a[j][t]
                q, r = divmod(num, pivot)
                assert not r
                a[i][t] = q
        pivot = a[j][j]
    return sign * a[-1][-1]


def hankel(z, r):
    return [z[i:i+r] for i in range(r)]


def cramer(z, r):
    """Integral annihilator, leaving the leading determinant uncancelled."""
    a = hankel(z, r)
    lead = determinant(a)
    assert lead
    p = []
    for j in range(r):
        b = [list(row) for row in a]
        for i in range(r):
            b[i][j] = z[i+r]
        p.append(-determinant(b))
    return p + [lead]


def apply(p, z, i):
    return sum(v * z[i+j] for j, v in enumerate(p))


def check_first_failure():
    """Check the augmented determinant at the first failed shift."""
    count = 0
    for z in product((-1, 0, 1), repeat=9):
        for r in range(1, 5):
            if not determinant(hankel(z, r)):
                continue
            p = cramer(z, r)
            assert all(not apply(p, z, i) for i in range(r))
            t = next((i for i in range(r, 5) if apply(p, z, i)), None)
            if t is None:
                continue
            discrepancy = Fraction(apply(p, z, t), p[-1])
            n = t + 1 - r
            assert (determinant(hankel(z, t+1)) ==
                    p[-1] * (-1)**(n*(n-1)//2) * discrepancy**n)
            count += 1
    assert count > 1000


def check_root():
    """Nonzero geometric component plus two integral characteristic roots."""
    for d in range(1, 7):
        a, b = 2**d, 3**d
        assert gcd(a, b) == 1
        for n in range(9, 14):
            z = [a**(n-i) * b**i + 3*(-1)**i + 5*2**i for i in range(n+1)]
            p = cramer(z, 3)
            assert all(not apply(p, z, i) for i in range(n-2))
            assert sum(u * Fraction(b, a)**i for i, u in enumerate(p)) == 0
            q = []
            prev = 0
            for u in p[:-1]:
                prev, rem = divmod(a*prev-u, b)
                assert not rem
                q.append(prev)
            assert a*q[-1] == p[-1]
            assert (b-a)*max(map(abs, q)) <= max(map(abs, p))
            y = [apply(q, z, i) for i in range(n-1)]
            assert y[0] and y[0] % a**(n-2) == 0
            assert all(b*x == a*t for x, t in zip(y, y[1:]))


def check_sampling(y, d, clean):
    """Check all residue classes where the chosen clean interval exists."""
    inc = [Fraction(0)] + [b - BETA*a for a, b in zip(y, y[1:])]
    mass = sum(map(abs, inc))
    xi = Fraction(y[-1]) / BETA**(len(y)-1)
    for i in range(len(y)-clean):
        if any(inc[i+1:i+1+clean]):
            continue
        assert y[i] % 2**clean == 0
        z = y[i] // 2**clean
        assert abs(z - xi*BETA**i / 2**clean) <= mass / 3**clean
    for i in range(len(y)-d):
        assert (y[i+d] - BETA**d*y[i] ==
                sum(BETA**(d-h)*inc[i+h] for h in range(1, d+1)))


def check_orbits():
    for x in range(1, 300, 2):
        r = 0
        y = [x+1]
        for _ in range(24):
            t = 3*x+1
            a = (t & -t).bit_length()-1
            x = t >> a
            y.append((x+1) << (r+a-1))
            assert y[-1] - BETA*y[-2] == (2**(a-1)-1)*2**r
            r += a-1
        check_sampling(y, 5, 2)
    for h in range(41):
        v = Fraction(40+h, 40)
        vals = [v * BETA**j for j in range(36)]
        y = list(map(round, vals))
        for i in range(1, len(y)):
            digit = 2*y[i]-3*y[i-1]
            assert abs(digit) <= 2
            if digit:
                assert max(abs(vals[j]-y[j]) for j in (i-1, i)) >= Fraction(1, 5)
        check_sampling(y, 5, 2)


if __name__ == "__main__":
    check_orbits()
    check_first_failure()
    check_root()
    print("Hankel, recurrence, arithmetic sampling, and orbit checks passed.")
