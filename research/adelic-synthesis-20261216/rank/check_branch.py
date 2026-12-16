"""Exact finite checks of BRANCH §§1–2 and the aligned branch arithmetic.

Run with python3 check_branch.py. This script supplies no asymptotic input.
"""
from itertools import product
from collections import Counter
from math import prod


def demand(ok):
    if not ok:
        raise ValueError("finite identity failed")


def vp(x, p):
    if x == 0:
        raise ValueError("need nonzero argument")
    k = 0
    while x % p == 0:
        k, x = k + 1, x // p
    return k


def affine(word):
    a, c = 0, 0
    for j, u in enumerate(word):
        c = 3**u * c + (u << j)
        a += u
    return a, c


def check_words():
    checks = 0
    for h in range(1, 10):
        for word in product(range(2), repeat=h):
            a, c = affine(word)
            demand(0 <= c <= 3**h - 2**h)
            b = 2**h + 2*c - 3**a
            demand(b % 2 and abs(b) <= 3**(h+1))
            # Exactly one starting residue gives an integral endpoint.
            valid = (-c * pow(3**a, -1, 2**h)) % 2**h
            for start in (valid, valid + 2**h):
                x = start
                for u in word:
                    demand(u == x % 2)
                    x = (3**u * x + u) // 2
                demand((x << h) == 3**a * start + c)
                demand(((2*x+1) << h) - 3**a * (2*start+1) == b)
            checks += 1
    return checks


def pivots(rows, b, c):
    """Greedy binary split. A pivot chooses B or C-B in the stacked table."""
    remaining = list(rows)
    inds, cols = [], []
    while len(remaining) > 1:
        for j in range(len(b[0])):
            left = [i for i in remaining if b[i][j] == 0]
            right = [i for i in remaining if b[i][j] != 0]
            if left and right:
                if len(left) < len(right):
                    inds.append(left[0])
                    cols.append([v[j] - u[j] for u, v in zip(b, c)])
                    remaining = right
                else:
                    inds.append(right[0])
                    cols.append([u[j] for u in b])
                    remaining = left
                break
        else:
            raise ValueError("rows must be different")
    return inds, cols


def check_squares():
    count = Counter()
    d = 3
    for launch in range(2, 701):
        x = [launch]
        for _ in range(100):
            y = x[-1]
            x.append((3**(y % 2) * y + y % 2) // 2)
        for step in (1, 3, 5):
            for p, k in ((2, 1), (3, 8), (5, 8), (101, 1)):
                q = p**((k+d)//(d+1))
                lags = range(0, 10*step, step)
                times = [t for t in range(30)
                         if all((2*x[t+j]+1) % q for j in lags)]
                b = [[2*x[t+j+1]-x[t+j] for t in times] for j in lags]
                c = [[2*x[t+j]+1 for t in times] for j in lags]
                for u, v in zip(b, c):
                    demand(all(a == 0 or a == z for a, z in zip(u, v)))
                unique = {tuple(a != 0 for a in u): i for i, u in enumerate(b)}
                if len(unique) <= 2**d:
                    continue
                ix, cols = pivots(unique.values(), b, c)
                demand(len(ix) > d)
                demand(all(cols[j][ix[i]] == 0
                           for i in range(d+1) for j in range(i)))
                diagonal = prod(cols[i][ix[i]] for i in range(d+1))
                demand(vp(diagonal, p) < k)
                count[p] += 1
    demand(len(count) == 4)
    return dict(count)


if __name__ == "__main__":
    print("branch words checked", check_words())
    print("triangular determinant checks by prime", check_squares())
