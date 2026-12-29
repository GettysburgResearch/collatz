"""Finite checks of Mixed and Offsets. No estimates inferred from samples."""
from collections import Counter
from functools import cache
from math import gcd, lcm


def check(test):
    if not test:
        raise AssertionError('unexpected arithmetic')


@cache
def order(r):
    a = 1 % r
    for i in range(1, r+1):
        a = 2*a % r
        if a == 1 % r:
            return i
    raise ValueError('odd modulus required')


@cache
def divisors(n):
    return [i for i in range(1, n+1) if n % i == 0]


def split(q):
    u = 1
    while True:
        d = lcm(2, order(u))
        check(d**5 <= 32*u**3)
        for l in divisors(q//u)[1:]:
            if (lcm(2, order(u*l))//d)**5 <= l**3:
                u *= l
                break
        else:
            return u, q//u, d


def val3(x):
    check(x > 0)
    v = 0
    while x % 3 == 0:
        x //= 3
        v += 1
    return v


def run():
    counts = Counter()
    for q in range(1, 1800, 2):
        if q % 3 == 0:
            continue
        u, v, d = split(q)
        t = val3(d)+1
        w = u*3**t
        check(order(w) == d and val3(2**d-1) == t)
        for l in divisors(v):
            pl = lcm(2, order(u*l))//d
            check(l == 1 or pl**5 > l**3)
            cop = l
            while gcd(cop, u) > 1:
                cop //= gcd(cop, u)
            shared = l//cop
            base = lcm(2, order(u*cop))//d
            check(pl == lcm(shared, base))
            for a in (1, 3, 9, 27):
                r = a*l
                if r == 1:
                    continue
                p = lcm(a, pl)
                # Relative period, reduced phases and uniform offset mass.
                check(order(w*r) == d*p)
                check(order(r)*w >= d*p)
                step = pow(2, d, w*r)
                z = 1
                f = []
                for _ in range(p):
                    check((z-1) % w == 0)
                    f.append((z-1)//w)
                    z = z*step % (w*r)
                check(z == 1 and len(set(f)) == p)
                counts['periods'] += 1
                if shared > 1:
                    counts['shared'] += 1
                if base % (a*shared):
                    b = a*shared
                    prime = divisors(b//gcd(b, base))[1]
                    stride = p//prime
                    for i in range(stride):
                        check(len({x % (r//prime) for x in f[i::stride]}) == 1)
                    counts['vanishing'] += 1
                elif a > 1:
                    # Shift with 3-order a preserving a prime of cop.
                    h = next(b for b in divisors(cop)[1:] if len(divisors(b)) == 2
                             and (order(b)//gcd(order(b), d)) % a == 0)
                    for i in (1, 2):
                        jump = i*a//3
                        j = r//gcd(r, pow(2, d*jump, r)-1)
                        check(j % h == 0 and j % 3 != 0)
                    counts['overlap'] += 1
                for length in (1, 5, 24, 58):
                    # Counting repeated frequencies is the only inequality
                    # needed on top of exact orthogonality in Offsets (3).
                    m = order(r)
                    check(((d*length+m-1)//m)*p <= p+length*w)
                    counts['intervals'] += 1
    for b in range(41, 2049):
        t = b//4
        r, w = (9*b+31)//32, b//256
        if w:
            check(r >= t+3*w and b-2*(r-3*w) <= 2*r-w)
            check(2*r-w-t >= r-2*w)
            counts['level bounds'] += 1
    print(dict(counts))


if __name__ == '__main__':
    run()
