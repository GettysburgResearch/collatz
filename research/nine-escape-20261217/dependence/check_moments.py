"""Exact arithmetic checks of the local calculations in D6 and D7."""
from fractions import Fraction as F
from math import comb, gcd, lcm, prod
from random import Random


def check(truth, context):
    if not truth:
        raise ArithmeticError(context)


def order(value, p):
    value = F(value)
    check(value, "order of zero")
    a, b = abs(value.numerator), value.denominator
    v = 0
    while a % p == 0:
        v += 1
        a //= p
    while b % p == 0:
        v -= 1
        b //= p
    return v


def primitive(vector):
    den = lcm(*(z.denominator for z in vector))
    result = [int(z*den) for z in vector]
    g = gcd(*result)
    return [v//g for v in result]


def moment(a, z, j):
    return sum(e*x**j for x, e in zip(a, z))


def first_coefficients(a, z, d):
    def side(sign):
        terms = [F(1)]+[F(0)]*d
        for x, e in zip(a, z):
            if sign*e <= 0:
                continue
            factor = [comb(abs(e), j)*x**j for j in range(d+1)]
            terms = [sum(terms[h]*factor[j-h] for h in range(j+1))
                     for j in range(d+1)]
        return terms
    c = [u-v for u, v in zip(side(1), side(-1))]
    check(not any(c[:d]), "unexpected lower coefficient")
    check(c[d] != 0 and c[d] == (-1)**(d-1)*moment(a,z,d)/d,
          "wrong first nonzero coefficient")


def null_row(a, first):
    # first=0 annihilates degrees 0 through len(a)-2.
    # first=1 instead annihilates degrees 1 through len(a)-1.
    return primitive([
        1/(x**first * prod(x-y for y in a if y != x)) for x in a
    ])


def interpolation(rng):
    tested = 0
    for r in range(1, 7):
        for _ in range(15):
            x = rng.randrange(1, 2000, 2)
            n = 2*r+4
            a, clock, y = [F(0)], [0], x
            for i in range(n):
                v = order(3*y+1,2)
                y = (3*y+1) >> v
                a.append(a[-1]+F(1 << clock[-1], 3**(i+1)))
                clock.append(clock[-1]+v)
            for i in range(n):
                for j in range(i+1, n+1):
                    check(order(a[j]-a[i],2) == clock[i], "difference at two")
                    check(order(a[j]-a[i],3) == -j, "difference at three")
            for first in (0,1):
                ids = sorted(rng.sample(range(n+1),r+2-first))
                labels = [a[i]+first*x for i in ids]
                z = null_row(labels,first)
                check(not any(moment(labels,z,k) for k in range(first,r+1)),
                      "nonzero moment")
                first_coefficients(labels,z,r+1)
                check(order(z[-1],3) >= r*(r+1)//2, "last coefficient")
                if first == 0:
                    check(order(z[0],2) >= sum(clock[i]-clock[ids[0]]
                                               for i in ids[1:-1]),
                          "first coefficient")
                tested += 1
    return tested


def rational_root():
    tests = 0
    for A in range(1, 25):
        for q in (1,3,5,11,15,31):
            t = F(1 << A, q)
            a, b = F(7,9), F(13,3)
            y = [a,b,a+b+t*a*b,F(0)]
            z = [1,1,-1,-1]
            check(prod((1+t*u)**e for u,e in zip(y,z)) == 1, "synthetic root")
            first_coefficients(y,z,1)
            check(order(moment(y,z,1),2) == A, "root divisibility")
            tests += 1
    return tests


if __name__ == "__main__":
    print("interpolation examples", interpolation(Random(8540)))
    print("synthetic rational roots", rational_root())
