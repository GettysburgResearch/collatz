"""One-date occupancy with integer arithmetic and a replay of the arm identities."""
from fractions import Fraction
from math import isqrt


def check(ok):
    if not ok:
        raise AssertionError


def iterate(x, n):
    q = 0
    for _ in range(n):
        e = x & 1
        x = (3*x+1)//2 if e else x//2
        q += e
    return x, q


def first(x, b, steps):
    q = 0
    for i in range(steps+1):
        if x == b:
            return i, q
        if x == 1:
            break
        x, e = iterate(x, 1)
        q += e
    return None


def deadline(m):
    t = 0
    while 4**(t+1) <= (1 << (2*m))*3**(t+1):
        t += 1
    return t


def occupancy(m, delta=Fraction(1, 32)):
    size, t = 1 << m, deadline(m)
    cells = set()
    for x in range(size, 2*size):
        y, q = iterate(x, t)
        u, v = (1 << t)*y, 3**q*x
        check(u >= v)
        while 3*u >= 4*v:
            u, v = 3*u, 4*v
        check(v <= u and 3*u < 4*v)
        if ((u-v)*delta.denominator >= v*delta.numerator and
                (4*v-3*u)*delta.denominator >= 3*v*delta.numerator):
            cells.add((u*size)//v)
    return t, len(cells)


def arms(m=16, b=5):
    tests = pairs = 0
    size, h, K = 1 << m, 20, isqrt(m)
    for x in range(size, 2*size, 3):
        hit = first(x, b, 320)
        if hit is None or hit[0] <= h:
            continue
        ell, q = hit
        X, g = iterate(x, h)
        prev = 0
        dates = []
        for k in range(K+1):
            top = (3**k)*x
            j = top.bit_length()-1-m
            y = top >> j
            check(size <= y < 2*size and (k == 0 or 1 <= j-prev <= 2))
            prev = j
            dates.append(j)
            if iterate(y, h-j) != (X, g-k):
                continue
            check(first(y, b, ell) == (ell-j, q-k))
            for i in (0, 1, 3, 9, 28):
                t = ell-j+i
                z, r = iterate(y, t)
                w, u = iterate(b, i)
                check((z, r+k) == (w, q+u))
                numerator = ((1 << t)*z)*(3**(q+u)*x)
                denominator = ((1 << (ell+i))*w)*(3**r*y)
                check(numerator*(1 << j)*y == denominator*top)
                check(denominator <= numerator and
                      (numerator-denominator)*y < denominator)
                tests += 1
        for target in range(K+1):
            check(target in dates or target+1 in dates)
            pairs += 1
    check(tests and pairs)
    return tests, pairs


if __name__ == "__main__":
    for m in (8, 10, 12, 14, 16):
        print("m, time, cells at delta 1/32", m, *occupancy(m))
    print("suffix comparisons and neighboring-date tests", *arms())
