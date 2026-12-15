"""Exact finite winning-length checks. No floating point in any comparison."""
from fractions import Fraction
from functools import lru_cache


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def score(q, r, p):
    # p=0 for b=0. For p>=1 use (1+b)/log_2 3 = p/(p+1).
    return Fraction(3**q, 2**r) if not p else (p+1)*q-p*r


@lru_cache(maxsize=None)
def winner(y, cap, p):
    """Return odd count, length and source in that order."""
    candidates = [(0, 0, y)]
    if cap:
        for odd in range(1+(y % 3 == 2)):
            q, r, x = winner((2*y-odd)//(3**odd), cap-1, p)
            candidates.append((q+odd, r+1, x))
    return max(candidates, key=lambda s: (score(s[0], s[1], p), s[1], -s[2]))


def scan(n, h, p):
    count, weight = 0, Fraction(0)
    for y in range(1, 2**n+1):
        q, r, x = winner(y, n+h, p)
        if r != n:
            continue
        count += 1
        assert 1 <= x <= y
        w = Fraction(3**q, y << r)
        assert w <= Fraction(1, x)
        weight += w
        z, k = x, 0
        for i in range(n):
            assert winner(z, i+h, p) == (k, i, x)
            k += z % 2
            z = T(z)
            assert score(k, i+1, p) >= score(0, 0, p)
        assert (y, q) == (z, k)
    return count, weight


if __name__ == "__main__":
    for p in (0, 2, 3):
        for n in (4, 6, 8, 9):
            results = [scan(n, h, p) for h in (0, 2, n)]
            a, b, c = results
            assert a[0] >= b[0] >= c[0]
            assert a[1] >= b[1] >= c[1]
            print("penalty", p, "horizon", n, "counts", *(r[0] for r in results))
            winner.cache_clear()

