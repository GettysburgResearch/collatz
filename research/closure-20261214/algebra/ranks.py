"""Exact finite checks for RANKS.md. Run python -B ranks.py."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


def parents(y):
    yield 2*y
    if y % 3 == 2:
        yield (2*y-1)//3


@lru_cache(None)
def starts(y, t):
    if not t:
        return (y,)
    return tuple(x for p in parents(y) for x in starts(p, t-1))


def strict(x, t):
    d = peak = 0
    for _ in range(t):
        peak = max(peak, d)
        d += 22-35*(x % 2)
        x = (3*x+1)//2 if x % 2 else x//2
    return t == 0 or d > peak


def admissible(x, t):
    d = 0
    for _ in range(t):
        d += 22-35*(x % 2)
        if d > 0:
            return False
        x = (3*x+1)//2 if x % 2 else x//2
    return True


def split():
    for y in range(3, 80):
        for t in range(10):
            early = late = F(0)
            for j in range(t+1):
                for u in starts(y, j):
                    if admissible(u, j):
                        v = sum(F(u, x) for x in starts(u, t-j)
                                if strict(x, t-j))
                        if 4**j < u:
                            early += v/u
                        else:
                            late += v/u
            assert early + late == sum(F(1, x) for x in starts(y, t))


@lru_cache(None)
def words(n, kind):
    result = []
    for w in product((0, 1), repeat=n):
        d = 0
        scores = [0]
        c = 0
        for i, b in enumerate(w):
            c = 3**b*c + b*2**i
            d += 22-35*b
            scores.append(d)
        if kind == 'admissible':
            keep = max(scores) == 0
        else:
            keep = all(d > h for h in scores[:-1])
        if keep:
            result.append((2**n, c, 3**sum(w)))
    return tuple(result)


def prob(n, kind):
    return F(len(words(n, kind)), 2**n)


def inverse(y, n, kind):
    for d, c, q in words(n, kind):
        x, r = divmod(d*y-c, q)
        if not r:
            yield x, F(q, d)


def periodic(y, t, m):
    total = F()
    for j in range(min(t+1, m)):
        for u, a in inverse(y, j, 'admissible'):
            total += a*sum(b for _, b in inverse(u, min(m, t-j), 'strict'))
    return total


def means():
    for t in range(14):
        assert sum(prob(j, 'admissible') * prob(t-j, 'strict')
                   for j in range(t+1)) == 1
    for m in range(1, 5):
        r = 3**(2*m)
        for t in range(2*m+1):
            expected = sum(prob(j, 'admissible') * prob(min(m, t-j), 'strict')
                           for j in range(min(m, t+1)))
            assert sum(periodic(y, t, m) for y in range(r)) == r*expected
            for y in range(-10, 11):
                assert periodic(y, t, m) == periodic(y+r, t, m)


if __name__ == '__main__':
    split()
    means()
    print("Exact ordinary splits and periodic means passed.")

