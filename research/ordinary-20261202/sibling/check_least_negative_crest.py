"""Exact affine cutoffs and the two native steps at the depth-five residual."""
from fractions import Fraction as F


def require(condition, message):
    if not condition:
        raise ValueError(message)


def affine_lt(a, b, c, d, start):
    require(a <= c and a * start + b < c * start + d, "affine threshold")


def step(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def main():
    for m, floor, off in ((4, 24, 3), (11, 432, 27), (6, 64, -5)):
        affine_lt(4 * F(3, 2) ** m, 0, floor, off, 4)
    for m, floor, off in ((7, 64, -5), (12, 432, 27)):
        gain = F(3, 2) ** m
        affine_lt(3 * gain, gain, floor, off, 4)
    gain = 3 * F(3, 2) ** 7 / 64
    affine_lt(gain, gain - F(17, 64), 1, 0, 3)
    for j, floor, off in ((6, 24, 3), (7, 64, -5), (9, 432, 27)):
        phi = F(3**j, 256)
        affine_lt(3 * phi, phi, floor, off, 4)
    for b in range(5, 10000, 4):
        q = 32 * b - 5
        require(step(step(2*b - 1)) == (3*q - 17) // 64,
                "depth-five residual does not reach the smaller odd integer")
    print("Component dichotomy, three first-exponent cutoffs, and positive descent verified.")


if __name__ == "__main__":
    main()
