"""Finite small-orbit input and exact constant checks for Five.md."""

from array import array
from fractions import Fraction


M = 2**22
A = 240


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def small_orbits():
    # For m >= 2, reach a smaller positive integer and use its exact
    # odd-input count. A loop cap makes a failed verification explicit.
    counts = array('H', [0]) * (M + 1)
    for m in range(2, M + 1):
        x, odd = m, 0
        for _ in range(1000):
            if x < m:
                break
            if x % 2:
                x = 3 * x + 1
                odd += 1
            x //= 2
        require(1 <= x < m, f'no shorter continuation for {m}')
        counts[m] = counts[x] + odd
    peak = max(counts)
    require(peak == 222, f'unexpected maximum {peak}')
    require(3**(A - peak) > 2 * M + 1, 'insufficient ternary precision')
    print(f'Checked 1..{M}, maximum odd count {peak} first at {counts.index(peak)}')


def constants():
    small = []
    for m in range(1, 23):
        power = 1
        while (2 * m + 1) % (3 * power) == 0:
            power *= 3
        if 81 * power > 8 * m**2:
            small.append(m)
    require(small == [1, 2, 3, 4, 13], 'small marker list')
    require(3**14 <= 2 * M + 1 < 3**15, 'ternary cutoff')
    # rho = cbrt(3)/(cbrt(16)-1)
    require(1443**3 > 3 * 1000**3 and 2519**3 < 16 * 1000**3,
            'cube-root enclosures')
    require(20 * 1443 < 19 * 1519, 'rho upper bound')
    # log M = 22 log 2 < 16, since log 2 < 7/10.
    bound = Fraction(31 * 27 + 660 * 18, M)
    require(bound < Fraction(1, 320), 'tail bound')
    require(3 * 9**8 < 8**9, 'repayment inequality')
    print(f'Uniform main-term upper bound {bound} < 1/320')


if __name__ == '__main__':
    constants()
    small_orbits()
