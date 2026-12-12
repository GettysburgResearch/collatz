"""Rational checks of CARRY_MARGIN.md and the exact descendant sign rule."""

from fractions import Fraction as F
from check_kernel import bits, lg, require


def certificate():
    k = F(1, 7)
    b = F(159, 1000)
    lam = F(7, 8)
    d = (1+b)/(1-b)
    eps = F(1, 10**7)
    a2 = k*(1+k)/2
    a4 = a2*(1-k)*(2-k)/12
    a6 = a4*(3-k)*(4-k)/30
    require(F(6, 5)**7 >= 2)
    require(F(21, 20)**4 >= F(6, 5))
    require(F(7, 4)*a2 == k)
    require(F(7, 4)*a4+F(5, 8)*a2**2 >= F(23, 1000))
    require(F(7, 4)*a6+F(5, 4)*a2*a4 >= F(8, 1000))
    require(1+k+F(31, 1000) < F(118, 100))
    require((1+b)*F(182, 1000)*4*F(118, 100) < 1)

    z1, z2 = F(6519350, 10**7), F(6219124, 10**7)
    gamma = lg(F(3))
    alpha_lo, alpha_hi = 1/gamma[1], 1/gamma[0]
    d0, d1 = lg(d)
    norm_hi = 2-2*lam+lg(1/(1-b))[1]
    A1, A2 = lg(1/(1-z1)), lg(1/(1-z2))
    B1, B2 = lg(z1/(1-z1)), lg(z2/(1-z2))
    require(min(d0, B1[0], B2[0]) > 0)
    hL = lam*A2[1] - alpha_lo*d0 + (3+alpha_hi*d1)*eps
    hp = lam*(A1[1]-A2[0]-alpha_lo*B2[0]) + alpha_hi*d1
    hv = norm_hi - lam*alpha_lo*B1[0]
    total = hL + max(0, hp) + max(0, hv)
    for name, val in [('L', hL), ('p', hp), ('v', hv), ('total', total)]:
        print(name, 'upper in units of 10^-9:', -((-val*10**9)//1))
    require(total < F(935875, 10**6))


def sign_rule():
    count = 0
    for t in range(8):
        m = 2**t
        for u in range(m):
            for v in range(m):
                for k in [-11, 0, 2**70+5431]:
                    odd = sum(bits(u+v+k+m*(i+j), t+1)[0] % 2
                              for i in range(2) for j in range(2))
                    require(odd in (1, 3))
                    count += 1
    print(count, 'descendant sign products')


if __name__ == "__main__":
    certificate()
    sign_rule()
