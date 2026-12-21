"""Exact finite checks of the signed renewal, including the real coordinate."""
from collections import defaultdict
from fractions import Fraction as F
from functools import cache

from check_flux import crossing, row, step


def add(d, key, amount):
    d[key] = d.get(key, 0) + amount
    if not d[key]:
        del d[key]


@cache
def incoming(y, t):
    atoms = {}
    for z in row(y, t, 11, 20):
        j, x = 0, z
        for _ in range(t):
            j += x & 1
            x = step(x)
        assert x == y
        # Store 2^r rather than r, so that translation is exact multiplication.
        add(atoms, (j, F(z*3**j, y*2**t)), F(y, z))
    return atoms


@cache
def error(y, t):
    d = incoming(y, t).copy()
    if t:
        for (j, r), value in incoming(y, t-1).items():
            for k in (j, j+1):
                add(d, (k, r), -value/2)
    return d


@cache
def first(y, length):
    blocks = []
    for x in row(y, length, 11, 20):
        if crossing(x, 11, 20, length) == (length, y):
            v, j = x, 0
            for _ in range(length):
                j += v & 1
                v = step(v)
            blocks.append((x, j, F(x*3**j, y*2**length)))
    return blocks


def tilt(p, t, j):
    return (2*p)**j*(2-2*p)**(t-j)


def norm(d):
    by_grade = defaultdict(list)
    for (j, r), v in d.items():
        by_grade[j].append((r, v))
    ans = 0
    for terms in by_grade.values():
        val = peak = 0
        for r, v in sorted(terms):
            val += v
            peak = max(peak, abs(val))
        ans += peak
    return ans


def apply(y, t, p, field, cut=None):
    answer = {}
    for length in range(1, t+1):
        earlier = t-length
        if cut is not None and earlier > cut:
            continue
        for x, q, ratio in first(y, length):
            w = F(y, x)*tilt(p, length, q)
            for (j, r), val in field(x, earlier).items():
                add(answer, (j+q, r*ratio), val*w*tilt(p, earlier, j))
    return answer


def tilted(y, t, p, field):
    return {(j, r): v*tilt(p, t, j) for (j, r), v in field(y, t).items()}


def replay(y, t, p, cut):
    assert apply(y, t, p, incoming) == tilted(y, t, p, incoming)
    actual = tilted(y, t, p, error)
    assert actual == apply(y, t, p, error)
    if t <= cut:
        return
    # Unroll G D at the cut by using every possible strict suffix.
    gd = {}
    triangle = 0
    for length in range(t-cut):
        for z in row(y, length, 11, 20):
            v, j = z, 0
            for _ in range(length):
                j += v & 1
                v = step(v)
            d = apply(z, t-length, p, error, cut)
            weight = F(y, z)*tilt(p, length, j)
            triangle += weight * norm(d)
            for (k, r), val in d.items():
                add(gd, (j+k, r*F(z*3**j, y*2**length)), weight*val)
    assert gd == actual
    assert norm(gd) <= triangle


if __name__ == "__main__":
    for bias in [F(2, 5), F(1, 2), F(7, 13)]:
        for y in [3, 4, 5, 7, 8, 31]:
            for t in range(2, 15):
                replay(y, t, bias, 5)
        print("bias", bias, "78 signed recurrences, 54 cut expansions OK")
        incoming.cache_clear()
        error.cache_clear()
        first.cache_clear()
