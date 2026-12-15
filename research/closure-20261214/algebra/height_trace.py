"""Exact finite checks of HEIGHT_TRACE.md. All masses have common denominator 2^t."""
from collections import Counter
from functools import cache


def children(x):
    yield 2*x, 0
    if x % 3 == 2:
        yield (2*x-1)//3, 1


@cache
def strict(z, n, h):
    """End counts by state and number of ones for a strict first passage."""
    if n == 0:
        return Counter({(z, 0): 1}) if h == 0 else Counter()
    prev = {(z, 0): 1}
    for i in range(1, n+1):
        nxt = Counter()
        for (x, q), c in prev.items():
            for y, b in children(x):
                j = q+b
                if 22*i > 35*j and (2*j-i == h if i == n else 2*j-i < h):
                    nxt[y, j] += c
        prev = nxt
    return prev


def verify(z, n):
    # Actual words, then convolution of weak minima with strict paths.
    nodes = [(z, 0, 0, 0, -1)]
    table = []
    arrivals = []
    for t in range(n+1):
        cuts, hits = [], Counter()
        nxt = []
        for x, q, md, mr, prev in nodes:
            r, d = 2*q-t, 22*t-35*q
            if d == md:
                cuts.append((x, q, mr))
            if r > prev and t:
                hits[x, q] += 1
            for y, b in children(x):
                nxt.append((y, q+b, min(md, d+22-35*b), max(mr, r+2*b-1), mr))
        table.append(cuts)
        arrivals.append(hits)
        nodes = nxt
    for h in range(1, 7):
        for t in range(h, n+1, 2):
            expected = Counter({(x, q): c for (x, q), c in arrivals[t].items()
                                if 2*q-t == h})
            via_cut = Counter()
            for i in range(t):
                for x, q, m in table[i]:
                    if m < h:
                        for (y, j), c in strict(x, t-i, h-2*q+i).items():
                            via_cut[y, q+j] += c
            via_cut.update(exact_last(z, t, h))
            assert via_cut == expected
        # Joint barrier telescope with three real intercept tests: 1, beta, beta^2.
        prev = [(z, 0, 0)]
        for i in range(1, n+1):
            nxt, finished = [], Counter()
            change, old, new = [0]*3, [0]*3, [0]*3
            for x, q, beta in prev:
                a = 3**q
                ok = x % 3 == 2 and 22*i > 35*(q+1)
                for k in range(3):
                    # beta stores numerator with denominator 2^(i-1).
                    old[k] += 2*a*(2*beta)**k
                    change[k] += a*(3*int(ok)*(2*beta+a)**k - (2*beta)**k)
                for y, b in children(x):
                    j = q+b
                    if 22*i <= 35*j:
                        continue
                    bb = 2*beta+a*b
                    assert bb == z*2**i-3**j*y
                    for k in range(3):
                        new[k] += 3**j*bb**k
                    if 2*j-i == h:
                        finished[y, j] += 1
                    else:
                        nxt.append((y, j, bb))
            assert finished == strict(z, i, h)
            assert all(old[k]+change[k] == new[k] for k in range(3))
            prev = nxt


def exact_last(z, n, h):
    # Require D to end at a weak minimum, tracking the final score minus the minimum.
    pool = [(z, 0, 0)]
    for i in range(1, n+1):
        pool = [(y, q+b, max(0, excess+22-35*b))
                for x, q, excess in pool for y, b in children(x)
                if (2*(q+b)-i == h if i == n else 2*(q+b)-i < h)]
    return Counter((x, q) for x, q, excess in pool if excess == 0)


if __name__ == '__main__':
    for target in range(1, 61):
        verify(target, 15)
    print("joint barriers and minimum cut verified, 60 targets, heights 1-6, lengths 1-15")

