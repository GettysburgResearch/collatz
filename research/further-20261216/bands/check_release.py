"""Finite identities used in RELEASE and POWERS. Python 3.10+, no packages.

Only finite claims are tested, using integer and rational arithmetic.
"""

from collections import Counter
from fractions import Fraction
from math import comb
from random import Random


def valuation(n, p):
    assert n
    n = Fraction(n)
    a, b = n.numerator, n.denominator
    v = 0
    while a % p == 0:
        v += 1
        a //= p
    while b % p == 0:
        v -= 1
        b //= p
    return v


def reduce_mod(x, mod):
    x = Fraction(x)
    return x.numerator * pow(x.denominator, -1, mod) % mod


def count_paths(n):
    """Return the sequence Q_t(x), t=0,...,n, for each binary residue."""
    out = []
    for x in range(1 << n):
        q = [0]
        for _ in range(n):
            e = x % 2
            q.append(q[-1] + e)
            x = (3**e*x + e)//2
        out.append(q)
    return out


def finite_counts(stats):
    n = 12
    counts = count_paths(n)
    m = 1 << n

    def capacity(t, d):
        r = reduce_mod(d, m)
        return Fraction(sum(abs(q[t] - counts[(x+r) % m][t])
                            for x, q in enumerate(counts)), m)

    for d in (1, 5, -6, 12, Fraction(1, 3), Fraction(-7, 27), Fraction(13, 9)):
        for h in range(8):
            # Expected absolute gap at the finite horizon after h shared bits.
            lhs = capacity(n, d*2**h)
            rhs = sum(comb(h, k)*capacity(n-h, d*3**k) for k in range(h+1))
            assert lhs == rhs/2**h
            stats['binomial_displacements'] += 1

        r = reduce_mod(d, m)
        total = [0]*(n+1)
        departures = [0]*(n+1)
        for x, q in enumerate(counts):
            p = counts[(x+r) % m]
            for t in range(n):
                total[t+1] += abs(q[t+1]-p[t+1])
                departures[t+1] += (q[t] == p[t] and q[t+1] != p[t+1])
        for t in range(n):
            assert total[t+1] == total[t] + departures[t+1]
            stats['expected_departure_identities'] += 1


def record_products(stats):
    rng = Random(20261217)
    for n in (25, 40, 80, 120, 160):
        for _ in range(300):
            d = rng.randrange(1 << (n//2), 1 << (n//2+1))
            x = rng.randrange(1 << n)
            x1 = x
            x2 = x + d
            q1, q2 = 0, 0
            c1, c2 = 0, 0
            prior = -1
            records = []
            for t in range(n):
                if q1 == q2 and x1 != x2 and t > prior:
                    h = valuation(x2-x1, 2)
                    if h:
                        prior = t+h
                        y = Fraction((x2-x1)*2**t, 3**q1)
                        assert valuation(y, 2) == t+h
                        assert valuation(y, 3) >= -q1
                        assert abs(y-d) == Fraction(abs(c2-c1), 3**q1)
                        records.append((t, h, q1, y))
                        stats['hold_records'] += 1
                e1, e2 = x1 % 2, x2 % 2
                x1, x2 = (3**e1*x1 + e1)//2, (3**e2*x2 + e2)//2
                c1, c2 = 3**e1*c1 + e1*2**t, 3**e2*c2 + e2*2**t
                q1 += e1
                q2 += e2
                assert x1*2**(t+1) == x*3**q1 + c1
                assert x2*2**(t+1) == (x+d)*3**q2 + c2
            if records:
                first = records[0][-1]
                prior = -1
                lhs = rhs = Fraction(1)
                for t, h, q, y in records:
                    v = valuation(y, 2)
                    assert v >= prior+h
                    prior = v
                    z = abs(y if y == first else y-first)
                    lhs *= z * Fraction(1, 2**v) * Fraction(3)**(-valuation(y, 3))
                    rhs *= z * Fraction(3**q, 2**(t+h))
                assert lhs <= rhs
                stats['frame_products'] += 1


def residuals(stats):
    rng = Random(9122026)
    for D in (1, -2, 21, 32, 109):
        for j in range(1, 13):
            for sign in (-1, 1):
                d = D*Fraction(3)**(sign*j)
                M, n = 39, 52
                J = j if sign == 1 else M-j
                mod = 2**(n+1)
                large = mod+reduce_mod(d*Fraction(3)**(-J), mod)
                for _ in range(20):
                    x = rng.randrange(2**n)
                    a = Fraction(x)
                    b = a+d
                    c = x+3**J*large
                    q = r = 0
                    for t in range(n):
                        if q == r:
                            u = b-a
                            P = max(0, -sign*j-q)
                            assert (3**P*u).denominator == 1
                            assert reduce_mod(b-c, 2**(n-t)) == 0
                            assert c-a-u == Fraction(3**q, 2**t)*(large*3**J-d)
                            stats['tie_residuals'] += 1
                        e, f = a.numerator % 2, b.numerator % 2
                        assert c % 2 == f
                        q += e
                        r += f
                        a, b = (3**e*a + e)/2, (3**f*b + f)/2
                        c = (3**f*c+f)//2
                        stats['congruent_tape_steps'] += 1


if __name__ == '__main__':
    stats = Counter()
    finite_counts(stats)
    record_products(stats)
    residuals(stats)
    print(dict(stats))
