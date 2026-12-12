"""Integer checks for HalfEntropy.md. No asymptotic ST claim is tested."""
from fractions import Fraction as F
from itertools import product
from math import gcd


def require(ok):
    if not ok:
        raise AssertionError("half-shift check failed")


def margin():
    lo, hi = F(1054, 665), F(485, 306)
    require(2**1054 < 3**665 and 3**306 < 2**485)
    require(9**100 < (8**100 << 17))
    require(29**10000 < (27**10000 << 1031))
    charge1 = 2*hi - 3 + (2-lo)*hi
    charge2 = (2*hi-3)*F(17, 100) + (2-lo)*F(1031, 10000)
    width = 8*F(251, 1000)
    gap = 2*lo-(F(7, 4)+width)*charge1-width*charge2/4
    require(gap > F(23, 1000))
    require(gap/5 > F(1, 250))
    require(gap/(F(7, 4)+width) > F(6, 1000))
    return gap


def place_checks():
    count = 0
    for d in (2, 3, 4):
        for n in range(1, 81):
            for k in range(1, n):
                t = n-k
                for length in range(1, t+1):
                    exp2 = 2*n+(d-2)*length
                    exp3 = 2*n+(d-2)*(n-t)
                    target = d*n+2*(length+k)
                    require(exp2+exp3-target == (4-d)*(t-length) >= 0)
                    count += 1
    return count


def angle_checks():
    count = 0
    for p in range(3, 85):
        for e in range(1, p):
            if gcd(e, p) != 1:
                continue
            for lag in range(p):
                h = lag*e % p
                u = (2*lag + p//2) % p - p//2
                w, rem = divmod(2*h-u*e, p)
                require(rem == 0)
                if u % 2 == w % 2 == 0:
                    require((lag-u//2) % p == 0)
                for r in (0, p//2, p-1):
                    a = (r+h)//p
                    b = 1+(r+e)//p
                    c = ((r+e) % p + h)//p
                    d = 1+((r+h) % p + e)//p
                    require(b+c == d+a)
                count += 1
    return count


def difference_checks():
    count = 0
    for letters in (((1,), (2,)), ((1, 1), (1, 2), (2, 2))):
        a = len(letters)
        all_diff = {}
        for x, y in product(letters, repeat=2):
            d = tuple(u-v for u, v in zip(x, y))
            if x != y:
                require(d not in all_diff)
                all_diff[d] = x, y
        require(len(all_diff) == a*(a-1))
        total = 1 + F(a*(a-1), a**4)
        require(total == (F(9, 8) if a == 2 else F(29, 27)))
    for m in (1, 2):
        for x in range(-80, 81):
            for d in (-1, 0, 1):
                z = 3*x + m*d
                possible = [(z-m*f, f) for f in (-1, 0, 1) if (z-m*f) % 3 == 0]
                require(possible == [(3*x, d)])
                count += 1
    return count


if __name__ == "__main__":
    print("certified entropy margin", margin())
    print("place exponents", place_checks())
    print("rank and winding cases", angle_checks())
    print("backward cases", difference_checks())
