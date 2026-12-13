"""Finite XOR and rational interval checks for SMOOTHING.md."""
from collections import Counter
from fractions import Fraction as Q

from check_records import I, a, alpha
from check_transfers import constants, log2


def rates():
    gamma = 1/alpha
    h = 1-I(alpha)/a
    bias = 2*alpha-1
    chi = 1-log2(1+bias*bias*bias*bias)
    lam = Q(".85745")
    k2, d2 = constants(Q(".18795"), lam)
    rho = Q(".256")
    lam1 = 1/(1+rho)
    k1, _ = constants(rho, lam1)
    flat = lam*h - (lam-lam1)*chi/2 + (k1+k2)/4
    assert flat.inside(".93331322", ".93331323")

    rho = Q(".2246")
    lam1 = 1/(1+rho)
    k1, d1 = constants(rho, lam1)
    w = Q(1, 8)
    delta = w*(lam-lam1)
    K = k2+w*(k1-k2)/2
    D = d2+w*(d1-d2)
    T = lam-2*delta
    assert delta > 0 and T > 0 and d1.lo > d2.hi
    R = (delta*gamma/4)*(delta*gamma/4)*a/(8*T)
    balpha = log2(alpha/(1-alpha))

    def tangent(x):
        b = log2(x/(1-x))
        ell = T*(-log2(1-x)-alpha*b)+2*delta*h-delta*chi/2
        return ell, T*b+2*delta*balpha

    x1, x2, x3 = Q(".6485"), Q(".6116"), Q(".64842")
    l1, b1 = tangent(x1)
    l2, b2 = tangent(x2)
    l3, b3 = tangent(x3)
    J = l1-l2
    c0 = (l1+l2+K)/2+R
    cj = l3-l2+delta*gamma/2*abs(x3-x2)
    cy = (K-J)/2-alpha*(b1-b2)
    cu = (K-J)/2-alpha*b1+D
    cz = (K+J)/2-alpha*b3+D
    for term in [cj, cy, cu, cz]:
        assert term.hi < 0
    bound = c0+(1-lam+D+2*delta-cu)*Q(1, 10**7)
    assert bound.inside(".9349478", ".934948")
    print("Verified flat and one-sided exponents by rational intervals.")


def xor_test(n, q, odds, total):
    """Extend the numerator to a fixed grade on the whole binary tree."""
    N = 2**n
    dist = Counter()
    for word in range(N):
        k = d = 0
        for j in range(n):
            if word >> j & 1:
                d += 2**j * pow(3, q-k-1, N)
                k += 1
        dist[d % N] += odds**k * (total-odds)**(n-k)
    assert len(dist) == N
    differences = Counter()
    for x, a0 in dist.items():
        for y, b0 in dist.items():
            differences[(x-y) % N] += a0*b0
    energy = sum(z*z for z in differences.values())
    assert energy*2**n <= (total**4+(2*odds-total)**4)**n


def main():
    rates()
    for n in range(1, 9):
        for q in [0, n//2, n]:
            for u, v in [(5, 8), (7, 11), (1, 2)]:
                xor_test(n, q, u, v)
    print("Checked finite difference energies through length 8.")


if __name__ == "__main__":
    main()
