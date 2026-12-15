"""Exact checks for the signed correction and common affine probes in PERIODS."""

from fractions import Fraction


def step(x):
    e = int(x.numerator) & 1
    y = 3**e * x + e
    if isinstance(x, Fraction):
        return e, y / 2
    return e, y // 2


def path(x, length):
    q = 0
    for _ in range(length):
        e, x = step(x)
        q += e
    return q, x


def check(P, block, k):
    alpha = Fraction(block, 2**P - 1)
    upper = int(alpha != 1)
    z = Fraction(upper) - alpha
    q, state, s = 0, z, 0
    while q < k:
        dq, state = path(state, P)
        q += dq
        s += P
    assert k <= q <= k + P
    assert s <= (P + 3) * (k + 1) + P
    assert abs(state) <= 2 * 3**q
    for J in range(5):
        for U in {0, 2**J // 2, 2**J - 1}:
            C = 3**q * (U + alpha) + state
            assert C.denominator == 1 and 0 <= C <= 3 * 2**J * 3**q
            extra, c = path(int(C), J)
            g = q + extra
            assert k <= g <= k + P + J and 0 <= c <= 4 * 3**g
            for x in (1, 19):
                a = (2**J * x + U) * 2**s + (2**s - 1) * alpha + upper
                assert a.denominator == 1
                assert path(int(a), s) == (q, 2**J * 3**q * x + int(C))
                assert path(int(a), s + J) == (g, 3**g * x + c)


if __name__ == "__main__":
    count = 0
    for period in range(1, 9):
        for number in range(2**period):
            for grade in (1, 4, 12):
                check(period, number, grade)
                count += 1
    print("Exact periodic corrections and affine lifts passed", count, "cases")

