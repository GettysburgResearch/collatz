"""Exact finite Fourier indexing and grade identities in LATE_MASK.md."""
from collections import Counter
from math import gcd
from itertools import product


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def itinerary(x, j):
    q = d = 0
    for i in range(j):
        odd = x % 2
        q += odd
        d = 3**odd*d + odd*2**i
        x = shortcut(x)
    return q, d, x


def sign_fold(exponent, modulus):
    reduced = exponent % modulus
    return reduced % (modulus//2), 1 if reduced < modulus//2 else -1


def check_parity(j):
    P = 2**(j+1)
    # Compare the two grade character sums as polynomials modulo X^(P/2)+1.
    direct = Counter()
    affine = Counter()
    for x in range(P):
        q, d, terminal = itinerary(x, j)
        assert (2**j)*terminal == (3**q)*x + d
        i, sign = sign_fold(-x, P)
        direct[q, i] += sign*(-1)**terminal
        i, sign = sign_fold(pow(3**q, -1, P)*d, P)
        affine[q, i] += sign
        assert itinerary((x+P//2) % P, j)[2] % 2 != terminal % 2
    assert dict(direct) == dict(affine)


def check_indices(n, j):
    P = 2**(j+1)
    M = 2**(2*n)
    L = P//M
    seen = set()
    for h, trit in product(range(1, P, 2), (-1, 1)):
        v = h * pow(3**n, -1, P) % P
        r = (3*v + trit*P) % (3*P)
        if 2*r > 3*P:
            r -= 3*P
        assert gcd(r, 6) == 1 and r not in seen
        assert (3**(n-1)*r - h) % P == 0
        assert (r*M - (3*v + trit*P)*M) % (3*P) == 0
        assert L*M == P
        seen.add(r)
    assert len(seen) == P


if __name__ == "__main__":
    for j in range(1, 12):
        check_parity(j)
    for n in (1, 2):
        for d in (0, 1):
            check_indices(n, 7*n+d)
    print("Signed grade polynomials and all alias indices passed.")

