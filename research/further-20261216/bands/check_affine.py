"""Finite identities in AFFINE, with small joint frequency illustrations.

No simulation or finite bound here proves a limiting assertion.
"""
from collections import Counter
from fractions import Fraction


def odd_rep(z, q):
    r = z % q
    return r if r % 2 else r + q


def gap(n):
    return (n & -n).bit_length() - 1


def descend(n, m, h):
    d = 0
    for k in range(m - 1, m - h - 1, -1):
        n += 3 ** k
        a = gap(n)
        n >>= a
        d += a
    return n, d


def shortcut(n, q):
    """Keep the same odd denominator q."""
    return (3 * n + q if n % 2 else n) // 2


def check(m, h):
    q, base, top = 3 ** m, 3 ** (m-h), 3 ** h
    inv = pow(2, -1, base)
    lifted = Counter()
    both = ties = 0
    slope = -5 * pow(2, -2, q) * pow(7, -1, q) % q
    for u in range(1, q, 3):
        z = (slope * u + 3) % q
        n = odd_rep(z, q)
        v, d = descend(n, m, h)
        assert v % base == pow(inv, d, base) * z % base
        lifted[u % base] += int(d <= 2*h)
        for t in range(top):
            up = (u + 2 * base * t) % q
            zp = (slope * up + 3) % q
            np = odd_rep(zp, q)
            _, dp = descend(np, m, h)
            both += int(d <= 2*h and dp <= 2*h)
            ti = slope * t % top
            assert (np - n - 2 * base * ti) % (2*q) == 0
            x, xp = n, np
            c = cp = 0
            for a in range(2*h+1):
                if c == cp and c < h:
                    b, r = divmod(xp - x, base * 3**c)
                    assert r == 0 and (2**a * b - 2*ti) % 3**(h-c) == 0
                    ties += 1
                c += x % 2
                cp += xp % 2
                x, xp = shortcut(x, q), shortcut(xp, q)
    assert sum(n*n for n in lifted.values()) == both
    print("m, h, congruences at ties, double box count", m, h, ties, both)


def illustrate(m):
    q = 3 ** m
    hits = {z for z in range(q) if z % 3 and
            descend(odd_rep(z, q), m, m)[0] == 1}
    size = 2 * (q//3)
    p = Fraction(len(hits), size)
    cov = {}
    for a, b in [(-1, 0), (5, 3), (2, 0)]:
        joint = sum((a*u+b) % q in hits for u in hits)
        cov[a, b] = round(float(Fraction(joint, size)-p*p), 6)
    print("m, hit rate, covariance of 1 indicators", m, round(float(p), 6), cov)


if __name__ == "__main__":
    for h in range(1, 5):
        check(h+4, h)
    for m in (6, 9, 12):
        illustrate(m)
