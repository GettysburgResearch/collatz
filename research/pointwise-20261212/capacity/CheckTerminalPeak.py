"""Exact integer calculation in TERMINAL_PEAK.md, standard library only."""

from math import factorial


SCALE = 10**20
DEGREE = 36
DEPTH = 320
PI_NUM = 314159265358979323846
RATIO_NUM = 967
RATIO_DEN = 1000


def scaled_atan_recip(k):
    # Bounds for SCALE * atan(1/k) from an alternating series.
    lo, hi = 0, 0
    for j in range(32):
        numerator = SCALE if j % 2 == 0 else -SCALE
        denominator = (2 * j + 1) * k ** (2 * j + 1)
        lo += numerator // denominator
        hi += -((-numerator) // denominator)
    # Next term is positive, at most 1 in these units.
    assert SCALE < 65 * k**65
    return lo, hi + 1


def check_constants():
    a, b = scaled_atan_recip(5)
    c, d = scaled_atan_recip(239)
    assert PI_NUM - 1000 < 16 * a - 4 * d
    assert 16 * b - 4 * c < PI_NUM + 1000
    # Taylor remainder below 10^-19.
    assert 10**19 * 4 ** (DEGREE + 1) < factorial(DEGREE + 1)
    # (1 + sqrt(3))/(2 sqrt(2)) < 967/1000.
    assert (4 * RATIO_NUM**2 - 2 * RATIO_DEN**2) ** 2 > 3 * RATIO_DEN**4
    # Infinite tail costs at most 60 times the geometric power.
    assert 60 * RATIO_NUM**DEPTH * 1000 < 2 * RATIO_DEN**DEPTH


def phase(j, modulus):
    # Principal signed residue with |2*j| <= modulus.
    j %= modulus
    if 2 * j > modulus:
        j -= modulus
    angle = 2 * PI_NUM * j // modulus
    assert abs(angle) < 4 * SCALE
    x, y = SCALE, 0
    for k in range(DEGREE, 0, -1):
        x, y = (SCALE + (-angle * y) // (SCALE * k),
                (angle * x) // (SCALE * k))
    return x, y


def rounded_characteristic():
    # Coordinate q on row k counts ones among the first k bits.
    row = [(SCALE, 0)] * (DEPTH + 1)
    for k in range(DEPTH - 1, -1, -1):
        modulus = 2 ** (k + 2)
        numer = 1
        previous = []
        for q in range(k + 1):
            u, v = phase(numer, modulus)
            x, y = row[q]
            z, w = row[q + 1]
            previous.append(((SCALE * x + u * z - v * w) // (2 * SCALE),
                             (SCALE * y + u * w + v * z) // (2 * SCALE)))
            numer = (3 * numer) % modulus
        row = previous
    return row[0]


if __name__ == "__main__":
    check_constants()
    real, imag = rounded_characteristic()
    print("scale", SCALE, "depth", DEPTH)
    print("real", real, "imag", imag)
    assert 108 * SCALE < 1000 * imag < 109 * SCALE
    print("PASS")
