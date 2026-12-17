#!/usr/bin/env python3
"""Integer certificates for WEIGHTED.md. No floating point arithmetic."""

from fractions import Fraction as Q

EARLY = [-397056, 397056]
LATE = [384204, 235235, 60771, -446380]
B = 446380
UMIN = 50 * 10**9
C = 5 * 10**20


def moments():
    def scaled_moment(k):
        a, b = EARLY
        c, d, e, f = LATE
        return 81 * (a**k - b**k) + 64 * (c**k + d**k - e**k - f**k)

    v = [scaled_moment(k) for k in range(5)]
    assert v[:4] == [0] * 4
    assert v[4] == -951341079305215232409600
    assert max(map(abs, EARLY + LATE)) == B
    assert B + max(LATE) == 830584
    assert 2**158 < 3**100 < 2**159

    est = Q(abs(v[4]), 81 * 24) * Q(7, 10) ** 4 + Q(B**5, 10 * UMIN)
    assert est < 12 * 10**19
    assert Q(32 * B, UMIN) < Q(1, 100)
    assert est < (Q(1, 4) - Q(1, 100)) * C
    return v


def scaled_log(x, bits):
    """Return lower and upper integer bounds on 2**bits * log((x+1)/(x-1))."""
    assert x >= 3
    unit = 1 << bits
    steps = bits // 3 + 1
    power = x
    total = 0
    for j in range(steps):
        total += (2 * unit) // ((2 * j + 1) * power)
        power *= x * x
    # 2*unit*x^{-2*steps-1}/(1 - x^{-2}) < 1
    assert 2 * unit * x * x < power * (x * x - 1)
    return total, total + steps + 1


def convergents(num, den):
    p0, q0, p1, q1 = 0, 1, 1, 0
    while den:
        a, r = divmod(num, den)
        p0, p1 = p1, a * p1 + p0
        q0, q1 = q1, a * q1 + q0
        yield p1, q1
        num, den = den, r


def certificate(digits=4096):
    bound = 10**digits
    bits = 2 * bound.bit_length() + 80
    x, X = scaled_log(3, bits)
    y, Y = scaled_log(5, bits)
    # R = r/s < log_2(3) < t/v = U
    r, s = X + y, X
    t, v = x + Y, x
    assert 0 < 100 * bound**2 * (t * s - r * v) < s * v
    assert 5 * C <= UMIN * UMIN
    count = above = 0
    for a, b in convergents(r, s):
        if b > 2 * bound:
            return count, above
        if UMIN <= b <= bound:
            count += 1
            if a * s > b * r:
                above += 1
                assert (a * v - b * t) * b**3 > C * v
    raise ArithmeticError("The rational bracket needs more precision.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print("Scaled moments:", moments())
    print("Convergents in range, above lower endpoint:", certificate())
