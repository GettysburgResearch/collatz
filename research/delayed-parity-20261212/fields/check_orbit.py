"""Finite checks of the divisibility charge, paired class gaps and pivots."""
from itertools import combinations, product
from math import gcd, prod

from check_symbols import factors, readings


def check(value):
    if not value:
        raise AssertionError()


def intercept():
    n = 0
    for start in range(1, 512, 2):
        xs = readings(start, 15)
        for i in range(len(xs)):
            c = a = 0
            for j in range(i+1, len(xs)):
                ratio = (3*xs[j-1]+1)//xs[j]
                check(ratio & (ratio-1) == 0)
                c = 3*c + (1 << a)
                a += ratio.bit_length()-1
                check(0 < c < 2**(3*a))
                check((xs[j] << a) == 3**(j-i)*xs[i]+c)
                check(c % gcd(xs[i], xs[j]) == 0)
                n += 1
    return n


def power_representative(u, p):
    f = factors(u)
    return (prod(q**(e % p) for q, e in f.items()),
            prod(q**(e // p) for q, e in f.items()))


def gaps():
    tests = 0
    for p in (2, 3, 5):
        classes = {}
        for x in range(1, 20001, 2):
            vx = 3*x + 1
            q = vx & -vx
            d, y = power_representative(x, p)
            e, z = power_representative(vx//q, p)
            check(3*d*y**p+1 == q*e*z**p)
            key = d, e, q
            if key in classes:
                u, v = classes[key]
                check(y*v > z*u)
                check(z >= 3*p*d*u**(p-1))
                check(y > 3*u**(p-1))
                tests += 1
            classes[key] = y, z
    check(tests > 0)
    return tests


def pivots():
    n = 0
    for rows in combinations(product(range(4), repeat=2), 3):
        minors = [a*d-b*c for (a, b), (c, d) in combinations(rows, 2)]
        if gcd(*minors) != 1:
            continue
        for m in minors:
            if m == 0:
                continue
            for p, e in factors(abs(m)).items():
                check(any(t % p for t in minors))
                check(e >= 1)
                n += 1
    check(n > 0)
    return n


if __name__ == "__main__":
    print("Affine intercepts", intercept())
    print("Consecutive paired class gaps", gaps())
    print("Exceptional pivot primes", pivots())
