"""Exact finite tests of FILTER (1) before averaging over R, and (3)."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb


def check(ok):
    if not ok:
        raise AssertionError("filter disintegration control failed")


def evolve(x, n):
    q = 0
    for _ in range(n):
        b = x.numerator % 2
        q += b
        x = (3**b*x+b)/2
    return q, 2*(x.numerator % 2)-1


def offsets(n):
    for bits in product((0, 1), repeat=n):
        q = c = 0
        for j, b in enumerate(bits):
            c += b*3**q*2**(n-j-1)
            q += b
        yield q, c


def translated():
    words = [list(offsets(n)) for n in range(8)]
    cases = count = 0
    for n in range(1, 8):
        for k in range(1+min(n, 4)):
            d = 3**k
            for r, width in ((F(0), 3), (F(3, 7), 5), (F(1, 3), 2), (F(4), 1)):
                raw = Counter()
                for z in range(int(d*r)+1, int(d*(r+width))+1):
                    q, sign = evolve(F(z, d), n)
                    raw[z, q, sign] += 1
                    count += 1
                via = Counter()
                for j in range(n-k+1):
                    t = n-j
                    for q, offset in words[t]:
                        if q > k or (j and q != k):
                            continue
                        power = 3**(k-q)
                        base = (power*offset+d*r)/2**t
                        for y in range(int(base)+1, int(base+F(d*width, 2**t))+1):
                            if j and y % 2 == 0:
                                continue
                            extra, sign = evolve(F(y, power), j)
                            z = 2**t*y-power*offset
                            via[z, q+extra, sign] += 1
                check(via == raw)
                cases += 1
    return cases, count


def tri(n, q):
    return F(comb(n, q), 2**n) if 0 <= q <= n else F(0)


def weights():
    cases = 0
    for n in range(1, 18):
        for k in range(n+1):
            for r in range(k+1, n+1):
                # Stop at odd number k+1, then allow all later prefix bits.
                by_date = sum(tri(t, k)*tri(n-t-1, r-k-1)/2 for t in range(k, n))
                check(by_date == tri(n, r))
                cases += 1
                for j in range(n-r+1):
                    # Last forced odd step receives weight one, including
                    # the direct case in which it is also odd number k+1.
                    target = n-j-1
                    if r == k+1:
                        by_date = tri(target, k)
                    else:
                        by_date = sum(tri(t, k)*tri(target-t-1, r-k-2)/2
                                      for t in range(k, target))
                    check(by_date == tri(target, r-1))
                    cases += 1
    return cases


def duhamel():
    cases = 0
    for n in range(1, 8):
        for k in range(n+1):
            for width in (1, 2, 5, 9):
                def scale(j, r):
                    return F(3**r*width, 2**(n-j))

                def total(j, y, r):
                    if r == 0:
                        check(j == 0)
                        return F(int(y) % 2)/y
                    if r == 1:
                        return sum(evolve(F(x), j)[1] for x in range(1, int(y)+1, 2))/y
                    trit = sum(evolve(F(x), j)[1]
                               for x in range(2, int(y+F(1, 2))+1, 3))
                    all_x = sum(evolve(F(x), j)[1] for x in range(1, int(y)+1))
                    return (3*trit-all_x)/(2*y)

                left = sum(tri(n-j, k)*total(j, scale(j, k), 1)
                           for j in range(1, n-k+1))
                right = sum(tri(n, r)*total(0, scale(0, r), 0) +
                            sum(tri(n-j-1, r-1)*total(j, scale(j, r), 2)
                                for j in range(n-r+1)) for r in range(k+1, n+1))
                check(left == right)
                cases += 1
    return cases


if __name__ == "__main__":
    print(dict(translated=translated(), weights=weights(), duhamel=duhamel()))
