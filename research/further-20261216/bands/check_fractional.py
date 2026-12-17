"""Check exact arithmetic in FRACTIONAL, CLOCK and SCALE on finite grids.

No discretization of the real density is used. This checks integer identities,
not asymptotic or probabilistic estimates. Run with Python 3.10 or later.
"""

from fractions import Fraction
from collections import Counter
from functools import lru_cache


def oddpart(n):
    assert n > 0
    return n // (n & -n)


def strip_three(n):
    while n % 3 == 0:
        n //= 3
    return n


def s_odd(n):
    return oddpart(3*n + 1)


def odd_step(q):
    t = 3*q + 1
    assert q.denominator % 2 == q.numerator % 2 == 1
    a = (t.numerator & -t.numerator).bit_length() - 1
    return t / 2**a, a


def trace(n, m):
    q = Fraction(n, 3**m)
    word = []
    first = None
    for _ in range(m):
        if q.denominator == 1 and first is None:
            first = int(q)
        q, a = odd_step(q)
        word.append(a)
    assert q.denominator == 1
    y = int(q)
    if first is None:
        first = y
    return y, word[::-1], first


@lru_cache(None)
def u(m, n):
    v = n
    for j in range(m - 1, -1, -1):
        v = oddpart(v + 3**j)
    return v


def iterate_odd(y, j):
    for _ in range(j):
        y = s_odd(y)
    return y


def fused(n, v, m, j):
    # v = 3**j * n modulo 2 * 3**m, inputs are n/3**m and v/3**m.
    # Working with unreduced numerators of denominator 3**m.
    height = 3**m
    a, b = 0, j
    for _ in range(3*m//4):
        an, bn = n % 2, v % 2
        n = (3**an*n + an*height)//2
        v = (3**bn*v + bn*height)//2
        a += an
        b += bn
        if a == b and n == v:
            return True
    return False


def check_grid(max_m=9):
    stats = Counter()
    for m in range(1, max_m + 1):
        q = 3**m
        for n in range(1, 2*q, 2):
            y, gaps, first = trace(n, m)
            assert u(m, n) == y

            N = y
            elapsed = 0
            intercept = 0
            for i, a in enumerate(gaps):
                N = 2**a * N - 3**i
                elapsed += a
                intercept = 2**a * intercept + 3**i
                assert N == 2**elapsed*y - intercept
                assert N > 0 and N % 2
            assert N == n
            stats['inverse_words'] += 1

            d = min(m, max(i for i in range(m + 1) if n % 3**i == 0))
            assert u(m-d, n//3**d) == first
            assert iterate_odd(first, d) == y
            stats['first_landings'] += 1

            # Adding a true one-step ancestor of y in the inverse gap law
            # multiplies the full numerator by three but not its unit part.
            parent = s_odd(y)
            a = ((3*y + 1) & -(3*y + 1)).bit_length() - 1
            changed = 2**a*parent - 1
            assert changed == 3*y
            for i, gap in enumerate(gaps, start=1):
                changed = 2**gap * changed - 3**i
            assert changed == 3*n
            assert strip_three(changed) == strip_three(n)
            stats['prepended_gaps'] += 1

            for j in range(m + 1):
                v = 3**j*n % (2*q)
                assert u(m, v) == iterate_odd(u(m-j, v//3**j), j)
                if fused(n, v, m, j):
                    assert u(m, v) == iterate_odd(y, j)
                    assert u(m-j, v//3**j) == y
                    stats['merged_cells'] += 1
                    if j:
                        stats["merged_after_scaling"] += 1
                stats['scaling_cells'] += 1

            for ell in range(1, m):
                # Exact clock permutation of every earlier trit observation.
                past = n
                for i in range(m-1, ell-1, -1):
                    past = oddpart(past + 3**i)
                # Do not use u here as a grid projection. Build the prefix
                # by walking from the root through the outermost gaps.
                previous = y
                for i, a in enumerate(gaps[:ell]):
                    previous = 2**a*previous - 3**i
                assert past == previous
                b = sum(gaps[ell:])
                assert (n - 2**b*previous) % 3**ell == 0
                valuation = max(i for i in range(ell + 1)
                                if previous % 3**i == 0)
                if valuation < ell:
                    assert (strip_three(n) - 2**b*strip_three(previous)) % 3**(ell-valuation) == 0
                stats['clock_projections'] += 1
    return stats


if __name__ == '__main__':
    print(dict(check_grid()))
