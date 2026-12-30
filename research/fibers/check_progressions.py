"""Finite exact checks for Progressions. No asymptotic onset asserted."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement as tuples


def powers(a, d, p):
    return sum(pow(a, j, p)*(d*p)**(j-1) for j in range(1, d+1))


def sublists():
    checked = 0
    for p in (5, 7, 11, 17, 23):
        for d in range(1, 5):
            assert d < p
            for step in (1, 9, 19):
                seq = [step*powers(a, d, p) for a in range(p)]
                assert seq[0] == 0 and max(seq) < step*(d*p)**d
                sums = Counter(sum(z) for z in tuples(seq, d))
                assert max(sums.values()) == 1
                checked += len(sums)
    print("distinct padded sums", checked)


def odd_window(start, length):
    x = start
    gaps = 0
    correction = Q(1)
    for i in range(length):
        level = x.bit_length()-1
        b = gaps+level-(start.bit_length()-1)
        y = Q(x, 2**level)
        assert y == (start*Q(2)**(1-start.bit_length()))*3**i*Q(2)**(-b)*correction
        yield (x, y, b, gaps, correction)
        correction *= Q(3*x+1, 3*x)
        x = 3*x+1
        g = (x & -x).bit_length()-1
        assert g > 0
        gaps += g
        x >>= g


def observations():
    checks = 0
    for start in (1, 7, 27, 871, 2**100+707, 2**300-1):
        seq = list(odd_window(start, 28))
        for degree in (1, 2, 3):
            first = {}
            for word in tuples(range(len(seq)), degree):
                j = sum(word)
                b = sum(seq[i][2] for i in word)
                g = sum(seq[i][3] for i in word)

                y = x = corr = Q(1)
                for i in word:
                    y *= seq[i][1]
                    x *= seq[i][0]
                    corr *= seq[i][4]
                approx_y = seq[0][1]**degree*3**j*Q(2)**(-b)
                approx_x = start**degree*3**j*Q(2)**(-g)
                assert y == approx_y*corr and x == approx_x*corr
                b0, g0, y0, x0, c0 = first.setdefault(j, (b, g, y, x, corr))
                assert y0*corr == Q(2)**(b-b0)*y*c0
                assert x0*corr == Q(2)**(g-g0)*x*c0
                if start.bit_length() >= 100:
                    assert abs(b-b0) <= 2*degree
                checks += 1
    print("mantissa and raw monomial checks", checks)


if __name__ == "__main__":
    sublists()
    observations()
