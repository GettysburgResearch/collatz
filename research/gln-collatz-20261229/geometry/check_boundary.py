"""Exact finite checks of TritBoundary and TritMix. Python 3, no dependencies.

Optional --lp N runs a numerical diagnostic through depth N using SciPy.
"""
from fractions import Fraction as Q
from collections import defaultdict
from itertools import product
import sys


def F(x, a, modulus):
    return (3*x+1) * pow(2, -a, modulus) % modulus


def chi(x):
    return (x % 3) - 1


def K_column(x, modulus):
    # K of the depth m-1 indicator at x on the depth m ring.
    period = 2 * modulus // 3
    values = [Q(0)] * modulus
    for a in range(1, period + 1):
        values[F(x, a, modulus)] += Q(3, 2**a) / (1-Q(1, 2**period))
    return values


def check_columns():
    for m in range(1, 5):
        M = 3**m
        total = [Q(0)] * M
        for x in range(M//3):
            column = K_column(x, M)
            assert sum(column) == 3
            total = [a+b for a, b in zip(total, column)]
            if m > 1:
                smaller = K_column(x % (M//9), M//3)
                lift = [K_column(x % (M//9) + j*(M//9), M) for j in range(3)]
                assert all(sum(w[y] for w in lift) == smaller[y % (M//3)]
                           for y in range(M))
        assert total == [1 + chi(y) for y in range(M)]
    print("K1, centered projection and integral verified through depth 4")


def phi(x):
    y, a = 3*x+1, 0
    while y % 2 == 0:
        y //= 2
        a += 1
    return y, a


def check_fine_counts():
    for n, m, s in [(2, 1, 6), (3, 3, 8), (5, 2, 9)]:
        M = 3**(n+m)
        P = defaultdict(int)
        for word in product(range(1, s+1), repeat=n):
            if sum(word) != s:
                continue
            clock = z = 0
            for j, g in enumerate(word):
                clock += g
                z = (z + 3**j * pow(2, -clock, M)) % M
            P[z] += 1
        for y in range(3, 3*M, 2):
            counts = [0]*3**m
            def visit(v, d, time):
                if d == 0:
                    if time == s:
                        counts[v % 3**m] += 1
                    return
                for a in range(1, s-time-d+2):
                    x, rem = divmod((v << a)-1, 3)
                    if rem == 0:
                        assert phi(x) == (v, a)
                        visit(x, d-1, time+a)
            visit(y, n, 0)
            assert counts == [P[(y-3**n * pow(2, -s, M)*r) % M]
                              for r in range(3**m)]
    print("Individual source classes at three finite clocks verified")


def numerical_lp(n):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    def col(m, r):
        return (3**m-1)//2 + r
    rows, cols, data = [], [], []
    b_eq = []
    def eq(values):
        for column, coefficient in values:
            rows.append(len(b_eq))
            cols.append(column)
            data.append(float(coefficient))
        b_eq.append(0.)
    eq([(0, 1)])
    for m in range(n):
        for x in range(3**m):
            eq([(col(m, x), 1)] +
               [(col(m+1, x+j*3**m), -1) for j in range(3)])
    M = 3**n
    D = 2*M//3
    for x in range(M//3):
        eq([(col(n-1, x), 1), (col(1, 2), 3./M), (col(1, 0), -3./M)] +
           [(col(n, F(x, a, M)), -3.*2.**(-a)/(1.-2.**(-D)))
            for a in range(1, min(D, 60)+1)])
    bounds = []
    for m in range(n+1):
        for x in range(3**m):
            r = x if x % 2 else x + 3**m
            weight = 1./r+(1.+m)**2/3**m
            bounds.append((-weight, weight))
    obj = np.zeros(len(bounds))
    obj[col(1, 2)], obj[col(1, 0)] = -1, 1
    result = linprog(obj, A_eq=coo_matrix((data, (rows, cols)),
                                         shape=(len(b_eq), len(bounds))),
                     b_eq=b_eq, bounds=bounds, method='highs')
    assert result.success, result.message
    print("depth", n, "floating proxy max B(chi)", -result.fun)


if __name__ == '__main__':
    check_columns()
    check_fine_counts()
    if len(sys.argv) == 3 and sys.argv[1] == '--lp':
        for depth in range(1, int(sys.argv[2])+1):
            numerical_lp(depth)
