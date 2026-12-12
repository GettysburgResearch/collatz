"""Exact clock and numerical checks for BASIN.md. No nonstandard packages."""
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")


def binary_floor(i):
    return (3**i).bit_length() - 1


def fraction_power(i):
    return Fraction(3**i, 2**binary_floor(i))


for index in range(13, 985):
    assert binary_floor(index) == index * 15849625 // 10000000
assert binary_floor(665) == 1054
assert binary_floor(971) == 1538
e_power = fraction_power(665)  # 2^e
d_power = 2 / fraction_power(971)  # 2^d
assert 1 < e_power < d_power
for index in range(13, 985):
    assert e_power <= fraction_power(index) <= 2 / d_power

# Every rotated 1,636-point set meets a half-open interval of width d+e.
circle = sorted(fraction_power(i) for i in range(1636))
assert circle[0] == 1
circle.append(Fraction(2))
assert all(y < x * d_power * e_power for x, y in zip(circle, circle[1:]))
assert 2**971 * 9**10000 < 10**10000
print("Both block calendars, entrance bound and pressure discount hold.")

# With t = 2^-32, H_2(t) <= 34 t by -ln(1-t) <= t/(1-t).
t = Fraction(1, 2**32)
assert Fraction(1, 10000) - (4*34 + 4*3 + 5000)*t > Fraction(1, 12000)
assert 3 * 12000 * Fraction(8, 5) < 70000
assert 3**5 < 2**8
print("The exceptional-position cost and final exponent bounds hold.")
