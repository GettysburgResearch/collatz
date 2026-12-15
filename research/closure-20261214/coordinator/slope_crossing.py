"""Finite gap inversions, weights and sign tests in SLOPES."""
from fractions import Fraction as F
from itertools import product


def inverse(y, gaps):
    for a in gaps:
        y, r = divmod(2**a*y-1, 3)
        if r:
            return
        assert y > 0 and y % 2
    return y


def forward(x, g):
    bits = []
    prod = F(1)
    for _ in range(g):
        prod *= F(3*x+1, 3*x)
        b = 3*x+1
        a = (b & -b).bit_length()-1
        x = b >> a
        bits.append(a)
    return x, tuple(reversed(bits)), prod


def value(gaps, z=F(0)):
    for a in reversed(gaps):
        z = (3*z+1)/2**a
    return z


def check():
    count = 0
    ntests = over = 0
    for g in range(1, 6):
        for gaps in product(range(1, 5), repeat=g):
            length = sum(gaps)
            b = value(gaps)
            for y in range(1, 91, 2):
                x = inverse(y, gaps)
                r = (y-b)*2**length/3**g
                assert (r.denominator == 1) == (x is not None)
                if x is None:
                    continue
                assert r == x and b < y
                target, reverse, factors = forward(x, g)
                assert (target, reverse) == (y, gaps)
                h = F(9, 16)**g*x*factors
                assert h == F(3, 16)**g*y*2**length
                assert F(16, 3)**g/y/2**length == 1/h
                assert F(9, 16)**g*x <= h <= F(3, 4)**g*x
                count += 1
                for tail in [(1,)*9, (2, 3, 4, 5), (2, 1, 1, 1, 1)]:
                    assert (value(gaps+tail) > y) == (value(tail) > x)
                    ntests += 1
                    over += int(value(tail) > x)
    assert 0 < over < ntests
    print("legal gaps, sign comparisons, above", count, ntests, over)


if __name__ == "__main__":
    check()

