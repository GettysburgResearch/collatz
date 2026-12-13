"""Harmonic word windows and coefficient changes, exactly on rational grids."""

from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from check_series import step, root, require


def direct(n, stop):
    law = defaultdict(Q)
    for x in range(1, stop):
        grade = peak = q = t = 0
        y = v = x
        for i in range(1, n+1):
            grade += v % 2
            v = step(v)
            score = 11*i-20*grade
            if score > peak:
                q, t, y, peak = grade, i, v, score
        require(2**t*y >= 3**q*x)
        if 2**t*y < stop:
            law[t, y, q] += Q(1, x)
    return dict(law)


@lru_cache(maxsize=None)
def row(t, y, score=0):
    if not t:
        return (Q(1, y),)
    a = list(row(t-1, 2*y, score+11))+[Q()]
    if score > 9 and y % 3 == 2:
        for q, weight in enumerate(row(t-1, (2*y-1)//3, score-9)):
            a[q+1] += weight
    return tuple(a)


def inverse(n, stop):
    law = {}
    for t in range(n+1):
        for y in range(1, (stop-1)//2**t+1):
            if root(n-t, y):
                for q, weight in enumerate(row(t, y)):
                    if weight:
                        law[t, y, q] = weight
    return law


def window(law, lo, hi, p=0, d=1):
    # Raise to d to avoid rounding at an endpoint with lambda = p/d.
    selected = defaultdict(Q)
    for (t, y, q), weight in law.items():
        h = 2**(d*t+p*q)*y**d
        if lo**d <= h < hi**d:
            while h % (2**d) == 0:
                h //= 2**d
            selected[h] += weight
    return dict(selected)


if __name__ == "__main__":
    size = cells = 0
    for m in range(1, 8):
        lo, hi = 3**m, 3**(m+1)
        for extra in (3, 5, 11, 19):
            n = lo.bit_length()-1+extra
            a, b = direct(n, hi), inverse(n, hi)
            require(a == b)
            cells += len(a)
            for p, d in ((0, 1), (1, 2), (1, 1), (3, 5)):
                values = window(a, lo, hi, p, d)
                one = window(b, lo, 2*lo, p, d)
                part = window(b, 2*lo, hi, p, d)
                keys = set(one) | set(part)
                require(set(values) == keys)
                require(all(values[k] == one.get(k, 0) + part.get(k, 0) for k in keys))
                if p == 0:
                    require(all(k % 2 for k in keys))
                size += 1
    print("Harmonic cells and split intervals", cells, size)
