"""Finite checks for TRIANGLES, SHIFTS and UNIFORM using exact rational arithmetic.

No numerical density or asymptotic comparison is assumed here. Run with
Python 3.10+ in the directory containing this script.
"""

from collections import Counter
from fractions import Fraction
from itertools import product, combinations


def power(base, exp):
    return Fraction(base**exp) if exp >= 0 else Fraction(1, base**(-exp))


def reduce_mod(x, mod):
    x = Fraction(x)
    return x.numerator * pow(x.denominator, -1, mod) % mod


def odd_rep(x, q):
    r = reduce_mod(x, q)
    return r + (q if r % 2 == 0 else 0)


def valuation(x, p):
    x = Fraction(x)
    assert x
    a, b = x.numerator, x.denominator
    out = 0
    while a % p == 0:
        a //= p
        out += 1
    while b % p == 0:
        b //= p
        out -= 1
    return out


def state(n, q, grade):
    odd = n % 2
    if odd:
        q //= 3
        n += q
    assert n % 2 == 0
    return n//2, q, grade + odd


def frequency_lift(N, p):
    q = 3**(3*N)
    b = 2**(10*N)
    return b + ((-p)*pow(q, -1, b) % b)


def check_shifts(stats):
    cases = [
        (Fraction(1), 0, 2),
        (Fraction(-1), 2, -4),
        (Fraction(7, 5), Fraction(1, 5), Fraction(-2, 7)),
        (Fraction(-5, 7), Fraction(-2, 7), Fraction(4, 5)),
    ]
    for N in (10, 15, 23):
        M = 3*N
        for m, n in ((N, N), (N, N-1), (N+1, N-2), (2*N-1, N)):
            Q = 3**n
            for slope, b0, b1 in cases:
                p, d = (Fraction(b0-b1).numerator, Fraction(b0-b1).denominator)
                D = frequency_lift(N, p)
                for e0, e1 in ((0, 0), (0, 3), (-2, 3), (2, 1), (3, -1)):
                    ell = min(e0, e1)
                    for u in range(40):
                        arms = []
                        for end, e in ((b0, e0), (b1, e1)):
                            z = 2**(e-ell)*(slope*u + power(2, ell-2*(m-n))*end)
                            a = odd_rep(z, Q)
                            ray = (a, Q, 0)
                            for _ in range(e-ell+1):
                                ray = state(*ray)
                            arms.append(ray)
                        for t in range(n//2):
                            (v0, q0, count0), (v1, q1, count1) = arms
                            if q0 == q1 and q0 > 1:
                                assert count0 == count1
                                a = t+1+2*(m-n)-ell
                                J = M-n+count0
                                assert reduce_mod(power(2, a)*d*(v0-v1)-p, q0) == 0
                                stats['normalized_tie_offsets'] += 1
                                if 0 <= a < 10*N:
                                    h = Fraction(D*3**J, 2**a)
                                    trits = Fraction(d*(v0-v1), q0)
                                    exact = h + Fraction(p, 2**a*q0)
                                    assert (exact - trits).denominator == 1
                                    stats['lifted_frequencies'] += 1
                            if min(q0, q1) == 1:
                                break
                            arms = [state(*arm) for arm in arms]


def check_triangles(stats):
    """Use exponentials of the linear coordinates to test exact disjointness."""
    for N in (12, 23, 40):
        M = 3*N
        p = 5
        D = frequency_lift(N, p)
        records = dict()
        for a in range(1, 4*N):
            for J in range(M):
                f = Fraction(D*3**J, 2**a)
                nearest = round(f)
                x = Fraction(2**a*nearest, 3**J)
                if x in (0, D):
                    continue
                R = power(2, valuation(x, 2))
                B = power(3, -valuation(x, 3))
                C = 8*abs(D-x)
                if R > B*C:
                    records[x] = R, B, C
                if abs(f-nearest) < Fraction(1, 4096):
                    # For X=a-1,a-2,a-3 and Y=gamma*(J-a/2)+4,
                    # each inequality at a left face is squared.
                    assert R >= 2**a
                    for offset in (1, 2, 3):
                        assert B**2 < Fraction(2**8 * 3**(2*J), 3**offset)
                        assert C**2 < Fraction(2**(2*a) * 3**offset, 3**(2*J)*2**(2*offset+8))
                        stats['covered_frequency_cells'] += 1
        for (r, b, c), (u, v, w) in combinations(records.values(), 2):
            # Horizontal overlaps at some common y are equivalent to
            # max(B_i)*max(C_i) < min(R_i).
            assert min(r, u) <= max(b, v)*max(c, w)
            stats['triangle_pairs'] += 1


def word_affine(word):
    # Outer-first word acts by (3**count*x+C)/2**length.
    c = 0
    for j, bit in enumerate(word[::-1]):
        c = (3*c + 2**j) if bit else c
    return c


def check_uniform(stats):
    # Moving a frozen word preserves Fourier modulus given outside counts.
    for length in range(8):
        for u in product((0, 1), repeat=length):
            v = (1,)*sum(u) + (0,)*(length-sum(u))
            for w in product((0, 1), repeat=4):
                for z in ((0, 0), (1, 0), (1, 1)):
                    delta = word_affine(w + u + z) - word_affine(w + v + z)
                    assert delta == 3**sum(w)*2**len(z)*(word_affine(u)-word_affine(v))
                    stats['reordered_words'] += 1

    for r in range(1, 7):
        for gaps in product(range(1, 5), repeat=r):
            word = sum(((0,)*(a-1)+(1,) for a in gaps), ())
            t = sum(gaps)
            c = word_affine(word)
            assert c % 2
            assert c.bit_count() <= r*r
            for y in (Fraction(7, 19), Fraction(5, 7), Fraction(1), Fraction(3), Fraction(9, 4)):
                v = y
                for a in gaps:
                    v = (2**a*v-1)/3
                assert v == (2**t*y-c)/3**r
                if 0 < v <= 1:
                    prefix = (2**t*y).__floor__()
                    assert prefix.bit_count() <= r*r+2*r+1
                    assert valuation(prefix, 2) <= r*r+2*r+1
                    stats['tiny_state_prefixes'] += 1
            # Exact product correction in the high phase, and the
            # comparison geometric law in equation (9).
            y = v = Fraction(10**5)
            p = correction = Fraction(1)
            for a in gaps:
                p *= Fraction(3, 4**a)
                correction *= 1-1/(2**a*v)
                v = (2**a*v-1)/3
            assert p == Fraction(3**r, 4**t)
            assert v == Fraction(2**t, 3**r)*y*correction
            assert Fraction(1, 3**r)*(y/v)**2 == p/correction**2
            stats['inverse_products'] += 1


if __name__ == '__main__':
    stats = Counter()
    check_shifts(stats)
    check_triangles(stats)
    check_uniform(stats)
    print(dict(stats))
