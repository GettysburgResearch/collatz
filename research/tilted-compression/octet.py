"""Exact Z/8 arithmetic and moment margins for Octet.md. Python 3.9+."""
from fractions import Fraction as Q
from itertools import product
from math import comb

from check import ln, ratio, upper_cross


PS = tuple(map(Q, (".6165", ".6245", ".628")))
COST = Q(".00006")
D = 2 * PS[0] - 1
A, B, E = map(Q, (".027048", ".046331", ".065367"))


def spectrum():
    mu = [Q(0)] * 8
    for bits in product(range(2), repeat=3):
        s = j = 0
        w = Q(1)
        for t, (p, bit) in enumerate(zip(PS, bits)):
            if bit:
                j += 1
                s += (1 << t) * pow(3, -j, 8)
            w *= p if bit else 1-p
        mu[s % 8] += w
    assert sum(mu) == 1
    rt = Q(".70710678"), Q(".70710679")
    assert rt[0]**2 < Q(1, 2) < rt[1]**2

    def power(k, r):
        cos = (1, r, 0, -r, -1, -r, 0, r)
        return sum(x*y*cos[(k*(i-j)) % 8]
                   for i, x in enumerate(mu) for j, y in enumerate(mu))

    for k, cap in enumerate((A, E, B), 1):
        assert 2*max(power(k, r) for r in rt) < cap
    assert power(4, rt[0]) == D**2


def moment():
    cap = Q("1.00083")
    assert 1 + 20*COST*ln(2)[0] > cap
    diff = [cap*comb(10, j) - comb(20, 2*j)*D**(2*j)
            for j in range(11)]
    assert diff[0] > 0 and min(diff[2:]) > 0
    assert 4*diff[0]*diff[2] > diff[1]**2

    for j in range(1, 11):
        assert comb(20, 2*j)*(1 + D*D)**(10-j)*E**j < 2*comb(10, j)
    m = (1 + D*D + E)**9
    x = 4 - 19*(m+1)*A
    y = 4 - 19*(m+1)*B
    det = x*y - 19**2*(m-1)**2*A*B
    assert x > 0 and y > 0 and det > 0
    print("matrix determinant", float(det))
    for j in range(2, 11):
        h = (1 + D*D + E)**(10-j) + Q(1, 2)**(j-1)
        assert comb(20, 2*j)*h*(A+B)**j < 4*comb(10, j)


def saving():
    eps = Q(".0000001")
    rho = Q(20, 11)
    d = sum(ratio(p/(1-p), 3)[0] for p in PS)/3
    cross = (sum(upper_cross(p, 0) for p in PS) + COST)/3
    assert d*(1-rho/120) > Q(9, 20)
    g = rho*(1-cross) - 2*eps
    assert g > Q(".09047")
    print("slope", float(d), "cross", float(cross), "saving", float(g))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enforce all checks.")
    spectrum()
    moment()
    saving()
