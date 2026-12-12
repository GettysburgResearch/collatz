"""Rational certificate and finite CRT tests for KERNEL.md."""

from fractions import Fraction as F
from functools import lru_cache


def require(ok):
    if not ok:
        raise ArithmeticError("kernel certificate failed")


def log_series(x):
    """Lower and upper bounds on ln(x) for 1 <= x <= 2."""
    require(1 <= x <= 2)
    z = (x-1)/(x+1)
    n = 18
    lo = 2*sum(z**(2*i+1)/(2*i+1) for i in range(n))
    hi = lo + 2*z**(2*n+1)/((2*n+1)*(1-z*z))
    return lo, hi


ln2_lo, ln2_hi = log_series(F(2))
unit = 10**12


def lg(x):
    """Bounds on log base 2, returned with outward rounding."""
    require(x >= 1)
    a = 0
    while x > 2:
        x /= 2
        a += 1
    n = 10**15
    y = int(n*x)
    low = log_series(F(y, n))[0] / ln2_hi
    high = log_series(min(F(2), F(y+1, n)))[1] / ln2_lo
    return F(a) + F(int(low*unit), unit), F(a) + F(int(high*unit)+1, unit)


def certificate():
    lam = F(87, 100)
    r = F(141, 140)
    d = (r**100-1)/(r**87-r**13)
    eps = F(1, 10**7)
    z1, z2 = F(6532833, 10**7), F(6215115, 10**7)
    gamma = lg(F(3))
    alpha_lo, alpha_hi = 1/gamma[1], 1/gamma[0]
    d0, d1 = lg(d)
    norm_hi = lg(d*(r**174+1)+2*r**87)[1] - 2*lam*lg(r**100+1)[0]
    A1, A2 = lg(1/(1-z1)), lg(1/(1-z2))
    B1, B2 = lg(z1/(1-z1)), lg(z2/(1-z2))
    require(min(d0, B1[0], B2[0]) > 0)
    L_coeff = lam*A2[1] - alpha_lo*d0 + (3+alpha_hi*d1)*eps
    p_coeff = lam*(A1[1]-A2[0]-alpha_lo*B2[0]) + alpha_hi*d1
    v_coeff = norm_hi - lam*alpha_lo*B1[0]
    total = L_coeff + max(0, p_coeff) + max(0, v_coeff)
    require(gamma[1] < F(159, 100))
    for name, val in [('L', L_coeff), ('p', p_coeff), ('v', v_coeff), ('total', total)]:
        print(name, 'upper in units of 10^-9:', -((-val*10**9)//1))
    require(total < F(936748, 10**6))


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


@lru_cache(None)
def bits(x, k):
    q = C = 0
    for i in range(k):
        if x % 2:
            q += 1
            C = 3*C + 2**i
        x = T(x)
    return x, q, C


def check_crt():
    checked = skipped = 0
    for L in range(2, 14):
        for B in [1, 2**L, 2**111+81]:
            for x in range(B, B+2**L):
                if any(3**bits(x, i)[1] < 2**i for i in range(1, 2*L+1)):
                    skipped += 1
                    continue
                x2, g, _ = bits(x, L)
                p = next(i for i in range(L+1) if 2**i * 3**bits(x, i)[1] >= 3**g)
                x1, a, C1 = bits(x, p)
                u = L-p
                x2_again, b, C2 = bits(x1, u)
                require(x2_again == x2 and g == a+b)
                N, M, Q = 3**a, 2**u, 3**b
                v = (N-1).bit_length()
                require(2**p >= Q)
                if v > L:
                    skipped += 1
                    continue
                _, c, _ = bits(x2, v)
                require(3**(g+c) >= 2**(L+v))
                require(C1 <= L*2**v and C2 <= L*2**v)
                f = C1*pow(2**L, -1, N) % N
                z = -C2*pow(Q*N, -1, M) % M
                require((x1-M*f-N*z) % (M*N) == 0)
                wrap = (x1-M*f-N*z)//(M*N)
                A = Q*f % 2**v
                require((Q*N*z+C2) % M == 0)
                E = (Q*N*z+C2)//M % 2**v
                k = Q*N*wrap
                require((A+E+k-x2) % 2**v == 0)
                for j in range(v):
                    lo = (A % 2**j) + (E % 2**j) + k
                    e = (bits(lo, j)[0] ^ (A >> j) ^ (E >> j)) & 1
                    require(e == bits(x2, j)[0] % 2)
                checked += 1
    print(checked, "eligible wall starts and", skipped, "skipped")


if __name__ == "__main__":
    certificate()
    check_crt()
