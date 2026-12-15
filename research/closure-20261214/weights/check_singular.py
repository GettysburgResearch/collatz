"""Exact finite identities from SINGULAR, with no distributional tests."""

from fractions import Fraction as F
from itertools import product


def v2(value):
    if value == 0:
        return float("inf")
    z = F(value)
    return ((z.numerator & -z.numerator).bit_length()
            - (z.denominator & -z.denominator).bit_length())


def power(base, exponent):
    return F(base) ** exponent


def data(w):
    q = 0
    d = 0
    for bit in w:
        d = 2*d + bit*3**q
        q += bit
    return q, d


def normalized(A, D, x, y):
    qx, dx = data(x)
    qy, dy = data(y)
    return (A*power(3, qy-qx)*power(2, len(x)-len(y)),
            (2**len(x)*D + A*power(2, len(x)-len(y))*dy-dx)/3**qx)


def matches(A, D):
    b = max(0, -v2(A), -v2(D))
    bp = b+v2(A)
    result = set()
    for x in product(range(2), repeat=b):
        for y in product(range(2), repeat=bp):
            a, d = normalized(A, D, x, y)
            assert v2(a) == 0 and v2(d) >= 0
            if (a, d) == (1, 0):
                result.add((x, y))
    return result


def source(w):
    q, d = data(w)
    modulus = 2**len(w)
    u = -d * pow(3, -q, modulus) % modulus
    z = u
    for bit in reversed(w):
        assert z % 2 == bit
        z = (3**bit*z + bit)//2
    return u


def test(n):
    words = list(product(range(2), repeat=n))
    origins = {w: source(w) for w in words}
    for A, D in [(F(1), F(0)), (F(3), F(-8, 7)),
                 (F(-5, 3), F(1, 9)), (F(1, 9), F(-1))]:
        for x in words:
            for y in words:
                a, d = normalized(A, D, x, y)
                assert v2(a) == 0
                assert v2(origins[x]-a*origins[y]-d) >= n
                if n:
                    e, h = x[-1], y[-1]
                    assert (v2(d) == 0) == (e != h)
                    aa, dd = normalized(A, D, x[:-1], y[:-1])
                    assert aa == a*power(3, e-h)
                    assert dd == (3**e*d + e-aa*h)/2


def check_scan():
    for x in product(range(2), repeat=3):
        for y in product(range(2), repeat=3):
            X = (0, 0, 0, 0, 0, 0, 0, 0)*2
            Y = x+y+(0,)*30
            exponent = 3
            previous = None
            for i in range(1, 10, 4):
                d = exponent + sum(Y[:i])-sum(X[:i])
                wi = power(3, d)/8
                j = i
                while wi*power(3, sum(Y[i:j])) > 2**(j-i):
                    j += 1
                lam = wi*power(3, sum(Y[i:j]))/2**(j-i)
                assert F(1, 2) <= lam <= 1
                assert lam == (power(3, exponent)/8 *
                               power(2, i-j) *
                               power(3, sum(Y[:j])-sum(X[:i])))
                assert previous is None or j > previous+2
                previous = j
                assert j <= len(Y)
                _, before = data(Y[i:j])
                _, after = data(Y[j:])
                _, total = data(Y[i:])
                assert wi*total/2**(len(Y)-i) == (
                    wi*before/2**(j-i) + lam*after/2**(len(Y)-j))


def main():
    check_scan()
    assert matches(F(1), F(0)) == {((), ())}
    assert matches(F(1, 2), F(0)) == {((0,), ())}
    assert matches(F(3, 2), F(1, 2)) == {((1,), ())}
    assert matches(F(2, 3), F(-1, 3)) == {((), (1,))}
    for A in [F(3), F(-1), F(1, 3), F(1, 5)]:
        assert not matches(A, F(0))
    for n in range(6):
        test(n)
    print("checked fixed-prefix maps, congruences, updates through length 5 and real scans")


if __name__ == "__main__":
    main()

