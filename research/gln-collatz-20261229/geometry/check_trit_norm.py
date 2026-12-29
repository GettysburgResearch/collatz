"""Exact grid and exponent certificate for ReverseGaps.md. Standard Python 3."""
from fractions import Fraction as F

K = 256
S = 2**24


def root_floor(x, q):
    lo, hi = 0, 1 << ((x.bit_length()+q-1)//q)
    while hi-lo > 1:
        mid = (hi+lo)//2
        if mid**q <= x:
            lo = mid
        else:
            hi = mid
    assert lo**q <= x < (lo+1)**q
    return lo


def check_grid():
    lower = [root_floor(i**10 * S**7, 7) for i in range(K+1)]
    upper = [1+root_floor(i**10 * S**3, 3) for i in range(2*K+1)]
    bound = F(10141, 10000)
    count = 0
    for i in range(K+1):
        for j in range(i+1):
            num = upper[K+i] + upper[K+j] + upper[i+j]
            den = lower[K] + lower[i] + lower[j]
            assert 3**4 * num**3 * S**4 * bound.denominator**10 <= (
                   2**10 * den**7 * bound.numerator**10)
            count += 1
    # K**(-10/7) < 1/2700 since 256**10 > 2700**7.
    assert K**10 > 2700**7
    assert bound * (1+F(2, 2700)) <= F(203, 200)
    print(count, "grid points certified. Rounded norm bound", F(203, 200))


def check_exponents():
    # Base-two log bounds verified by integer powers.
    g_lo = F(158496, 100000)
    c_hi = F(2149, 100000)
    assert 3**g_lo.denominator > 2**g_lo.numerator
    assert 203**c_hi.denominator < 2**c_hi.numerator * 200**c_hi.denominator
    ratio = (1+c_hi-F(2, 5)*(g_lo-1))/g_lo
    assert ratio < F(4969, 10000)
    # Lower entropy cost for conditional ambiguity or its posterior analogue.
    gap = (g_lo/2 - 1 - c_hi + F(2, 5)*(g_lo-1))*F(5, 7)
    assert gap > F(35, 10000)
    print("upper exponent below 0.4969, conditional entropy floor above 0.0035")


if __name__ == '__main__':
    check_grid()
    check_exponents()
