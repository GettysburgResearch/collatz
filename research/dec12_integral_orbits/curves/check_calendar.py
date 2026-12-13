"""Exact word bound for a signed pair of folded tracks. Python 3.11+."""

from functools import cache
from itertools import product

M = 42
A, P = 84, 53
L, R = (84, 53), (65, 41)


@cache
def transitions(mask, b, c, wrap, sign):
    # Pair (x,y) of 0/1 flags coded by 2*x+y. At winding 1
    # the next flag on the corresponding track cannot decrease.
    fibres = {}
    for x, y in product(range(2), repeat=2):
        if any(mask >> j & 1 and (b == 2 or x >= j // 2)
               and (c == 2 or y >= j % 2) for j in range(4)):
            output = ((1 + y) << wrap) + sign * (1 + x)
            j = 2 * x + y
            fibres[output] = fibres.get(output, 0) | (1 << j)
    return tuple(fibres.values())


def number(u, v, m, sign):
    # Initial virtual previous slot has no restrictions.
    left, right = 0, v // P
    b = c = 2
    counts = {1: 1}
    for i in range(m):
        new = {}
        for mask, freq in counts.items():
            for next_mask in transitions(mask, b, c, right - left, sign):
                new[next_mask] = new.get(next_mask, 0) + freq
        counts = new
        t = (u + (i + 1) * A) // P
        s = (v + (i + 1) * A) // P
        b, c = t - left, s - right
        left, right = t, s
    return sum(counts.values())


def brute(u, v, m, sign):
    def words(z):
        for w in product((1, 2), repeat=m):
            if all(w[j] <= w[j+1] or
                   (z+(j+1)*A)//P == (z+j*A)//P + 2
                   for j in range(m-1)):
                yield w
    offsets = [(v+j*A)//P - (u+j*A)//P for j in range(m)]
    return len({tuple((y[j] << offsets[j]) + sign*x[j]
                      for j in range(m)) for x in words(u) for y in words(v)})


def cells(m):
    cuts = sorted((-j * A) % P for j in range(m))
    cuts += [c + P for c in cuts] + [2 * P]
    for i in range(m):
        for j in range(i, 2*m):
            if 2 * (cuts[j] - cuts[i+1]) < P:
                yield cuts[i], cuts[j]


def check():
    a, b = L
    c, d = R
    assert 2**a < 3**b and 3**d < 2**c and b*c - d*a == 1
    assert (A, P) == L and M-1 < P and P % 2 == 1 and 2*(M-1) < b+d
    for m in range(1, 7):
        for (u, v), sign in product(cells(m), (-1, 1)):
            assert number(u, v, m, sign) == brute(u, v, m, sign)
    for sign in (-1, 1):
        cases = [number(u, v, M, sign) for u, v in cells(M)]
        N = max(cases)
        print(sign, len(cases), N, 3**M)
        assert N**125 < 3**(124*M)


if __name__ == "__main__":
    check()
