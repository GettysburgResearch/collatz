"""Directed finite constants for the convex-gap period estimate."""
from fractions import Fraction as F


def require(condition):
    if not condition:
        raise ValueError("convex-gap arithmetic failed")


a = F(1034, 2304)
gamma = F(158496, 100000)
lower, upper = 108237616, 137900000
require(2**158496 < 3**100000)
require(3*(2310 + F(284,1000)*lower)-lower < -40)
require(12800*4 < 2**40)
require(F(6,7)*a/gamma < F(243,1000))
require(F(3,7)*(9235 + 2*a*(4/gamma + 2)) + 2 < 3970)
require(3970+F(243,1000)*upper+6*28 < 2**25)
require(24+2*(3970+F(243,1000)*lower+6*28) < 1+lower)
print("Convex-gap period constant and 137,900,000-bit join verified.")
