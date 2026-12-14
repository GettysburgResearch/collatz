"""Finite checks for ANCHORS.md."""
from collections import Counter
from functools import cache
from math import comb
import sys


def catalan(l):
    return comb(2*l, l)//(l+1)


@cache
def numerators(l):
    """Balanced nonnegative words of length l, total clock 2l."""
    r = 4**l - 3**l
    if not l:
        return (0,)

    def generate(i, t, c):
        value = 3*c + 2**t
        if i == l:
            yield (r+value)//2
        else:
            for nt in range(t+1, 2*i+1):
                yield from generate(i+1, nt, value)
    return tuple(generate(1, 0, 0))


def syr(x):
    t = 3*x+1
    a = (t & -t).bit_length()-1
    return t >> a, a


@cache
def edges(w):
    x = 4*w-1
    h = 0
    t = 0
    out = []
    while x != 1:
        x, a = syr(x)
        h += 2-a
        t += 1
        if h <= 0:
            break
        if h == 1 and x % 4 == 3:
            y = (x+1)//4
            assert 4**t < (4*w-1)*3**t
            assert 4**t*(x-1) < 2*3**t*(4*w-1) <= 4**t*x
            assert 2*3**t*w <= 4**t*y < 2*3**t*w + 4**t//2
            if t == 1:
                assert 2*y == 3*w
            elif t == 2:
                assert 8*y == 9*w+1
            else:
                assert y < w
            out.append((t, y))
        if 4**(t+1) >= (4*w-1)*3**(t+1):
            break
    return tuple(out)


@cache
def paths(w, h):
    if h == 0:
        return ((0, w),)
    return tuple(sorted((n+t, z) for n, y in edges(w) for t, z in paths(y, h-1)))


def direct(w, length):
    result = []
    x = 4*w-1
    h = 0
    t = 0
    while x != 1:
        x, a = syr(x)
        h += 2-a
        t += 1
        if h <= 0:
            break
        if h == length and x % 4 == 3:
            result.append((t, (x+1)//4))
        # From all states before hitting 1, H_t >= t/4-log2(4w-1),
        # using (10/3)^4 < 2^7.
        if t >= 4*(length + (4*w-1).bit_length()):
            break
    return tuple(result)


def check(limit=50000, depth=12):
    from_words = [set() for _ in range(limit+1)]
    for l in range(depth+1):
        den = 2*4**l
        mul = 3**(l+1)
        d = numerators(l)
        assert len(set(d)) == len(d) == catalan(l)
        if l:
            r = 4**l - 3**l
            assert all(r < 2*t <= 2*r for t in d)
            bound = (r+2*mul-1)//(2*mul)
            assert max(Counter(t % mul for t in d).values()) <= bound
        inv = pow(mul, -1, den)
        for t in d:
            start = (-inv*t) % den or den
            for w in range(start, limit+1, den):
                from_words[w].add((l+1, (mul*w+t)//den))
    longest = 0
    largest = (0, 0, 0)
    for w in range(1, limit+1):
        e = edges(w)
        assert set((n, y) for n, y in e if n <= depth+1) == from_words[w]
        longest = max(longest, max((n for n, y in e), default=0))
        for h in range(1, 7):
            p = paths(w, h)
            assert p == direct(w, h)
            largest = max(largest, (len(p), w, h))
    print("Checked", limit, "starts, words through duration", depth+1)
    print("Largest duration", longest, "largest (count, start, edge count)", largest)


if __name__ == "__main__":
    check(int(sys.argv[1]) if len(sys.argv) > 1 else 50000)
