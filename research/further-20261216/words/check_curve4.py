#!/usr/bin/env python3
"""Necessary tests for the four-polynomial square in CURVE4.md.

Only integer arithmetic is used. The upper bound gamma < 317/200 is
verified and the clock parameter appears in the scaled form 200 theta.
"""
from functools import lru_cache
from itertools import combinations, product

LO, HI = 200, 317
PAIRS = tuple(combinations(range(4), 2))


@lru_cache(None)
def common_bound(di, mi, dj, mj):
    return min(
        di, dj-mi-1,
        min(max(u*di, v*dj)-min(u*mi, v*mj) for u in range(1, 13)
            for v in range(1, 13))
    )


def orders(d, m=()):
    i = len(m)
    if i == 4:
        yield m
        return
    start = max(m[-1]+1 if i else 1, (LO*d[i]+HI-1)//HI)
    for z in range(start, d[i]+1):
        if i and (HI*(z-m[-1]) < LO*(d[i]-d[i-1]) or
                  (HI-LO)*(d[i]-d[i-1]) <
                  min(HI*(d[i]-z), LO*(d[i]-z)+(HI-LO)*m[-1])):
            continue
        if z == d[i] and any(x == y for x, y in zip(d, m)):
            continue
        yield from orders(d, m+(z,))


def possible_clock(d, m, q):
    # Every pair (u,v) denotes u <= v*(200 theta).
    rows = [(LO, 1), (-HI, -1)]
    rows += [(LO*x, y) for x, y in zip(d, m)]
    for i, j in PAIRS:
        rows += [(LO*(d[j]-d[i]), m[j]-m[i])]
        k = d[j]-m[i]-q[i][j]
        rows += [((HI-LO)*d[i]+LO*d[j]-HI*k, m[j]-k)]
    return (all(u <= 0 or v != 0 for u, v in rows) and
            all(u*y >= v*x for u, v in rows if v > 0
                for x, y in rows if y < 0))


def possible_real(d, m, q):
    monomial = [i for i in range(4) if m[i] == d[i]]
    critical = [i for i in range(4) if m[i]+1 == d[i] and q[i][i]]
    if len(critical) > 1 or (critical and monomial):
        return False
    if any(m[i] % 2 for i in critical):
        return False
    for i in monomial:
        real = 0
        for j in range(4):
            if i == j:
                continue
            w = q[i][j]
            e = d[j]-m[j]
            if 2*e < w or (j < i and e == 1 and w):
                return False
            real += min(w, 2*e-w)
        if real < 2-d[i] % 2:
            return False
    return True


def candidates(d, m):
    cap = [[0]*4 for _ in range(4)]
    for i, j in PAIRS:
        cap[i][j] = cap[j][i] = common_bound(d[i], m[i], d[j], m[j])
    if any(sum(cap[i]) < 2*m[i]-d[i] for i in range(4)):
        return
    q = [[0]*4 for _ in range(4)]
    for loops in product(*(range(min(x-y, (x-1)//2)+1) for x, y in zip(d, m))):
        a, b, c, e = [x-2*w for x, w in zip(d, loops)]
        for i, w in enumerate(loops):
            q[i][i] = w
        for u in range(min(a, b, cap[0][1])+1):
            for v in range(min(a-u, c, cap[0][2])+1):
                # The four valencies determine all other edges.
                z = a-u-v
                r = (b-u+c-v-e+z)//2
                values = (u, v, z, r, b-u-r, c-v-r)
                if not all(0 <= w <= cap[i][j] for (i, j), w in zip(PAIRS, values)):
                    continue
                for (i, j), w in zip(PAIRS, values):
                    q[i][j] = q[j][i] = w
                if any(sum(q[i])+q[i][i] != d[i] for i in range(4)):
                    raise ArithmeticError('edge counts')
                if possible_real(d, m, q) and possible_clock(d, m, q):
                    yield d, m, loops, values


def enumerate_candidates(limit=17):
    for d in combinations(range(1, limit+1), 4):
        if sum(d) % 2:
            continue
        for m in orders(d):
            yield from candidates(d, m)


if __name__ == '__main__':
    if not 3**200 < 2**317:
        raise ArithmeticError('clock constant')
    remaining = list(enumerate_candidates())
    print('Before the final divisibility argument:', remaining)
    expected = [
        ((1, 5, 11, 17), (1, 4, 9, 15), (0, 0, 2, 2), (0, 0, 1, 0, 5, 7))
    ]
    if remaining != expected:
        raise ArithmeticError('unexpected list')
