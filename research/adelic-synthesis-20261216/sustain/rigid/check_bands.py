"""Finite checks for BANDS.md. Run with Python 3, without -O."""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement
from math import ceil, exp, floor, log, log1p, prod, sqrt


def walk(x0, length):
    x, s = [x0], [0]
    for _ in range(length):
        t = 3 * x[-1] + 1
        e = (t & -t).bit_length() - 1
        x.append(t >> e)
        s.append(s[-1] + e)
    return x, s


def predecessor(y, lo):
    for e in range(lo, lo + 6):
        v = (y << e) - 1
        if v % 3 == 0 and v % 9:
            return v // 3
    raise AssertionError


def constants(h):
    k = ceil(sqrt(2 * log(h+1)/log(3)))
    t = log1p(1/(100 * (k+1)))
    return k, t, ceil(log(8*k)/t)


def deliberately_separated(h):
    # Two bands of two dates each. Both must land in the same class.
    k, step, r = constants(h)
    y = 1
    for j in range(2):
        target = exp((ceil(log(4000)/step)+j*r+0.5)*step)
        lo = max(1, floor((target+log(3)-log(y))/log(2)))
        y = predecessor(y, lo)
        y = predecessor(y, 1)
    return walk(y, 4)


def check_high(x, s, h, multi=False):
    k, step, r = constants(h)
    n = len(x) - 1
    classes = defaultdict(list)
    b = [None]
    for i in range(1, n+1):
        m = min(x[:i])
        b.append(floor(log(log(m))/step))
        classes[b[-1] % r].append(i)
        # exp(F_i)-1 is d/q. Check exact bounds without taking small logs.
        q = x[0] * 3**i
        d = (x[i] << s[i]) - q
        assert q <= 3*d*m <= 3*n*q
    if multi:
        assert x[-1] == 1
        assert len(classes) == 1 and len(set(b[1:])) == 2
        assert b[1] - b[-1] == r
    for band in set(b[1:]):
        dates = [i for i in range(1, n+1) if b[i] == band]
        a, m = min(dates)-1, len(dates)
        assert dates == list(range(a+1, a+m+1))
        # Check the finite height condition of MOMENTS (3).
        z = (x[a+m] << (s[a+m]-s[a])) - 3**m*x[a]
        bound = 3**(k*(k+1)//2)
        assert x[a]*3**m >= 4*(m+1)*bound*max(3**m, z)**(k+1)
    checked = 0
    for dates in classes.values():
        for order in range(1, h+1):
            labels, keys = {}, set()
            for indices in combinations_with_replacement(dates, order):
                value = prod(x[i] for i in indices)
                label = (sum(indices), sum(s[i] for i in indices))
                costs = tuple(Counter(b[i] for i in reversed(indices)).values())
                assert labels.setdefault(value, label) == label
                assert (value, costs) not in keys
                keys.add((value, costs))
                checked += 1
    return checked


def mixed(a, b):
    return sum(n*n for n in Counter(x*y for x in a for y in b).values())


def check_transfer(x, s, d):
    parts = [[]]
    origin = 0
    for i, y in enumerate(x):
        if s[i] - s[origin] > d:
            parts.append([])
            origin = i
        if i % 3:
            parts[-1].append(y)
    assert len(parts) <= 1+s[-1]//d
    a = sum(parts, [])
    assert mixed(a, a) <= len(parts) * sum(mixed(block, a) for block in parts)


if __name__ == "__main__":
    total, tests = 0, 0
    for h in (2, 3, 5, 9):
        if h <= 5:
            total += check_high(*deliberately_separated(h), h, multi=True)
        for x0 in (2**500+27, 2**500-1):
            total += check_high(*walk(x0, 8), h)
    for x0 in range(3, 1000, 2):
        x, s = walk(x0, 30)
        n = len(set(x))
        for d in (1, 3, 8, 19, 61):
            check_transfer(x[:n], s[:n], d)
            tests += 1
    print("PASS", total, "high product labels and", tests, "mixed comparisons")
