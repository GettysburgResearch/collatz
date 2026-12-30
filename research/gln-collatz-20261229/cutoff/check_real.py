"""Integer enclosure of the first real Fourier coefficient.

Q is the fixed denominator. Each component of the finite-depth
characteristic function is propagated with integer floor rounding.
Error accounting is in Shape.md, including the infinite tail.
"""
from fractions import Fraction as F
from math import factorial

Q = 10**18
N = 320
TAU = 6283185307179586476


def atan_bounds(x):
    z = sum(F((-1)**i, (2*i+1) * x**(2*i+1)) for i in range(20))
    return z, z + F(1, 41 * x**41)


def phase(j, i):
    # 2 pi times a centered fraction, reduce to [-pi/4,pi/4]
    d = 1 << (i + 1)
    r = pow(3, j, d)
    q = (8*r + d) // (2*d)
    a = TAU * (4*r - q*d) // (4*d)
    assert abs(a) <= Q
    cs, sn, t = Q, 0, Q
    for k in range(1, 21):
        t = (t * a) // (k * Q)
        if k % 2:
            sn += (1 if k % 4 == 1 else -1) * t
        else:
            cs += (1 if k % 4 == 0 else -1) * t
    for _ in range(q):
        cs, sn = -sn, cs
    return cs, sn


def check():
    a, b = atan_bounds(5)
    c, d = atan_bounds(239)
    assert TAU < (32*a - 8*d)*Q < (32*b - 8*c)*Q < TAU+1
    assert factorial(21) > Q
    # rho=(1+sqrt(3))/(2 sqrt(2)) < 0.966, by squaring twice.
    assert (4 * F(966, 1000)**2 - 2)**2 > 3
    assert 50 * F(966, 1000)**N < F(1, 1000)
    assert N * 1000 < Q // 10**9
    level = [(Q, 0)] * (N + 1)
    for i in reversed(range(N)):
        prev = []
        for j in range(i+1):
            x, y = level[j]
            u, v = level[j+1]
            r, s = phase(j, i)
            prev.append(((Q*x + r*u - s*v) // (2*Q),
                         (Q*y + r*v + s*u) // (2*Q)))
        level = prev
    x, y = level[0]
    assert 36 * Q < 1000*y < 37 * Q
    print("finite first coefficient times", Q, (x, y))
    print("infinite imaginary part strictly between .034 and .039")


if __name__ == "__main__":
    check()
