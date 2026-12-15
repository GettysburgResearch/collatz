"""Finite normalization and powered Fourier increment checks for MASKS."""

from cmath import exp
from fractions import Fraction as F
from itertools import product
from math import comb, pi, prod


def digit(bits):
    d = q = 0
    for bit in bits:
        d = 2*d + bit*3**q
        q += bit
    return d


def conditional(block_length, clock):
    r, h = clock
    words = [w for w in product((0, 1), repeat=block_length)
             if sum(w) == r and sum(w[:2]) == h]
    return [digit(w) for w in words]


def mean_character(digits, x):
    return sum(exp(2j*pi*x*d) for d in digits)/len(digits)


def check_lifts(L, clocks, u):
    """Compute the two sides of (6) by direct characters and lift recursion."""
    M = 2**L
    lists = [conditional(L, t) for t in clocks]
    grades = [3**t[0] for t in clocks]
    P = prod(grades)
    digits = [0]
    base = 1
    for Q, choices in zip(grades, lists):
        digits = [d*M + base*b for d in digits for b in choices]
        base *= Q
    inv = pow(M**len(clocks), -1, P)
    direct = sum(abs(mean_character(digits, ((v * inv) % P)/P))**u
                 for v in range(P) if v % grades[-1] != 0)
    lifts = [(F(0), 1)]
    for i, (Q, choices) in enumerate(reversed(list(zip(grades, lists)))):
        new = []
        for x, mass in lifts:
            for a in range(Q):
                if i == 0 and a == 0:
                    continue
                y = ((M*x+a)/Q) % 1
                new.append((y, mass*abs(mean_character(choices, float(y)))**u))
        lifts = new
    assert abs(direct - sum(m for _, m in lifts)) < 1e-8


def check_clock_condition():
    # Square of the Cauchy bound for u=1, p=1/6.
    p = F(1, 6)
    N = 198
    bound = (1-p+3*p)**4*(N+1)*((1-p)**2+9*p*p)**N
    assert bound < 1
    # Exact endpoint and a strict example at p=1/3, u=7/5.
    p = F(1, 5)
    assert (1-p)**2+9*p*p == 1
    assert 3**10 < 5**7
    # Check deterministic separation for all length-eight lists.
    for r in range(9):
        for h in range(max(0, r-6), min(2, r)+1):
            digits = conditional(8, (r, h))
            assert len({d % 256 for d in digits}) == comb(2, h)*comb(6, r-h)


def main():
    check_clock_condition()
    for u in (1, 7/5, 2):
        for clocks in [((1, 0), (1, 1)), ((2, 1), (0, 0), (2, 2)),
                       ((1, 1), (2, 1), (1, 0)), ((1, 1), (0, 0))]:
            check_lifts(4, clocks, u)
    print("Checked 12 Fourier lift identities, clock tests and digit separation")


if __name__ == "__main__":
    main()

