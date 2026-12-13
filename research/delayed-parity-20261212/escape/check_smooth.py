"""Finite checks for SMOOTH, TARGETS and LIBRARIES. No limiting claims."""

from fractions import Fraction as F
from itertools import product


def require(test, case):
    if not test:
        raise ArithmeticError(case)


def clocks():
    # SMOOTH (8), (11), (12) on a grid. Here no o(1) errors occur.
    tested = 0
    for rho, tau in product((F(i, 4) for i in range(5)), repeat=2):
        for delta in [F(1, 4), F(1, 2), F(3, 4)]:
            if tau > delta:
                continue
            for y in (4, 8, 12):
                for f in range(int(y * delta), y + 1):
                    for u in range(y + 1 - f):
                        r = y - f - u
                        for uj in range(u + 1):
                            for p in range(int(y - f + delta * y), y + 1):
                                for b in (rho * (1 - tau), rho * (1 - tau) + tau):
                                    t = F(5, 2)
                                    e = t - y
                                    beta = t - b * f - uj
                                    h = e + b * f + uj
                                    z3 = t - rho * y
                                    z2 = e + rho * y
                                    cost = (1 - delta + tau) * p
                                    case = rho, tau, delta, y, f, u, uj, p, b
                                    require(u + tau * f <= cost - r, case)
                                    require(beta - rho * cost <= z3, case)
                                    require(z3 <= beta - r + (1 - rho) * cost, case)
                                    require(h + r - (1 - rho) * cost <= z2, case)
                                    require(z2 <= h + rho * cost, case)
                                    tested += 1
    return tested


def blocks():
    tested = 0
    for initial in range(3, 1024, 2):
        x = initial
        s = 0
        for d in range(6):
            correction = F(x) - F(3**d * initial, 2**s)
            require(0 <= correction <= 3**d and s >= d, (initial, d))
            for b in (2, 3, 6, 10, 30):
                B = b
                while B <= b * initial:
                    C = b
                    while C <= b * x:
                        if d or B != C:
                            U = F(3**d * B, 2**s * C)
                            u, v = U.numerator, U.denominator
                            require(u != v, (initial, x, d, s, B, C))
                            # Check matching one-digit readings in (5).
                            w = initial * b // B % b
                            if w == x * b // C % b:
                                error = abs((u - v) * F(w, b)
                                            + u * (initial // B) - v * (x // C))
                                require(error <= F(u + v, b) + v * correction / C,
                                        (initial, x, d, s, B, C, w))
                                tested += 1
                        C *= b
                    B *= b
            x = 3 * x + 1
            while x % 2 == 0:
                s += 1
                x //= 2
    return tested


if __name__ == "__main__":
    print("weighted clocks", clocks())
    print("matching digit pairs", blocks())
