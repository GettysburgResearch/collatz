"""Standalone checks of the arithmetic in PeriodicMasks.md."""

from collections import defaultdict
from fractions import Fraction
from math import prod
from random import Random


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def interval(n, starts):
    # Take one launch per distinct terminal value within the target band.
    groups = defaultdict(dict)
    multiplier = [Fraction(3**q, 1 << n) for q in range(n+1)]
    for x in starts:
        y, q, row = x, 0, [0]
        for _ in range(n):
            q += y % 2
            y = shortcut(y)
            row.append(q)
        groups[q][y] = (x, row)
    Y = 2*n + 2
    checked = 0
    for group in groups.values():
        records = list(group.values())
        if max(group)-min(group) > multiplier[records[0][1][-1]]:
            continue
        chosen = [x for x, _ in records]
        D = max(chosen)-min(chosen)
        if D <= Y:
            continue
        checked += 1
        survivors = []
        for x, row in records:
            y = x
            for i, q in enumerate(row[1:], 1):
                y = shortcut(y)
                m = Fraction(3**q, 1 << i)
                if m*D <= Y:
                    assert 0 <= y-m*x <= Fraction(i, 2)
                    break
            else:
                assert 0 <= y/m-x < Fraction(D, 4)
                survivors.append(x)
        if survivors:
            assert 2*(max(survivors)-min(survivors)) <= D
    return checked


def block_repeats(p, L):
    # Exact inverse lift of all length-p words repeated L times.
    all_rows = [(0, 0)]
    for i in range(p):
        all_rows += [(q+1, 3*c+(1 << i)) for q, c in all_rows]
    classes = defaultdict(list)
    for q, c in all_rows:
        # Solve T**p(X) = X modulo 2**(p*(L-1)).
        modulus = 1 << (p*L)
        x = c*pow((1 << p)-3**q, -1, modulus) % modulus
        x += modulus
        orbit = [x]
        for _ in range(L):
            y = orbit[-1]
            for _ in range(p):
                y = shortcut(y)
            assert y << p == 3**q*orbit[-1]+c
            orbit.append(y)
        classes[q].append(orbit)
    checked = 0
    for q, group in classes.items():
        if 3**q < 1 << p:
            continue
        for a, b in zip(sorted(group), sorted(group)[1:]):
            diff = [x-y for x, y in zip(a,b)]
            u = [t-s for s, t in zip(diff,diff[1:])]
            assert u[0] % (1 << (p*(L-1))) == 0
            assert all((t << p) == s*3**q for s, t in zip(u, u[1:]))
            if abs(u[0]) < 1 << (p*(L-1)):
                assert len(set(diff)) == 1
            checked += 1
    return checked


def recurrence():
    rng = Random(734)
    periods = [5, 7, 11, 13, 17, 19]
    tables = [[rng.randrange(-100, 100) for _ in range(p)] for p in periods]
    L = 400
    R = sum(periods)
    assert prod(periods) > L
    diff = [sum(t[j % len(t)] for t in tables) for j in range(L+1)]
    Q = [1]
    for p in periods:
        Q = [a-b for a, b in zip(Q+[0]*p, [0]*p+Q)]
    assert len(Q) == R+1
    assert sum(map(abs, Q)) <= 2**R
    P = [sum(diff[j-i]*Q[i] for i in range(min(j,R)+1)) for j in range(L+1)]
    assert not any(P[R:])
    recon = P[:]
    for p in periods:
        for j in range(p, L+1):
            recon[j] += recon[j-p]
    assert recon == diff
    return R, prod(periods)


if __name__ == "__main__":
    checked = sum(interval(22, (a, b)) for a, b in [(808273, 808224)]
                  + [(x, 1179584) for x in range(1179632, 1179643)])
    assert checked > 0
    print("nontrivial interval families", checked)
    print("ordinary periodic comparisons", sum(block_repeats(p, 6) for p in range(3, 13)))
    print("formal recurrence order and joint period", recurrence())
