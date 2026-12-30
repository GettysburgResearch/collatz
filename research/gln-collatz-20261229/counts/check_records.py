"""Integer and rational certificates in Records. Python 3.10+."""
from fractions import Fraction as F
from math import comb

c = F(89,50)
z = F(7,8)
v = F(994,1000)
N = 1300
assert z/(2-z) < 1
print('moment test', (z/(2-z))**50 < v**50*z**89)
assert (z/(2-z))**50 < v**50*z**89
H = F(1)
for j in range(1,N+1):
    u = min(int(j*c), max(j, 2*j-2))
    H += F(comb(u-1, j-1), 2**u)
tail = v**(N+1)/(1-v)
print('partial + tail', float(H), float(tail))
assert H+tail < F(57,10)
gain = (c-F(793,500))/(c-1)/F(57,10)-F(37,1000)
print('gain', gain, float(gain))
assert gain > F(6,1000)
