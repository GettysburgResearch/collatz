"""Finite checks for the sparse address and local peak-loss formulas."""
from fractions import Fraction as F
from itertools import combinations
from math import prod


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def factor(x):
    return F(3*x+1, 3*x) if x % 2 else F(1)


def full_graph(Y, r):
    top = {}
    for x in range(1, Y):
        v = x
        f = F(1)
        for j in range(r):
            f *= factor(v)
            v = step(v)
            if v >= Y:
                top[v] = max(top.get(v, F(1)), f)
                break
    return prod(top.values(), start=F(1))


def tree(y, Y):
    """Return cumulative maxima in the tree ending at y."""
    row, maxima = [(y, F(1))], [F(1)]
    while row:
        nxt = []
        for v, f in row:
            if 2*v < Y:
                nxt.append((2*v, f))
            p = (2*v-1)//3
            if v % 3 == 2 and p < Y:
                nxt.append((p, factor(p)*f))
        if nxt:
            maxima.append(max(maxima[-1], max(f for _, f in nxt)))
        row = nxt
    return maxima


def reachable(y, r, q):
    if q == 0:
        return True
    if q > r:
        return False
    if y % 3 == 2 and reachable((2*y-1)//3, r-1, q-1):
        return True
    return reachable(2*y, r-1, q)


def inspect(k, r, marked):
    n = 6*k+2
    b = n//2
    A = tree(n, n)
    if not marked:
        assert len(A)-1 < r
    a_short = A[min(r, len(A)-1)]
    x, j, score, beta = b, 0, F(1), F(0)
    witness = False
    while 1 < x < n:
        j += 1
        assert j < n
        score *= factor(x)
        beta = (3*beta+1)/2 if x % 2 else beta/2
        x = step(x)
        if x < n and x % 3 == 2 and beta <= F(1, 4):
            p = (2*x-1)//3
            assert step(p) == x
            assert 1-score/factor(p) >= F(1, 4*x)
            if factor(p) >= score*A[-1]:
                witness = True
    actual, short = A[-1], a_short
    if x != 1:
        assert x != n  # no new cycle in the test range
        B = tree(x, n)
        actual = min(actual, B[-1]/score)
        if j < r:
            old = B[min(r, len(B)-1)]
            addition = A[min(r-j-1, len(A)-1)]*score
            short *= old/max(old, addition)
        if len(A)-1+j+1 <= r and len(B)-1 <= r:
            assert short == actual
    if witness:
        assert actual == A[-1] and short == a_short
    if k < 80:
        assert short == full_graph(n, r) / full_graph(n+1, r)
    if not marked:
        assert actual <= a_short
    return actual != short, witness


if __name__ == '__main__':
    print('K   marked   distinct losses   full cancellation witnesses')
    for r in range(1, 13):
        K = 2**r
        q = 0
        while 3**(q+1) <= K:
            q += 1
        m = 3**q
        E = {sum(3**i*pow(2, -s, m) for i, s in enumerate(S)) % m
             for S in combinations(range(1, r+1), q)}
        nmarked = nchange = nhit = 0
        for k in range(K, 2*K):
            n = 6*k+2
            marked = n % m in E
            assert marked == reachable(n, r, q)
            change, hit = inspect(k, r, marked)
            nmarked += int(marked)
            nchange += int(change)
            nhit += int(hit)
        print(K, nmarked, nchange, nhit)
