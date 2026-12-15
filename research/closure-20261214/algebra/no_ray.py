"""Replay numerical inequalities and the uniform signed estimate in NO_RAY."""

from fractions import Fraction as F
from math import log

from twin import bridges, construct, dyadic_numerator


def constants():
    # H(.609) - .609 log 3 > log(1.1)/1000 > 1/11000.
    assert 10 * 1000**1000 > 11 * 609**609 * 391**391 * 3**609
    # The entropy correction costs at most log(2)*.391^149 < 1/11000.
    assert 2**149 > 11000
    assert 3**6309 < 2**10000 < 3**6310
    assert 8**10000 > 7**10000 * 3**1215
    k, lam, p = F(6310, 10000), F(1215, 10000), F(6085, 10000)
    assert lam * (1-k) / (k+lam) > F(59, 1000)
    assert lam * (1-k) / (1+lam) > F(39, 1000)
    assert F(49, 100) * (1-p) > 6 * (k-p)
    assert 5 * F(39, 1000) > k-F(49, 100)
    assert (k-p)/(1-p) < F(58, 1000)
    assert 1-k-8*(k-p)/p > F(7, 100)
    assert 14**7 > 5**7 * 2**10
    # (8/3)^(9-10/7) * 5^(1-9*kappa) < 1 by kappa > .6309.
    e = 53 * 10000
    assert 8**e < 3**e * 5**(7 * (9*6309 - 10000))
    kappa = log(2, 3)
    print("log of random extension factor",
          (9-10/7)*log(8/3)+(1-9*kappa)*log(5))


def normalized():
    routes = bridges()
    for K in (*range(4, 128), 256, 512):
        w, v = construct(K, routes)
        k, d, total = K, 1, 0
        q = w.count("1")
        for i, (e, b) in enumerate(zip(w, v)):
            k += int(b)-int(e)
            d *= 3**int(e)
            assert k >= 0 and d * 3**k >= 3**K
            if b == "0":
                total += F(1 << i, d * 3**k)
        assert total == F(dyadic_numerator(v, -1) + (1 << len(v)), 3**q)
    print("normalized identity on 126 pairs")


def signed():
    # For distinct magnitudes, prod(1-1/(3m)) >= prod(m/(m+1)).
    for b in range(-4000, 4001):
        if not b:
            continue
        x, h = b, 0
        for t in range(1, 101):
            h += x % 2
            x = (3*x+1)//2 if x % 2 else x//2
            if x == -1:
                break
            # |b| <= |s|(t+1) 2^(t-10h/7)
            assert abs(b)**7 * 2**(10*h) <= (abs(x)*(t+1))**7 * 2**(7*t)
    print("signed source bound through 100 steps from 8000 sources")


if __name__ == "__main__":
    constants()
    normalized()
    signed()

