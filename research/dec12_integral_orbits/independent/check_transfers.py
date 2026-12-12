"""Rational checks of TRANSFERS (8)–(10) and finite piece decompositions."""
from itertools import combinations

from check_records import Q, a, alpha, I, log


def log2(x):
    return log(x) / a


def constants(rho, lam):
    d = (1+rho)/(1-rho)
    cap = 2-2*lam-log2(1-rho)
    bias = alpha*log2(d)
    return cap-bias, bias


def rates():
    lam, rho = Q(".85745"), Q(".18795")
    K, D = constants(rho, lam)
    r = Q(".218")
    h = 1-I(alpha)/a
    flat = lam*h + K/2
    elem = 1/(1+r)*h + constants(r, 1/(1+r))[0]/2
    assert flat.inside(".93413139", ".93413140")
    assert elem.inside(".93462395", ".93462396")
    assert (1/alpha/2).hi < Q(".8")

    def tangent(x):
        b = log2(x/(1-x))
        return -log2(1-x)-alpha*b, b

    l1, b1 = tangent(Q(".6490007"))
    l2, b2 = tangent(Q(".613362"))
    l3, b3 = tangent(Q(".646"))
    J = lam*(l1-l2)
    c0 = (lam*(l1+l2)+K)/2
    cj = lam*(l3-l2)
    cy = (K-J)/2 - lam*alpha*(b1-b2)
    cd = (K-J)/2 - lam*alpha*b1+D
    cz = (K+J)/2 - lam*alpha*b3+D
    for coeff in [cj, cy, cd, cz]:
        assert coeff.hi < 0
    final = c0+(1-lam+D-cd)*Q(1, 10**7)
    assert final.inside(".93497626", ".93497630")
    print("Verified critical and barrier bounds, including all four tangent signs.")


def piece(x, length):
    y = x
    d = q = 0
    for i in range(length):
        if y % 2:
            q += 1
            d = 3*d + 2**i
            y = (3*y+1)//2
        else:
            y //= 2
    return y, q, d


def inspect(x, length, cuts):
    y = x
    s = q = prefix = total = 0
    for t in cuts + (length,):
        y, r, d = piece(y, t-s)
        q += r
        n = 2**(length-s)
        v = -pow(3**q, -1, n)*d % n
        w = 3**q * v + d
        assert w % n == 0
        prefix += 2**s * v
        total = 3**r * total + w//n
        s = t
    assert (x-prefix) % 2**length == 0
    assert y == total + 3**q * ((x-prefix)//2**length)


def main():
    rates()
    count = 0
    for length in range(1, 9):
        for c in range(min(4, length)):
            for cuts in combinations(range(1, length), c):
                for x in range(1, 2**length + 1):
                    inspect(x+10**40, length, cuts)
                    count += 1
    print(f"Checked {count} translated piece decompositions.")


if __name__ == "__main__":
    main()
