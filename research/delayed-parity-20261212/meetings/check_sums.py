"""Exact finite tests for ROW_FOURIER, POWER and SUMS.

Displacement rows, strict cut majorants, and integer-sum histograms
are rational or integral. No asymptotic estimates are tested.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb

from check_clocks import T, require


def states(x, n):
    a = [x]
    for _ in range(n):
        a.append(T(a[-1]))
    return a


def cut(a):
    s = [0]
    for x in a[:-1]:
        s.append(s[-1] + 11 - 20*(x % 2))
    return max(range(len(s)), key=lambda j: s[j])


def rows(z, n):
    parents = [(z,)]
    for _ in range(n+1):
        yield parents
        new = []
        for w in parents:
            y = w[0]
            new.append((2*y,) + w)
            if y % 3 == 2:
                new.append(((2*y-1)//3,) + w)
        parents = new


def strict(w):
    return cut(w) == len(w)-1


def cell(w):
    t = len(w)-1
    q = sum(x % 2 for x in w[:-1])
    R = F(2**t, 3**q)
    return q, R, F(w[0], 1)/R


def fourier_rows():
    trials = 0
    for z in range(1, 31):
        predicted = Counter({(0, F(z)): F(1)})
        for t, paths in enumerate(rows(z, 11)):
            actual = Counter()
            new = Counter()
            for w in paths:
                if not strict(w):
                    continue
                q, R, u = cell(w)
                actual[q, u] += 1/R
                new[q, u] += 1/(2*R)
                if 20*(q+1) < 11*(t+1):
                    # Half the old mass plus the signed trit discrepancy.
                    new[q+1, u] += 1/(2*R)
                    new[q+1, u] -= 1/(2*R)
                    if w[0] % 3 == 2:
                        new[q+1, u-1/(2*R)] += 3/(2*R)
            for key in set(predicted) | set(actual):
                require(predicted[key] == actual[key])
                trials += 1
            predicted = new
    return trials


def joins():
    trials = repeats = 0
    for y in range(1, 100):
        for n, paths in enumerate(rows(y, 11)):
            for w in paths:
                i = cut(w)
                require(strict(w[:i+1]))
                scores = [sum(11-20*(x % 2) for x in w[i:j])
                          for j in range(i, n+1)]
                require(max(scores) == 0)
                z = w[i]
                q, R, _ = cell(w[:i+1])
                v = F(w[0], 1)/(z*R)
                p = F(1)
                for x in w[:i]:
                    if x % 2:
                        p *= F(3*x, 3*x+1)
                require(v == p)
                if y not in w[:-1]:
                    require(len(set(w)) == len(w))
                    require(states(z, n-i).index(y) == n-i)
                else:
                    require(y in states(y, n)[1:])
                    repeats += 1
                trials += 1
    return trials, repeats


def convolutions():
    trials = 0
    X = 16
    for r in (2, 3, 4):
        total = Counter(map(sum, product(range(1, X+1), repeat=r)))
        for n in (0, 1, 3, 6, 9):
            direct = Counter()
            by_input = {x: states(x, n) for x in range(1, X+1)}
            by_label = {}
            for x, path in by_input.items():
                if path[-1] not in path[:-1]:
                    by_label.setdefault(path[-1], []).append(x)
            for xs in product(range(1, X+1), repeat=r):
                w = [by_input[x] for x in xs]
                if len({a[-1] for a in w}) == 1 and all(
                        len(set(a)) == len(a) for a in w):
                    direct[sum(xs)] += 1
            assembled = Counter()
            for label in by_label.values():
                entries = Counter([0])
                for _ in range(r):
                    new = Counter()
                    for j, weight in entries.items():
                        for x in label:
                            new[(x+j) % (2*r*X)] += weight
                    entries = new
                assembled.update(entries)
            require(assembled == direct)
            for N in range(r, X+1):
                require(total[N] == comb(N-1, r-1))
                trials += 1
    return trials


def ratios():
    # For u = 3^phase (rational sample), check exact disintegration
    # of the product of grid weights at a tuple of logarithmic lifts.
    trials = 0
    for u in (F(1), F(4, 3), F(7, 3)):
        for r in (2, 3, 4):
            for js in product(range(-3, 2), repeat=r):
                a = [F(5+i, 9)*F(3)**j for i, j in enumerate(js)]
                b = [v/F(3)**js[0] for v in a]
                for i in range(r):
                    require(u*a[i]/sum(u*z for z in a) == b[i]/sum(b))
                trials += 1
    return trials


if __name__ == "__main__":
    print("Shifted rows", fourier_rows(), "cuts, repeats", joins(),
          "histograms", convolutions(), "ratios", ratios())
