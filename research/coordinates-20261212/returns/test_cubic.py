"""Small direct checks of CUBIC sections 1–3. Standard library only."""

from collections import defaultdict
from cmath import exp, pi
from fractions import Fraction
from math import log2


def word(v, m):
    g, C = 0, 0
    for j in range(m):
        if v >> j & 1:
            g += 1
            C = 3*C + 2**j
    return g, C


def physical(x, m):
    v = 0
    for j in range(m):
        v |= (x % 2) << j
        x = ((3*x+1) if x % 2 else x)//2
    return v, x


def moments():
    # Numerical grid comparison. No finite sampling of the circle integral
    # is used to prove an analytic estimate in CUBIC.
    t = 31/20
    tests = 0
    for m in range(9):
        M = 2**m
        by_grade = defaultdict(list)
        unit = [exp(2j*pi*k/M) for k in range(M)]
        for v in range(M):
            g, C = word(v, m)
            by_grade[g].append(C)
        for g, coeffs in by_grade.items():
            F = [sum(unit[(k*C) % M] for C in coeffs) for k in range(M)]
            mean = sum(abs(z)**3 for z in F) / M
            assert mean*t**(3*g) <= (1+1e-12)*(t**3+3*t)**m
            tests += 1
    return tests


def intervals():
    count = 0
    for L in range(1, 7):
        H = 2**L
        for lower in (1, H**4+3, 3**100+5):
            targets = defaultdict(set)
            for x in range(lower, lower+H**2):
                v1, x1 = physical(x, L)
                v2, y = physical(x1, L)
                v3, _ = physical(y, L)
                g1, c1 = word(v1, L)
                g2, c2 = word(v2, L)
                g3, c3 = word(v3, L)
                D = 3**(g1+g2)
                assert H**2*y == D*x + 3**g2*c1 + H*c2
                assert 0 <= Fraction(y, D)-Fraction(x, H**2) < 1
                W1 = pow(H**2, -1, 3**g1)*c1 % 3**g1
                W2 = pow(H, -1, D)*c2 % D
                R = -pow(3, -g3, H)*c3 % H
                assert R == y % H
                c = 3**g2*W1 + W2 - y
                assert c % D == 0
                assert (3**g2*W1+W2-R-c) % H == 0
                targets[g1+g2].add(c)
                count += 1
            assert max(map(len, targets.values())) <= 4
    return count


if __name__ == "__main__":
    t = Fraction(31, 20)
    assert (t**3+3*t)**349 < 2**1070
    assert t**688 > 2**435
    assert 3**306 < 2**485
    upper = (Fraction(1070, 349)-3*Fraction(306,485)*Fraction(435,688))/2
    assert upper < Fraction(93458, 100000)
    assert (log2(float(t**3+3*t))-3*log2(float(t))/log2(3))/2 < upper
    print(f"Checked {moments()} numerical cubic moments and {intervals()} exact input equations.")
