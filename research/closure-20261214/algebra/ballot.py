"""Exact finite checks of the marked swaps and killed transfer in BALLOT.md."""
from collections import Counter
from functools import cache
from itertools import product
from math import comb


def check_swaps():
    for word in product(range(1, 5), repeat=7):
        def minimum(w):
            s = m = 0
            for a in reversed(w):
                s += 1
                s -= a-1
                m = min(m, s)
            return m
        m = minimum(word)
        for j in range(len(word)-1):
            if word[j]+word[j+1] == 3:
                other = word[:j]+word[j:j+2][::-1]+word[j+2:]
                assert minimum(other) == m
        for j in range(len(word)+1):
            v, w = word[:j], word[j:]
            assert m == min(minimum(w), 2*len(w)-sum(w)+minimum(v))


def paths(z, n):
    # Unnormalized masses have a common suppressed denominator 2^n.
    yield_from = [(z, 0, 1)]
    for t in range(n+1):
        p, j, k = Counter(), Counter(), Counter()
        nxt = []
        for x, d, a in yield_from:
            p[d] += a
            j[d] += a*(3*(x % 3 == 2)-1)
            nxt.append((2*x, d+1, a))
            if x % 3 == 2:
                y = (2*x-1)//3
                if d:
                    nxt.append((y, d-1, 3*a))
                else:
                    k[y] += 3*a
        yield p, j, k
        yield_from = nxt


def binomial(n, x):
    return comb(n, (n+x)//2) if abs(x) <= n and (n+x) % 2 == 0 else 0


def reflect(n, d):
    return (sum(binomial(n, j) for j in range(1-d, d+1)),
            binomial(n, d-1)-binomial(n, d+1))


def killed(z, n):
    records = list(paths(z, n))
    for t, (p, j, k) in enumerate(records):
        assert sum(k.values()) == p[0]+j[0]
        if t:
            old, err, _ = records[t-1]
            for d in range(t+1):
                assert p[d] == old[d-1]+old[d+1]+err[d+1]
        s, r = reflect(t, 1)
        for u in range(t):
            for d, b in records[u][1].items():
                if d:
                    hit, zero = reflect(t-u-1, d)
                    s += b*hit
                    r += b*zero
        assert s == p.total() and r == p[0]


@cache
def survival(z, n):
    if n == 0:
        return 1
    return survival(2*z, n-1)+sum(
        a*survival(x, n-2-u)
        for u, (_, _, hits) in enumerate(paths(2*z, n-2))
        for x, a in hits.items())


def check_steps():
    for z in range(1, 90):
        for n, (p, _, _) in enumerate(paths(z, 13)):
            assert p.total() == survival(z, n)
    y, r = 27, 0
    while y != 1:
        if y % 2:
            y = (3*y+1)//2
            r += 1
        else:
            y //= 2
            r -= 1
        assert r > 0
    assert r == 12


if __name__ == "__main__":
    check_swaps()
    check_steps()
    for z in range(1, 80):
        killed(z, 20)
    print("Verified swaps, reflection, one-step and ladder recurrences")
