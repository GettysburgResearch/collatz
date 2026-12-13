"""Integer and rational certificate for the finite estimates in PEAK.md.

The long row computation uses upper bounds rounded towards +infinity.
The four small rows, including the b_3/f_3 comparison, are exact.
"""

from array import array
from fractions import Fraction

SCALE = 1 << 32
TABLE = 13
CUTOFF = 64


def require(condition):
    if not condition:
        raise AssertionError


def exact_rows():
    """Compute the first four f rows by geometric summation."""
    previous = [Fraction(1)]
    for j in range(1, 5):
        period = 2 * 3**(j - 1)
        values = []
        for y in range(3**j):
            val = 0
            for gap in range(1, period + 1):
                x, rem = divmod((y << gap) - 1, 3)
                if not rem:
                    val += previous[x % len(previous)] * (1 << (period + 1 - gap))
            values.append(Fraction(val, (1 << period) - 1))
        require(sum(values) == 2**j)
        if j <= 3:
            increments = [Fraction(3, 2)*v - previous[y % len(previous)]
                          for y, v in enumerate(values)]
            require(max(values) == values[-1])
            require(max(increments) == increments[-1])
        else:
            ratios = []
            for y, val in enumerate(values):
                base = previous[y % len(previous)]
                if base:
                    ratios.append(Fraction(3, 2)*val / base - 1)
                else:
                    require(not val)
            require(max(ratios) < Fraction(107, 200))
            print("max b_3/f_3 on f_3 > 0", max(ratios))
        previous = values


def upper_rows():
    """Upper bounds for f_j, in units of 1/SCALE, on 0 <= y < 3**j."""
    previous = array("Q", [SCALE])
    for j in range(1, TABLE + 1):
        modulus = 3**j
        inverse = pow(4, -1, modulus)
        values = array("Q", [0]) * modulus
        # f_j <= 2**j everywhere. Before assigning the final cycle of
        # values take 40 steps to reduce the effect of this initial bound.
        val = SCALE << j
        y = (-pow(4, 40, modulus)) % modulus
        for i in range(40 + modulus // 3):
            y = y * inverse % modulus
            x = (2*y - 1) // 3
            val = previous[x % len(previous)] + (val + 3) // 4
            if i >= 40:
                values[y] = val
                half = (y + (y % 2) * modulus) // 2
                values[half] = (val + 1) // 2
        require(y == modulus - 1)
        previous = values
    return previous


def top_entry(previous, j, y):
    """For TABLE < j <= 16 use a finite sum and bound the discarded gaps."""
    if j == TABLE:
        return previous[y % len(previous)]
    require(TABLE < j <= 16)
    numer = 0
    for gap in range(1, CUTOFF + 1):
        x, rem = divmod((y << gap) - 1, 3)
        if not rem:
            numer += top_entry(previous, j-1, x) << (CUTOFF - gap)
    denom = 1 << (CUTOFF - 1)
    # Tail in scaled units <= SCALE * 2**(j-1) / denom <= 1.
    require((SCALE << (j-1)) <= denom)
    return (numer + denom - 1) // denom + 1


def tail_arithmetic():
    c = Fraction(1)
    for i in range(1, 18):
        c *= Fraction(2*(6*i+3), 3*(6*i+2))
    require(c <= Fraction(1, 600))
    require(Fraction(2*(6*18+3), 3*(6*18+2)) <= Fraction(17, 25))
    q = Fraction(128, 189)
    odds = (Fraction(147, 10) + Fraction(41, 20)*Fraction(17, 8)) / 600
    total = Fraction(1463, 1000) + odds + q**17/(1-q)
    require(total < Fraction(3, 2))
    print("upper bound for F_infinity", total)


if __name__ == "__main__":
    exact_rows()
    upper = top_entry(upper_rows(), 16, -1)
    print("upper bound for F_16", Fraction(upper, SCALE))
    require(1000*upper < 1463*SCALE)
    tail_arithmetic()
