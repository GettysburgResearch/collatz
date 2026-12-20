"""Exact rational upper bounds for CLOCKS.md. Run without -O."""
from fractions import Fraction
from math import comb


def octave_sum(cutoff=71, stop=512, reserve=4):
    """Bound the sum of the positive parts using upward rounding."""
    scale = 10**24
    bill = 0
    for k in range(cutoff-reserve, stop):
        for q in range(1, k+1):
            # U = (3^q + 2^-reserve ((3/2)^q-1))/2^k.
            den = 1 << (q+reserve+k)
            num = (3**q << (q+reserve)) + 3**q - (1 << q)
            if 6*num > den:
                a = comb(k-1, q-1) * (6*num-den)
                b = 6*num << k
                bill += (a*scale+b-1)//b
    # If the tail summand is positive, then q>3k/5.  Hoeffding
    # and exp(-1/50)<50/51 give the following elementary tail.
    assert 27**stop * 8**5 < 32**stop
    tail = 51*Fraction(50, 51)**stop
    width = 1 << reserve
    # Max over which of the three residue classes is unavailable.
    factor = max(sum((Fraction(1, width+j) for j in range(width)
                      if j%3 != a), Fraction(0)) for a in range(3))
    return factor*(Fraction(bill, scale)+tail)/2 + Fraction(1, 2 << cutoff)


if __name__ == "__main__":
    assert __debug__
    upper = octave_sum()
    assert upper < Fraction(11, 100)
    assert Fraction(11, 100) < Fraction(1,8) - Fraction(1, 2*8**2)
    print("Natural-log correction less than", str((upper*10**9).__ceil__()), "/ 10^9")
