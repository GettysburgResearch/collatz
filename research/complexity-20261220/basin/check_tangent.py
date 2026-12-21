"""Finite tests for TANGENT.md. Keep slope comparisons rational."""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import product

from check_entrance import affine, inverse, step

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


@lru_cache(None)
def form(w):
    a, c = affine(w)
    return Fraction(a, 1 << len(w)), Fraction(c, 1 << len(w))


@lru_cache(None)
def barrier(w):
    return max((form(w[i:]) for i in range(len(w))), default=(0, 0))


@lru_cache(None)
def strict(n, v):
    v = v or 3**n
    return sum(form(w)[0] for w in product((0, 1), repeat=n)
               if barrier(w)[0] < 1 and inverse(w, v) is not None)


def check(d, v):
    entries = defaultdict(Fraction)
    for w in product((0, 1), repeat=d):
        if inverse(w, v) is not None:
            entries[barrier(w)] += form(w)[0]
    # Each possible size of the tying suffix corresponds to an exact increment.
    steps = {}
    for j in range(1, d+1):
        for w in product((0, 1), repeat=j):
            a, c = form(w)
            if not 1 < a < 2 or barrier(w) != (a, c):
                continue
            z = inverse(w, v)
            if z is not None:
                steps[a, c] = a*strict(d-j, z % (3**(d-j)))
    assert steps == {k:b for k, b in entries.items() if 1 < k[0] < 2}
    base = sum(b for (a, _), b in entries.items() if a < 1)
    assert base == strict(d, v)
    height = base
    left = Fraction(1)
    integral = jumps = Fraction(0)
    for (a, _), b in sorted(steps.items()):
        integral += height**2*(1/left-1/a)
        jumps += ((height+b)**2-height**2)/a
        left = a
        height += b
    integral += height**2*(1/left-Fraction(1, 2))
    assert integral == jumps+base**2-Fraction(height**2, 2)
    return len(steps)


def actual_tie():
    r = 21433890607292059
    v = 39685686757782878
    words = []
    for x in (r, r+4):
        y, w = x, ()
        for _ in range(53):
            w += (y % 2,)
            y = step(y)
            assert y > x and form(w)[0] > 1
        assert x % 3 and y == v and v % 2 == 0 and step(y) < r
        assert sum(w) == 34 and barrier(w) == form(w)
        words.append(w)
    a, b = words
    assert affine(a)[1] == 104486555760859405
    assert affine(b)[1] == 37777828962193129
    assert affine(a)[1]-affine(b)[1] == 4*3**34
    assert form(b) < form(a)
    for h in (0, 1, 513):
        offset = h*3*(1 << 54)
        endpoint = v+2*h*3**35
        assert inverse(a, endpoint) == r+offset
        assert inverse(b, endpoint) == r+4+offset
        assert endpoint % 2 == 0 and endpoint//2 < r+offset


if __name__ == "__main__":
    cases = [check(d, v) for d in range(1, 7) for v in range(1, 3**d+1)]
    actual_tie()
    print("Finite derivative tables", len(cases), "jump pieces", sum(cases),
          "and a 53-step tied pair")
