"""Finite common-endpoint version of FLOOR. No asymptotic inputs."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from check_records import minimizers


@lru_cache(maxsize=None)
def top(y, n):
    """Largest remaining odd count and every maximizer."""
    if not n:
        return 0, (y,)
    q, a = top(2*y, n-1)
    if y % 3 != 2:
        return q, a
    r, b = top((2*y-1)//3, n-1)
    r += 1
    if q == r:
        return q, tuple(sorted(a+b))
    return (q, a) if q > r else (r, b)


def verify(endpoint, depth, stats):
    bits = []
    c = Fraction(0)
    for n in range(1, depth+1):
        q, a = top(endpoint, n)
        r, b = top(endpoint, n-1)
        t = q-r
        assert t in (0, 1)
        if t == 0:
            assert tuple(x//2 for x in a if x % 2 == 0) == b
            assert all(y % 3 != 2 for y in b)
            stats["mixed"] += any(x % 2 for x in a)
        else:
            assert all(x % 2 for x in a)
            assert tuple((3*x+1)//2 for x in a) == tuple(y for y in b if y%3 == 2)
        bits.append(t)
        if n >= 5 and bits[-5]:
            assert sum(bits[-5:]) >= 2
        c = 2*c/3**t + Fraction(t, 3)
        p = Fraction(2**n*endpoint, 3**q)
        floor = Fraction(minimizers(endpoint, n)[0], 3**q)
        assert p-c <= floor <= a[0] <= a[-1] <= p
        for l in range(1, min(n, 5)+1):
            for y in top(endpoint, n-l)[1]:
                assert top(y, l)[0] <= sum(bits[-l:])
                stats["windows"] += 1
        stats["layers"] += 1


if __name__ == "__main__":
    counts = Counter()
    for y in range(1, 2001):
        verify(y, 12, counts)
        if y % 100 == 0:
            minimizers.cache_clear()
            top.cache_clear()
    print(dict(counts))
