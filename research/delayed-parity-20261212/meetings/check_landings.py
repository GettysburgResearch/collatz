"""Exact controls for BARRIERS, WINDOWS and LANDINGS.

All clocks and weights in this script are finite and rational.
No asymptotic or sparsity theorem is being tested.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb

from check_clocks import T, at, require


def words(length):
    return product((0, 1), repeat=length)


def slope(w):
    return F(3**sum(w), 2**len(w))


def score(w):
    return 11*len(w)-20*sum(w)


def legal(w, y):
    for b in w[::-1]:
        if b == 1 and y % 3 != 2:
            return None
        y = (2*y-b)//3**b
    return y


def cuts():
    trials = 0
    for n in range(13):
        for w in words(n):
            i = max(range(n+1), key=lambda j: score(w[:j]))
            for j in range(n+1):
                strict = all(score(w[k:j]) > 0 for k in range(j))
                root = all(score(w[j:k]) <= 0 for k in range(j, n+1))
                require((i == j) == (strict and root))
            if i:
                require(slope(w[:i]) < 1)
            trials += 1
    return trials


def crossings():
    trials = 0
    for H in (F(3, 2), F(2), F(3), F(5)):
        for n in range(1, 10):
            stopped = []
            for j in range(1, n+1):
                for w in words(j):
                    if (slope(w) >= H
                            and all(slope(w[t:]) < H for t in range(1, j))):
                        stopped.append(w)
            total = sum(F(1, 3**sum(w)) for w in stopped)
            tilt = sum(F(3**sum(w), 4**len(w)) for w in stopped)
            require(H**2*total <= tilt <= 1)
            complete = sum(F(3**sum(w), 4**n) for w in words(n)
                           if max(slope(w[t:]) for t in range(n)) >= H)
            require(tilt == complete)
            trials += 1
    return trials


def classes():
    trials = 0
    for n in range(1, 10):
        for w in words(n):
            x = next(x for x in range(1, 2**n+1)
                     if all(at(x, j)[0] % 2 == b for j, b in enumerate(w)))
            end, q = at(x, n)
            require(legal(w, end) == x and q == sum(w))
            for j in (0, 1, 12):
                y = end + j*3**q
                require(legal(w, y) == x+j*2**n)
                require(at(x+j*2**n, n) == (y, q))
                trials += 1
    return trials


def hit(x, A, budget, positive=False):
    z, q = x, 0
    for t in range(budget+1):
        if z in A and (t or not positive):
            return z, t, q, F(x*3**q, 2**t*z)
        q += z % 2
        z = T(z)
    return None


def marks():
    trials = 0
    for A in ({1}, {2}, {1, 2, 5}, {4, 8, 13}, {2, 7, 11}):
        for n in range(9):
            actual = Counter()
            predicted = Counter()
            for b in A:
                for q in range(n+1):
                    predicted[b, q, F(1)] += F(comb(n, q), b*2**n)
                h = hit(b, A, n, True)
                if h:
                    y, t, g, v = h
                    for q in range(n-t+1):
                        predicted[y, g+q, v] -= F(comb(n-t, q), b*2**(n-t))
            for x in range(1, max(A)*2**n+1):
                h = hit(x, A, n)
                if h:
                    y, t, g, v = h
                    if t == n:
                        actual[y, g, v] += F(1, x)
                    else:
                        m = n-1-t
                        for q in range(m+1):
                            p = F(comb(m, q), 2**m)
                            predicted[y, g+q+1, v] -= p/(2*x)
                            if x % 3 == 2:
                                w = v*F(2*x-1, 2*x)
                                predicted[y, g+q+1, w] += 3*p/(2*x-1)
            for entry in set(predicted) | set(actual):
                require(predicted[entry] == actual[entry])
                trials += 1
    return trials


def change_of_target():
    trials = 0
    X = 1024
    B = set(range(1, 9))
    for A in ({1}, {1, 3, 12}, {5, 8, 16}, {1, 12, 55, 141}):
        for x in range(1, X+1):
            y = hit(x, A, 500)
            z, n, q, v = hit(x, B, 500)
            if y and y[1] < n:
                continue
            new = hit(z, A, 500)
            if not new:
                require(y is None)
                continue
            dest, h, j, w = new
            require(y == (dest, n+h, q+j, w*v))
            require(F(X*3**q, 2**n*z)*w == F(X*3**(q+j), 2**(n+h)*dest))
            trials += 1
    return trials


if __name__ == "__main__":
    print("Strict cuts", cuts(), "crossings", crossings(),
          "classes", classes(), "marked rows", marks(),
          "changes of target", change_of_target())
