"""Exact finite checks of Window, Spectrum and Nominal. Standard library only."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb


def iterate(x, t):
    d = 0
    for _ in range(t):
        p = x % 2
        d += p
        x = (3**p * x + p) // 2
    return x, d


@lru_cache(None)
def mark(x, b, parity):
    """First-hit mark with twist 0 or 1/2 on the finite cases here."""
    x0 = x
    sign = 1
    for _ in range(2000):
        if x == b:
            return sign
        if x == 1:
            return 0
        sign *= (-1)**(parity * (x % 2))
        x, _ = iterate(x, 1)
    raise ValueError(x0)


def window(k, b, target, parity):
    """Multiply the integral in (W4) by six and use thirds in x."""
    D = 2**(k + 1)
    assert D*b > target
    weight = (-1)**parity
    g = lambda n: mark(n, target, parity)
    total = sum(2*g(i//3) - g(i//6) - weight*g(i//2)
                for i in range(3*D*b, 3*D*(b+1)))
    lo, hi = 3*D*b//2, 3*D*(b+1)//2
    signed = sum((3*(i % 3 == 2)-1)*g(i) for i in range(lo, hi))
    assert total == 2*weight*signed


def chart(h, k):
    """Average the grade mismatch after chart activation and test (S5)."""
    cells = 3**k * 2**abs(h)
    gap = 0
    for i in range(cells):
        w = Fraction(2*i + 1, 2*cells)
        a = max(0, -h)
        scale = 2**(a+h) * 3**k
        first = int(2**a*w)
        second = int(scale*w)
        y, d = iterate(first, a)
        z, e = iterate(second, a+h)
        m = 17
        assert iterate(2**a*m+first, a) == (3**d*m+y, d)
        assert iterate(scale*m+second, a+h) == (3**(k+e)*m+z, e)
        gap += abs(k+e-d)
        if h >= 0:
            assert z < 3**(k+e)
        else:
            disp = 3**min(k,d)*abs(Fraction(y, 3**d)-Fraction(z, 3**k))
            J = y - Fraction(first*3**d, 2**a)
            assert disp <= 1+Fraction(3**d, 2**a)+J
    if h >= 0:
        assert Fraction(gap, cells) == k+Fraction(h, 2)
    else:
        assert Fraction(gap, cells) == Fraction(
            sum(abs(k-d)*comb(-h,d) for d in range(1-h)), 2**(-h))
    return cells


def binomial_mass(k, end):
    """Test (S6) with an exact tail by restarting the Pascal recursion."""
    part = Fraction(0)
    for l in range(end):
        part += Fraction(sum(abs(k-s)*comb(l,s) for s in range(l+1)), 2**l)
        part -= abs(k-Fraction(l,2))
    # From count s<k at l=end, the expected number of future dates
    # spent at each of s,...,k-1 is 2, including l=end.
    assert end >= 2*k
    tail = Fraction(sum(2*(k-s)*(k-s+1)*comb(end,s) for s in range(k)), 2**end)
    assert part + tail == k


def difference(f, h, k):
    """The operator L in Spectrum §3."""
    shifts = [(0,0,2), (-1,0,-1), (-1,1,-1)]
    return sum(Fraction(c*d,4)*f(h+s-r, k+v-u)
               for (r,u,c), (s,v,d) in product(shifts, repeat=2))


def tangent(k):
    """Check the second-order term and cancellation on the absolute value."""
    f = lambda h,j: abs(h+2*j)
    assert sum(difference(f,h,k) for h in range(-2*k-4,-2*k+5)) == 0
    g = lambda h,j: (h+2*j)**2 + 7*(h+2*j)*j + 5*j*j
    assert -difference(g,3,k) == Fraction(5,2)


def nominal(r, b, target):
    """Check complete blocks with auxiliary density 1_[0,2)/2, k=0.

    This is only the algebra in (N4) and the block identity in §3,
    using a surrogate density with exactly two-periodic sum 1/2.
    """
    D = 2**r
    s0 = D*b
    assert s0 > target
    g = lambda x: mark(x, target, 0)
    total = 0
    for s in range(s0,s0+D):
        y = s+1+(s % 2)
        interp = g(y) - g(s) + g(s//2)
        assert interp-g(s) == (g(y)-g(s)) + (g(s//2)-g(s))
        total += interp-g(s)
    # Odd offsets 1 and D+1 have half the auxiliary density mass.
    assert total == g(s0+D+1) - g(s0+1)


def main():
    for args in product(range(1,7), [32,127,312], [1,5,7,11], [0,1]):
        window(*args)
    cells = sum(chart(h,k) for h,k in product(range(-6,7),range(5)))
    for k in range(1,40):
        binomial_mass(k,2*k+19)
        tangent(k)
        tangent(-k)
    for args in product(range(1,8), [32,127,312], [1,5,7,11]):
        nominal(*args)
    print(f"144 signed windows, {cells} chart cells, 39 binomial masses, "
          "78 tangent tests, 84 auxiliary block sums passed")


if __name__ == "__main__":
    main()
