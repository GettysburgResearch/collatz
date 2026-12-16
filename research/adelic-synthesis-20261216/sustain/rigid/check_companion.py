"""Exact bounded checks for COMPANION.md, using the Python standard library."""
from fractions import Fraction as F
from itertools import product


def lower(a, k):
    return (3*k+1) // 2**a


def reverse(a, k):
    return (2**a*k+1) // 3


def pullback(word, terminal):
    ds = [terminal]
    for a in reversed(word):
        ds.append(reverse(a, ds[-1]))
    return ds[::-1]


def check_width(word):
    n = len(word)
    h = [F(1)]
    for a in word:
        h.append(h[-1] * F(2**a, 3))
    mod = 2**sum(word)
    center = sum(h[1:])
    z = center.numerator * pow(center.denominator, -1, mod) % mod

    def f(z):
        s = F(0)
        for i, a in enumerate(word):
            b = z % 2**a
            s += b * h[i]
            z = 3 * ((z - b) // 2**a)
        return s

    nearest = 2**word[0] * pullback(word, 1)[1]
    base = f(z)
    old = F(0)
    for r in range(1, nearest + 1):
        shift = r - f(z+r) + base
        k = r // 2**word[0]
        for a in word[1:]:
            k = lower(a, k)
        assert shift == 3*h[-1]*k
        assert (shift > old) == (r == nearest)
        old = shift
    return old


def check_period(word):
    n = len(word)
    h = [F(1)]
    for a in word:
        h.append(h[-1] * F(2**a, 3))
    if h[-1] >= 1:
        return 0
    e0 = sum(h[:-1])/3/(1 - h[-1])
    fixed = []
    for k in range(1, int(e0)+1):
        d = pullback(word, k)
        if d[0] != k:
            continue
        for i, a in enumerate(word):
            eps = 2**a*d[i+1] - 3*d[i]
            assert eps in (-1, 0, 1)
            assert lower(a, d[i]-1) <= d[i+1]-1
        assert any(2**word[i]*d[i+1] < 3*d[i] for i in range(n))
        fixed.append(k)
    assert fixed
    count = len(fixed)
    assert h[-1] >= F(3*count-1, 3*count)**n
    for x in (1, int(e0)+1):
        y = x
        for _ in range(int(e0)+3):
            y = pullback(word, y)[0]
        assert y == (min(fixed) if x == 1 else max(fixed))
    return count


if __name__ == '__main__':
    words = [word for n in range(1, 6)
             for word in product((1, 2, 3, 4), repeat=n)]
    for a in words:
        check_width(a)
    periods = [word for n in range(1, 9)
               for word in product((1, 2, 3), repeat=n)]
    counts = [check_period(a) for a in periods]
    print('Checked', len(words), 'finite width identities,',
          sum(c > 0 for c in counts), 'expanding periods and',
          sum(counts), 'periodic companion paths.')
