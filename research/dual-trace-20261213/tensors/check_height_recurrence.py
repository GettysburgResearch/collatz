"""Finite checks for HEIGHT_RECURRENCE.md. Python 3.11 with local helpers."""

from fractions import Fraction as F
from itertools import combinations_with_replacement, product

from check_quadratic_extension import recurrence, trajectory


def step(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def divmod_poly(p, q):
    """Ascending coefficient order, [] is zero."""
    v = list(map(F, p))
    w = [F(0)]*(len(p)-len(q)+1)
    while len(v) >= len(q):
        j = len(v)-len(q)
        c = v[-1]/q[-1]
        w[j] = c
        for i, a in enumerate(q):
            v[i+j] -= c*a
        while v and not v[-1]:
            v.pop()
    return w, v


def gcd_poly(p, q):
    while q:
        p, q = q, divmod_poly(p, q)[1]
    return [F(a)/p[-1] for a in p]


def power(h, c=1):
    return [-c]+[0]*(h-1)+[1]


def multiply(p, q):
    r = [0]*(len(p)+len(q)-1)
    for i, u in enumerate(p):
        for j, v in enumerate(q):
            r[i+j] += u*v
    return r


def pair_test():
    pairs = {}
    compared = 0
    for a, b in combinations_with_replacement(range(1, 101), 2):
        key = (a+b, step(a)+step(b))
        for c, d in pairs.get(key, ()):
            assert a % 2 == b % 2 == c % 2 == d % 2
            compared += 1
        pairs.setdefault(key, []).append((a, b))
    return compared


def prescribed(x, word, n):
    y = [F(x)]
    for i in range(n):
        b = word[i % len(word)]
        y.append((3**b*y[-1]+b)/2)
    return y


def rational_test():
    other = periodic = factors = 0
    for h in range(1, 8):
        for word in product([0, 1], repeat=h):
            lam = F(3**sum(word), 2**h)
            fixed = prescribed(0, word, h)[-1]/(1-lam)
            for x in [7]+([fixed] if fixed > 0 else []):
                y = prescribed(x, word, 4*h+6)
                p = recurrence(y)
                p0 = gcd_poly(p, power(h))
                p1, r = divmod_poly(p, p0)
                assert not r
                assert not divmod_poly(power(h, lam), p1)[1]
                assert all(c.denominator == 1 for c in p0)
                b = len(p1)-1
                scaled = [c*2**(b-i) for i, c in enumerate(p1)]
                assert all(c.denominator == 1 for c in scaled)
                assert scaled[0] % 2 == 1
                z = [sum(u*t for u, t in zip(p0, y[i:]))
                     for i in range(len(y)-len(p0)+1)]
                assert all(not sum(c*2**k*v for k, (c, v) in
                                   enumerate(zip(scaled, z[i:])))
                           for i in range(len(z)-b))
                if b:
                    other += 1
                    assert x != fixed
                    continue
                assert x == fixed
                periodic += 1
                primitive = next(j for j in range(1, h+1)
                                 if y[j:j+h] == y[:h])
                for i, j in combinations_with_replacement(range(1, primitive), 2):
                    assert divmod_poly(multiply(power(i), power(j)), p)[1]
                    factors += 1
    return periodic, other, factors


def certificate_test():
    n = 128
    passed = shifted = 0
    for x in range(1, 193):
        xs = trajectory(x, n)[0]
        p = recurrence(xs)
        r = len(p)-1
        if (r+1)*(r+2) > 2*n or 2**n <= (x+1)*10**r:
            continue
        j = next(i for i, v in enumerate(p) if v)
        assert j < r
        assert xs[j] in (1, 2)
        assert xs[j+2] == xs[j]
        passed += 1
        shifted += j > 0
    return passed, shifted


if __name__ == "__main__":
    print("nontrivial two-date coincidences", pair_test())
    print("periodic, nonperiodic rational records, factors", rational_test())
    print("integer certificates, shifted", certificate_test())
