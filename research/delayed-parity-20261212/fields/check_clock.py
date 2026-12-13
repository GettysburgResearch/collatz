"""Finite checks of the low-prime obstruction and scaled eliminant."""
from math import prod

from check_symbols import readings


def check(value):
    if not value:
        raise AssertionError()


def obstruction():
    primes = (17, 19, 23, 29, 31)
    n = 31
    m = prod(primes)
    x = 1+4**n*m
    check(x < 2**(3*n))
    path = readings(x, n)
    check(len(set(path)) == n)
    for i, y in enumerate(path):
        check(y == 1+3**i*4**(n-i)*m)
        check(all(y % p == 1 for p in primes))
    return n*len(primes)


def eliminate():
    tested = incidents = 0
    n = 14
    for start in range(1, 64, 2):
        xs = readings(start, n)
        scales = [1]
        for x, y in zip(xs, xs[1:]):
            scales.append(scales[-1]*((3*x+1)//y))
        us = [q*x for q, x in zip(scales, xs)]

        def c(i, j):
            return scales[j]//scales[i]*xs[j]-3**(j-i)*xs[i]

        for r in (1, 2, 4):
            for i in range(n-r):
                for j in range(i+1, n-r):
                    left = 3**r*c(i, j)+scales[j]//scales[i]*c(j, j+r)
                    left -= 3**(j-i)*c(i, i+r)
                    right = c(i, j)
                    check(left % 2 == 0 and right % 2 == 1)
                    for p in (5, 7, 11, 13):
                        if us[i]*us[j] % p == 0:
                            continue
                        u = us[i+r]*pow(us[i], -1, p) % p
                        v = us[j+r]*pow(us[j], -1, p) % p
                        tested += 1
                        if u == v and u != 0:
                            check((left-u*right) % p == 0)
                            for k in range(1, p):
                                if pow(u, k, p) == 1:
                                    delta = left**k-right**k
                                    check(delta and delta % p == 0)
                                    incidents += 1
    check(incidents > 0)
    return tested, incidents


if __name__ == "__main__":
    print("Constant residues on simple paths", obstruction())
    print("Scaled pair tests and power incidences", eliminate())
