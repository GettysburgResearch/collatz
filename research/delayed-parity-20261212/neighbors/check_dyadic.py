"""Exact finite controls for DYADIC, QUARTERS and PARTITIONS.

Only the listed finite identities are tested, independent of the asymptotics.
"""
from fractions import Fraction
from math import comb
from itertools import combinations


def check(condition):
    if not condition:
        raise AssertionError("identity failed")


def forward(value, steps):
    count = 0
    for _ in range(steps):
        bit = value % 2
        value = ((1 + 2 * bit) * value + bit) // 2
        count += bit
    return value, count


def sign(value, steps):
    return 2 * (forward(value, steps)[0] % 2) - 1


def shift(l, m, s, x):
    y, q = forward(x, s)
    return sign(y + 3**q * m, l)


def dyadic():
    tested = 0
    for l in range(7):
        for m in range(-9, 10, 2):
            for s in range(1, 9):
                for x in range(-36, 37):
                    check(shift(l, m, s, x) == sign(x + (m << s), s + l))
                    if x % 2:
                        check(shift(l, m, s, x) ==
                              shift(l, 3*m, s-1, (3*x+1)//2))
                    else:
                        check(shift(l, m, s, x) == shift(l, m, s-1, x//2))
                    tested += 1
    return tested


def orbit_sums():
    tested = 0
    for l in range(11):
        size = 1 << (l + 1)
        signs = [sign(x, l) for x in range(size)]
        powers = {pow(3, i, size) for i in range(size)}
        if l >= 3:
            check(powers == {x for x in range(size) if x % 8 in (1, 3)})
        for m in range(1, size, 2):
            total = sum(signs[(y + m*r) % size] for y in (1, 2) for r in powers)
            expected = 0 if l != 2 else (-1 if m < 4 else 1)
            check(total == expected * len(powers))
            tested += 1
    return tested


def quarters():
    tested = 0
    for x in range(-1024, 1024):
        bits = [forward(x, j)[0] % 2 for j in range(3)]
        twice = sign(x+1, 2) + sign(x+3, 2)
        check(twice == -2 * bits[1]*(2*bits[0]-1)*(2*bits[2]-1))
        check(twice + 2*bits[1] == 4*int(bits[1] and bits[0] != bits[2]))
        tested += 1
    # (1+sqrt(3))*(sqrt(2)-1) > 9/8 via strict rational lower bounds
    a, b = Fraction(1732, 1000), Fraction(1414, 1000)
    check(a*a < 3 and b*b < 2 and (1+a)*(b-1) > Fraction(9, 8))
    check(10**9 < 2**16 * 3**9)
    return tested


def vandermonde(values):
    result = 1
    for x, y in combinations(values, 2):
        result *= y-x
    return result


def independent_identities():
    # Signed Vandermonde is preserved by the independent centered increments.
    tested = 0
    for size in range(2, 6):
        for a in combinations(range(9), size):
            v = sum(vandermonde([x + ((i >> j) & 1) for j, x in enumerate(a)])
                    for i in range(1 << size))
            check(v == (1 << size) * vandermonde(a))
            tested += 1

    def coeff(n, k):
        return comb(n, k) if 0 <= k <= n else 0
    # Unit-gap killed kernel, with masses multiplied by 4**(n+1)*(n+1).
    for n in range(31):
        for i, j in combinations(range(n+2), 2):
            det = coeff(n, i)*coeff(n, j-1) - coeff(n, j)*coeff(n, i-1)
            check((n+1)*det == (j-i)*comb(n+1, i)*comb(n+1, j))
            tested += 1
    return tested


if __name__ == "__main__":
    print("Prefix translations and predecessor tests", dyadic())
    print("Full cycle averages", orbit_sums())
    print("Quarter-point identities", quarters())
    print("Independent count identities", independent_identities())
