"""Exact certificate for the centered mod-64 test. No floating point."""
from fractions import Fraction as F


def check(value):
    if not value:
        raise AssertionError()


def count(n, threshold):
    p, q = threshold.numerator, threshold.denominator
    paths = {0: 1}
    for t in range(1, n+1):
        paths = {a: paths.get(a, 0)+paths.get(a-1, 0)
                 for a in range(t+1) if q*2**t >= p*3**a}
    return sum(paths.values())


def certify(n):
    endpoints = {F(2**t, 3**a) for t in range(1, n+1)
                 for a in range(t+1) if 3**a < 2**t <= 2*3**a}
    check(F(2) in endpoints)
    value, point = max((r*count(n, r)/2**(n+1), r) for r in endpoints)
    return len(endpoints), value, point


def verify_small():
    worst = 0
    for start in range(1, 128):
        v = start
        for t in range(100):
            if v == 1:
                break
            if v % 2:
                v = 3*v+1
            v //= 2
        check(v == 1)
        worst = max(worst, t)
    return worst


def test_values():
    f = [None, 23, 0, -25, -49, -73, -97]
    total = 0
    for x in range(1, 64, 2):
        z = 3*x+1
        a = min(6, (z & -z).bit_length()-1)
        check(f[a] >= 23-24*(a-1))
        total += f[a]
    check(total == 0 and f[2] == 0)
    check(3**200 < 2**317)
    check(385**100 < 2**159 * 128**100)
    margin = F(23, 2)-F(24*2*21*59, 125*100)/F(83, 200)
    check(margin > F(1, 32))
    return margin


if __name__ == "__main__":
    cases, value, point = certify(64)
    check((cases, value, point) == (
        41, F(1161563857911136847, 6917529027641081856), F(4, 3)))
    check(value < F(21, 125))
    print("Threshold count, maximum and attaining endpoint", cases, value, point)
    print("Largest first arrival through 127 on shortcut clock", verify_small())
    print("Lower comparison constant", test_values())
