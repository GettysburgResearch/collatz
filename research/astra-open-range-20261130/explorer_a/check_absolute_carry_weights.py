"""Exact rational lower certificate for the 51/100 inverse-carry Frostman exponent."""

from fractions import Fraction
from hashlib import sha256

MODULUS = 27
SCALE = 10**6
UNITS = [a for a in range(MODULUS) if a % 3]
WEIGHTS = dict(zip(UNITS, (
    2604, 1421, 1692, 1609, 1284, 1330, 2291, 1814, 1628,
    1330, 1130, 1435, 2028, 1886, 1746, 1424, 1000, 1564,
)))


def lower_power(gain_numerator, gain_denominator):
    # All gains of macroblocks are strictly between zero and one.
    top = SCALE**100 * gain_numerator**51
    bottom = gain_denominator**51
    lo, hi = 0, SCALE
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid**100 * bottom <= top:
            lo = mid
        else:
            hi = mid
    if not lo**100 * bottom <= top < (lo + 1)**100 * bottom:
        raise ArithmeticError("invalid root bracket")
    return lo


def blocks():
    # (odd depth denominator, dyadic numerator, inverse offset numerator)
    for e in range(2, 19):
        yield 3, 2**e, 1
    for e in range(4, 19):
        yield 9, 2**(e + 1), 2**e + 3


def certify():
    floor_blocks = [(d, a, b, lower_power(d, a)) for d, a, b in blocks()]
    ratios = []
    checks = []
    for m in range(9 * MODULUS):
        if m % 3 == 0:
            continue
        floor_sum = 0
        for d, a, b, lower in floor_blocks:
            numerator = a * m - b
            if numerator % d == 0 and (numerator // d) % 3 != 0:
                floor_sum += lower * WEIGHTS[(numerator // d) % MODULUS]
        denominator = SCALE * WEIGHTS[m % MODULUS]
        if floor_sum < denominator:
            raise ArithmeticError(f"subinvariant weight failed at residue {m}")
        ratios.append((Fraction(floor_sum, denominator), m))
        checks.append(f"{m} {floor_sum} {denominator}\n")
    if len(checks) != 162 or len(floor_blocks) != 32:
        raise ArithmeticError("incomplete certificate")
    amplification, worst_row = min(ratios)
    digest = sha256("".join(checks).encode("ascii")).hexdigest()
    print(f"{len(checks)} unit rows mod 243, {len(floor_blocks)} candidate macroblocks")
    print(f"minimum exact lower amplification {amplification} at residue {worst_row}")
    print(f"row digest sha256 {digest}")


if __name__ == "__main__":
    certify()
