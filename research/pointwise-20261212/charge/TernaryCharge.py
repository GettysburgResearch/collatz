"""Exact rational summation for TernaryCharge.cpp. Read the table on stdin."""
import sys
from fractions import Fraction as Q


def ceil(a, b):
    return (a + b - 1) // b


def coefficient(V, M, m):
    """An upper bound for the integral coefficient of binary digit m."""
    X = 1 << max(0, V - m)
    Y = M * (1 << max(0, m - V))
    if X > Y * (1 << 18):
        return Q(Y, X)
    if Y > X * (1 << 20):
        X, Y = 0, 1
    n = 1024
    U = 1 << 45
    s = sum(ceil(U * Y * Y, (X + (2*j+1)*Y) * (X + (2*j+2)*Y))
            for j in range(n + 1))
    return Q(s, U) + Q(Y, 2 * (X + (2*n+1)*Y))


def show(x):
    return f"{ceil(x.numerator * 10**12, x.denominator) / 10**12:.12f}"


def main():
    if not __debug__:
        raise ValueError("Run this check without -O")
    d, M, h, L, A, S, count, B = map(int, sys.stdin.readline().split())
    assert (d, M, h, L, A, S, count, B) == (
        8, 3**8, 512, 800, 2**31-1, 2**20, 35308, 158097408)
    t = [0]
    for m in range(1, L+1):
        z, a = map(int, sys.stdin.readline().split())
        assert z == m and 0 < a < 2**128
        if m > 1:
            assert a <= t[-1]
        t.append(a)
    assert sys.stdin.read().strip() == ""
    assert t[1] == 8094456165847887360
    assert (Q(27, 10) / Q(31, 16))**100 < Q(17, 10)**63
    for V, target in [(64, 20989), (71, 15126), (73, 13791)]:
        F = 2**V
        K = 1 + Q(B, S)
        eta = Q(1, 2**36)
        assert L * K / (3*F) < eta < Q(1, S)
        main_term = sum(coefficient(V, M, m) * t[m] / (6 * M * S * A)
                        for m in range(1, L+1))
        error = (eta * L / 2 + (2*M + L + 2) * K / F
                 + 130 * K * Q(31, 32)**L)
        upper = (main_term + error) / 3
        print("floor", V, "main/3", show(main_term/3),
              "error/3", show(error/3), "total", show(upper))
        assert upper < Q(target, 10**6)


if __name__ == "__main__":
    main()
