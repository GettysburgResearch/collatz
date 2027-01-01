"""Exact finite tests for the formulas in Dilation. Rational cycles are controls."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter
from math import gcd, isqrt, prod


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p)+1))


def fixed(gaps):
    a, b, c = 1, 0, 1
    for g in gaps:
        a, b, c = 3*a, 3*b+c, c*2**g
    return Q(b, c-a)


def affine(y, gaps):
    out = [y]
    for g in gaps:
        out.append((3*out[-1]+1)/2**g)
    return out


def lap_checks():
    nwords = pairs = 0
    for n in range(1, 7):
        for gaps in product((1, 2, 3), repeat=n):
            center = fixed(gaps)
            if center < 0:
                continue
            ys = affine(center, gaps)
            assert ys[-1] == center
            assert all(gcd(x.numerator*x.denominator, 6) == 1 for x in ys)
            delta = Q(2**sum(gaps), 3**n)
            assert delta == prod(1+1/(3*x) for x in ys[:-1])
            initial = value = center+5
            for u in range(1, 5):
                value = affine(value, gaps)[-1]
                assert value == center+(initial-center)/delta**u
            nwords += 1
            for i in range(n):
                ps = Q(1)
                for h in range(1, n+1):
                    ps *= 1+1/(3*ys[(i+h-1) % n])
                    # Equivalent to (6) before reduction modulo one.
                    assert 1 <= ps <= delta
                    assert 1/delta**n <= ps**n/delta**h <= delta**n
                    pairs += 1
    return nwords, pairs


def primitive(n):
    p = n+1
    while not prime(p):
        p += n
    for z in range(1, p):
        if pow(z, n, p) == 1 and all(pow(z, i, p) != 1 for i in range(1, n)):
            return p, z
    raise ValueError(n)


def spectral():
    count = 0
    for n in range(1, 91):
        p, z = primitive(n)
        units = [u for u in range(n) if gcd(u, n) == 1]
        for d in range(1, n+1):
            if n % d:
                continue
            primes = [a for a in range(2, d+1) if d % a == 0 and prime(a)]
            c = [int(i % d == 0) for i in range(n)]
            for a in primes:
                c = [c[i]-c[i-d//a] for i in range(n)]
            assert 0 < sum(map(abs, c)) <= (n//d)*2**len(primes)
            for j in range(n):
                value = sum(v*pow(z, i*j, p) for i, v in enumerate(c)) % p
                assert (value != 0) == (n//gcd(n, j) == d)
            hits = Counter(u % d for u in units)
            assert set(hits) == {i for i in range(d) if gcd(i, d) == 1}
            assert len(set(hits.values())) == 1
            count += 1
    return count


def coordinates(n, k):
    # Product prime-power bases. Each CRT component root is chosen so
    # their product is the original primitive root.
    out = {0: 1}
    for p in range(2, n+1):
        if not prime(p) or n % p:
            continue
        m = p
        while n % (m*p) == 0:
            m *= p
        unit = (n//m)*pow(n//m, -1, m)
        t, b = k % m, m//p
        group = {t: 1} if t < m-b else {t-j*b: -1 for j in range(1, p)}
        out = {(u+unit*v) % n: a*c for u, a in out.items() for v, c in group.items()}
    return out


def product_bases():
    total = 0
    for n in range(1, 91):
        p, z = primitive(n)
        basis = set()
        for k in range(n):
            c = coordinates(n, k)
            assert all(abs(a) == 1 for a in c.values())
            assert sum(a*pow(z, j, p) for j, a in c.items()) % p == pow(z, k, p)
            basis.update(c)
            total += 1
        assert len(basis) == sum(gcd(n, k) == 1 for k in range(n))
    return total


if __name__ == "__main__":
    print("positive rational laps, intervals:", *lap_checks())
    print("exact frequency selectors and reduced residue laws:", spectral())
    print("prime-power basis expansions:", product_bases())
