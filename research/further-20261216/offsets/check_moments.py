#!/usr/bin/env python3
"""Exact enumeration and moment checks for MOMENTS.md.

Only the standard Python library is needed. Each certificate line gives
the four degrees, four orders, ten pair counts, then an interpolation
witness. All tests use integers. Run from any directory.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import prod
from pathlib import Path
import json


LIMIT = 25
LO, HI = 200, 317
I = range(4)
PAIRS = tuple(combinations(I, 2))
ALL = tuple(combinations_with_replacement(I, 2))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


@lru_cache(None)
def common_bound(di, mi, dj, mj):
    return min(di, dj-mi-1,
               min(max(u*di, v*dj)-min(u*mi, v*mj)
                   for u in range(1, 13) for v in range(1, 13)))


def orders(d, m=()):
    i = len(m)
    if i == 4:
        if sum(d[:3]) >= 2*m[3]-d[3]:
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


def clock(d, m, q):
    # Each row (u,v) means u <= v * (200 theta).
    rows = [(LO, 1), (-HI, -1)] + [(LO*a, b) for a, b in zip(d, m)]
    for i, j in PAIRS:
        k = min(d[j]-m[i]-q[i][j], d[i]+d[j]-m[i]-m[j]+1)
        rows.extend([(LO*(d[j]-d[i]), m[j]-m[i]),
                     ((HI-LO)*d[i]+LO*d[j]-HI*k, m[j]-k)])
    return (all(v or u <= 0 for u, v in rows)
            and all(u*y >= v*x for u, v in rows if v > 0
                    for x, y in rows if y < 0))


def gap(d, m, q):
    p = sum(q[i][j] for i, j in ALL if j < 3)
    e = d[3]-m[3]
    g = e-q[3][3]
    for i in (1, 2):
        u = 2*(d[i]-q[i][3])-q[i][i]
        for k in range(1, 14):
            h = max(k*d[i]-m[3], e-d[i])
            r = (k+1)*m[i]-m[3]
            if r <= 0:
                continue
            if m[0] < r and m[0] > u+max(h, p+g):
                return False
            v = h+u+p+g
            for j in range(1, i+1):
                v += q[j-1][3]
                if min(m[j], r) > v:
                    return False
    return True


def real(d, m, q):
    e = [x-y for x, y in zip(d, m)]
    g = [e[i]-q[i][i] for i in I]
    anchors = [i for i in I if e[i] <= 1 and g[i] == 0]
    if len(anchors) > 1:
        return False
    if anchors and e[anchors[0]] == 0:
        i = anchors[0]
        required = 2-d[i] % 2
        for j in I:
            if i == j:
                continue
            w = q[i][j]
            if w > 2*e[j] or (j < i and e[j] == 1 and w):
                return False
            required -= min(w, 2*e[j]-w)
        if required > 0:
            return False
    prescribed = [None]*4
    for i in I:
        if g[i] == 0:
            if m[i] % 2 and q[i][i] % 2:
                return False
            prescribed[i] = (1, 0, 1-d[i] % 2)
        elif e[i] == 1 and anchors:
            if i < anchors[0]:
                prescribed[i] = (1, 0, m[i] % 2)
            else:
                prescribed[i] = (1, 1, 1-m[i] % 2)
    counts = [[0, 0, 0] for i in I]

    def valid(i):
        if prescribed[i] is not None:
            return tuple(counts[i]) == prescribed[i]
        a, b, c = counts[i]
        h = c+q[i][i] % 2
        return a % 2 == 1 and a+b-1+(h if m[i] % 2 else abs(h-1)) <= g[i]

    def visit(k):
        if k == 6:
            return valid(3)
        i, j = PAIRS[k]
        w = q[i][j]
        for v in product((0, 1), repeat=3):
            if sum(v) > w or (w-sum(v)) % 2:
                continue
            if v[0] and anchors and j == anchors[0] and e[i] == 1:
                continue
            for r in range(3):
                counts[i][r] += v[r]
                counts[j][r] += v[r]
            if (j != 3 or valid(i)) and visit(k+1):
                return True
            for r in range(3):
                counts[i][r] -= v[r]
                counts[j][r] -= v[r]
        return False

    return visit(0)


def candidates():
    for d in combinations(range(1, LIMIT+1), 4):
        if sum(d) % 2:
            continue
        for m in orders(d):
            cap = [[0]*4 for i in I]
            for i, j in PAIRS:
                cap[i][j] = cap[j][i] = common_bound(d[i], m[i], d[j], m[j])
            if any(sum(cap[i]) < 2*m[i]-d[i] for i in I):
                continue
            q = [[0]*4 for i in I]
            loops = [range(min(x-y, (x-1)//2)+1) for x, y in zip(d, m)]
            for l in product(*loops):
                a, b, c, f = [x-2*u for x, u in zip(d, l)]
                for i in I:
                    q[i][i] = l[i]
                for u in range(min(a, b, cap[0][1])+1):
                    for v in range(min(a-u, c, cap[0][2])+1):
                        z = a-u-v
                        r = (b-u+c-v-f+z)//2
                        values = (u, v, z, r, b-u-r, c-v-r)
                        if any(w < 0 or w > cap[i][j]
                               for (i, j), w in zip(PAIRS, values)):
                            continue
                        for (i, j), w in zip(PAIRS, values):
                            q[i][j] = q[j][i] = w
                        if any(sum(q[i])+q[i][i] != d[i] for i in I):
                            raise ArithmeticError('pair counts')
                        if gap(d, m, q) and real(d, m, q) and clock(d, m, q):
                            yield d+m+tuple(q[i][j] for i, j in ALL)


def exponents(m, cap, prefix=()):
    k = len(prefix)
    if k == 4:
        yield prefix
        return
    for r in range(cap//m[k]+1):
        yield from exponents(m, cap-m[k]*r, prefix+(r,))


def moment(u, s):
    return prod(a**b for a, b in zip(u, s))


def full_rank(points, jets):
    # Independent columns modulo a prime give independence over Q.
    prime = 65521
    pivots = {}
    for u in points:
        v = [moment(u, s) % prime for s in jets]
        for j in range(len(v)):
            if v[j] == 0:
                continue
            if j not in pivots:
                inv = pow(v[j], -1, prime)
                pivots[j] = [inv*a % prime for a in v]
                break
            v = [(a-v[j]*b) % prime for a, b in zip(v, pivots[j])]
    return len(pivots) == len(jets)


def verify(row, kind, points, relation):
    d, m, q = row[:4], row[4:8], row[8:]
    if not points or any(len(u) != 4 or any(type(z) != int or (z-u[0]) % 2
                                          for z in u) for u in points):
        return False
    charge = [min((u[i]+u[j])//2 for u in points) for i, j in ALL]
    degrees = [dot(d, u)//2-dot(charge, q) for u in points]
    H = max(degrees)
    if min(degrees) < 0:
        return False
    if kind in (1, 3):
        if degrees.count(H) != 1:
            return False
        top = degrees.index(H)
        jets = list(exponents(m, H))
        if kind == 1:
            return full_rank(points[:top]+points[top+1:], jets)
        selected = relation
        if len(selected) != len(points) or not selected[top]:
            return False
    elif kind in (2, 4):
        all_jets = list(exponents(m, H+m[0]))
        k = min(dot(m, s) for s in all_jets if dot(m, s) > H)
        jets = [s for s in all_jets if dot(m, s) <= k]
        if kind == 2:
            return full_rank(points, jets)
        target, selected = relation
        if len(selected) != len(points) or dot(m, target) != k:
            return False
        jets.remove(tuple(target))
        if not dot(selected, [moment(u, target) for u in points]):
            return False
    else:
        return False
    return (all(type(c) == int for c in selected)
            and all(dot(selected, [moment(u, s) for u in points]) == 0
                    for s in jets))


def main():
    if not (3**LO < 2**HI):
        raise ArithmeticError('clock upper bound')
    checked = set()
    counts = [0]*4
    for line in Path(__file__).with_name('moments.jsonl').read_text().splitlines():
        row, kind, points, relation = json.loads(line)
        if tuple(row) in checked or not verify(tuple(row), kind, points, relation):
            raise ArithmeticError(('invalid certificate', row))
        checked.add(tuple(row))
        counts[kind-1] += 1
    needed = set(candidates())
    if checked != needed:
        raise ArithmeticError(('coverage', needed-checked, checked-needed))
    print('Terminal degrees through', LIMIT, 'excluded')
    print('Moment certificates', len(needed), 'by type', counts)


if __name__ == '__main__':
    main()
