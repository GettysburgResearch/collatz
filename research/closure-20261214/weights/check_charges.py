"""Exact checks for PEAK_CHARGES.md."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import log


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def factor(x, B):
    return F(3*x+1, 3*x) if x < B and x % 2 else F(1)


def masses(Y, B):
    heads = {}
    scores = {}
    maxima = defaultdict(lambda: F(1))
    for x in range(1, Y):
        p, v, j = F(1), x, 0
        while 1 < v < Y:
            p *= factor(v, B)
            v = step(v)
            j += 1
            assert j < Y  # Only the standard cycle on these tests.
        if v == 1:
            continue
        heads[x], scores[x] = v, p
        maxima[v] = max(maxima[v], p)
    total = F(1)
    for p in maxima.values():
        total *= p
    return total, heads, scores, maxima


def check_jumps(B, Ymax):
    old, heads, scores, maxima = masses(3, B)
    assert old == 1
    for n in range(3, Ymax):
        new, h, s, m = masses(n+1, B)
        if n % 2:
            assert new == old * factor(n, B)
        elif n % 3 != 2:
            assert new == old
        else:
            k = (n-2)//6
            a, b = 4*k+1, 3*k+1
            assert heads[a] == n
            loss = maxima[n]
            if b in heads:
                loss = min(loss, maxima[heads[b]]/scores[b])
            assert old == new * loss
            if k % 2:
                assert loss >= factor(a, B)
            if k % 4 == 2:
                assert loss == 1
        if n >= B:
            assert new <= old
        old, heads, scores, maxima = new, h, s, m


def frontiers(v, r, A=F(1), beta=F(0), cap=F(3, 2)):
    """List upper endpoints and intercepts of all viable inverse words."""
    yield cap, beta
    if not r:
        return
    if A/2 > 1:
        yield from frontiers(2*v, r-1, A/2, beta, min(cap, A/2))
    if v % 3 == 2:
        yield from frontiers((2*v-1)//3, r-1, 3*A/2, beta+A/2,
                             min(cap, 3*A/2))


def expand_by_words(r):
    """Independent legality check via the final trit congruence."""
    answer = defaultdict(set)
    for i in range(r+1):
        for bits in product((0, 1), repeat=i):
            A, beta, cap = F(1), F(0), F(3, 2)
            for e in bits:
                beta += e*A/2
                A *= F(3**e, 2)
                cap = min(cap, A)
            if cap <= 1:
                continue
            m = 3**sum(bits)
            a = beta.numerator * pow(beta.denominator, -1, m) % m
            for z in range(a or m, 3**r+1, m):
                answer[z].add((cap, beta))
    return answer


def log_basis(v):
    n, d = v.numerator, v.denominator
    a, b = 0, 0
    while n > 1:
        n, rem = divmod(n, 3)
        assert rem == 0
        b += 1
    while d > 1:
        d, rem = divmod(d, 2)
        assert rem == 0
        a -= 1
    return a, b


def baseline(r):
    coeff = defaultdict(F)
    other = expand_by_words(r)
    for z in range(1, 3**r+1):
        envelope = set(frontiers(z, r))
        assert envelope == other[z]
        bound, value = F(3, 2), F(0)
        for cap, beta in sorted(envelope, reverse=True):
            coeff[bound] += value
            coeff[cap] -= value
            bound, value = cap, max(value, beta)
        coeff[bound] += value
    return tuple(sum(v*log_basis(k)[i] for k, v in coeff.items())/3**r
                 for i in (0, 1))


if __name__ == '__main__':
    for cutoff in (5, 16, 63, 512):
        check_jumps(cutoff, 192)
    assert baseline(1) == (-F(1, 6), F(1, 6))
    print('r   coefficient of log 2   coefficient of log 3   J_r')
    for r in range(1, 9):
        a, b = baseline(r)
        print(r, a, b, a*log(2)+b*log(3))
