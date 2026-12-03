"""Exact period, word-count and multiplicity margins at the full core join."""

from fractions import Fraction as F
from check_binary_four_sum_path import log2_bounds, require

z0 = 108237616
gamma = log2_bounds(3)[0]
clock = F(50564,10000)
word = F(1034,2304)
theta = F(696,1000)
period = 1/clock
n_const = 4/gamma + 2
logz_hi = log2_bounds(z0)[1]
# K>p/(3 l^6), U<=2^(2306+word*m) and m<=theta*n.
prefix_slope = period-word*theta/gamma
prefix_cost = 400/clock + 2 + 6*logz_hi + 2306 + word*theta*n_const
require(prefix_slope*z0-prefix_cost>70000, "more than twice as many columns as prefixes")
require(prefix_slope > F(12,z0), "prefix margin grows")
# At least K^2/(12 U V^2) disjoint pairs survive.
slope = 2*period-word*(2-theta)/gamma-F(26,1000)
cost = 800/clock + 12*logz_hi+6926+word*((2-theta)*n_const+1)
require(slope*z0-cost>25000, "s^.026 disjoint pairs and positive finite slack")
require(slope > F(24,z0), "multiplicity margin grows")
require(F(1034,2304)/gamma<F(284,1000), "source upper exponent")
print("over 25,000 bits of slack for s^.026 disjoint synchronized differences")
gap_slope = 1+period-word*(2-theta)/gamma-F(827,1000)
gap_cost = 400/clock+6*logz_hi+6928+word*((2-theta)*n_const+1)
require(gap_slope*z0-gap_cost>0 and gap_slope>F(12,z0), "D exceeds s^.827")
require(z0-3*(2310+F(284,1000)*z0)>8, "secant differences exceed label errors")
require((F(827,1000)-F(13,100)-theta)*z0>4+theta*(4+4),
        "ordinary quotient exceeds s^.13")
print("ordinary gap exceeds s^.827; split quotient exceeds s^.13")
