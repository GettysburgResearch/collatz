"""Exact finite checks of LINEAR.md. Logs are represented by their exponentials."""

from fractions import Fraction
from functools import lru_cache


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def iterate(x, r):
    for _ in range(r):
        x = shortcut(x)
    return x


@lru_cache(None)
def best(r, y):
    """Return minimum of 3^q x, chosen origin and final parent."""
    if r == 0:
        return y, y, None
    w, x, _ = best(r-1, 2*y)
    if y % 3 == 2:
        z = (2*y-1)//3
        a, b, _ = best(r-1, z)
        if 3*a <= w:
            return 3*a, b, z
    return w, x, 2*y


def increment(r, y):
    w, x, _ = best(r, y)
    h = best(r-1, y)[0]
    return Fraction(2*h, w), x


def intercept_grid(r):
    """Compute 2^r B_r by the periodic trit recursion."""
    grid = [0]
    for depth in range(r):
        nxt = []
        for y in range(3*len(grid)):
            b = grid[2*y % len(grid)]
            if y % 3 == 2:
                b = max(b, 3*grid[((2*y-1)//3) % len(grid)] + 2**depth)
            nxt.append(b)
        grid = nxt
    return grid


def check(r):
    grid = intercept_grid(r)
    charged = {}
    for y in range(3, 3**r+1):
        w, x, parent = best(r, y)
        assert y*2**r-w == grid[y % len(grid)]
        ratio, _ = increment(r, y)
        assert ratio >= 1
        if ratio == 1:
            continue
        assert x not in charged and x % 2 and x >= 3
        assert iterate(x, r) == y
        assert ratio <= Fraction(3*x+1, 3*x)
        if r > 1:
            old, v = increment(r-1, parent)
            assert ratio <= old and x == v
        charged[x] = ratio
    for x in range(3, 2**r, 2):
        y = iterate(x, r)
        if y > 2:
            ratio, v = increment(r, y)
            if ratio > 1 and x == v:
                assert charged[x] == ratio
    return len(charged)


if __name__ == "__main__":
    for r in range(1, 10):
        print(r, check(r))
        best.cache_clear()
