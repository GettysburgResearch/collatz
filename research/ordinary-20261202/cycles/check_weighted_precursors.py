"""Exact single-coordinate dual weights and the two precursor frequency joins."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def logarithm(a, b=1):
    ratio = F(a, b)
    assert ratio >= 1
    y = (ratio - 1) / (ratio + 1)
    term = y
    total = F(0)
    for j in range(100):
        total += 2 * term / (2*j + 1)
        term *= y*y
    return total, total + 2 * term / (201 * (1-y*y))


def log2(a, b=1):
    low, high = logarithm(a, b)
    bottom, top = logarithm(2)
    return low/top, high/bottom


def dual_counts(alphabet):
    ans = Counter()
    for row in product(alphabet, repeat=5):
        x = tuple(sum(a[i] for a in row[:3]) - sum(a[i] for a in row[3:])
                  for i in range(len(row[0])))
        ans[x] += 1
    return ans


def main():
    binary = dual_counts([(0,), (1,)])
    triangle = dual_counts([(0,0), (1,0), (1,1)])
    assert [binary[x] for x in [(0,), (1,)]] == [10,10]
    assert [triangle[x] for x in [(0,0), (1,0), (1,1), (0,1)]] == [31,31,31,18]
    gamma_low, gamma_high = log2(3)
    r_lower, r_upper = log2(16,5)
    d_lower = 2*r_lower - log2(243,31)[1]
    cost_upper = 6*log2(31,18)[1]
    assert gamma_low > F("1.5849625007")
    assert r_upper < F("1.678072") and d_lower > F("0.385527")
    assert cost_upper < F("4.705628")
    assert abs(gamma_low - F(84,53)) < F(1,53**2)
    assert abs(gamma_high + F(1,2**100) - F(84,53)) < F(1,53**2)

    z0 = 2**27
    denominator_exponent = F("5.054324")
    for width, m, beta_low, beta_high, goal in [
        (F(301,100), 3073, F(".5897647"), F(".5897648"), 256),
        (F(3), 666, F(".5850254"), F(".5850255"), 192),
    ]:
        raw_low, raw_high = m*gamma_low, m*(gamma_high + F(1,2**100))
        assert raw_low//1 == raw_high//1
        assert beta_low < raw_low%1 <= raw_high%1 < beta_high
        margin = F(1,10**8)
        assert log2(width.numerator,2*width.denominator)[1] + 3*margin < beta_low
        assert F(1, 8)+beta_high < 1
        assert beta_high < 2*(2-gamma_high-F(1,2**100))
        eta = beta_low - 2 + F("1.5849625007")
        coefficient = F("1.678072")*beta_high - F("0.385527")*eta + F("4.705628")/goal
        horizon = F(z0+4)/F("1.5849625007")+2
        rhs = (18*27+3 + coefficient*horizon
               + (F("1.678072")+F("0.385527"))*500 + F("0.385527")*eta)
        lhs = 3*F(z0-1)/denominator_exponent
        assert lhs-rhs > 4000
        slope_gap = 3/denominator_exponent - coefficient/F("1.5849625007") - F(18,2**26)
        assert slope_gap > F(1,25000)
        print(f"Odd width {width}, frequency > 1/{goal},"
              f" finite margin > {int(lhs-rhs)} bits, slope gap > 1/25000")


if __name__ == "__main__":
    main()
