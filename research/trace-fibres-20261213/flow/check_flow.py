"""Exact finite checks for BLOCK.md and FLOW.md. Python 3.10 or later."""

from collections import Counter
from fractions import Fraction


def verify(ok, *info):
    if not ok:
        raise ValueError(info)


def rep(u, d, j=0):
    q = 3**d
    z = pow(2, j, q) * u % q
    verify(z % 3, u, d, j)
    return (z if z % 2 else z+q), d


def advance(state):
    a, d = state
    if a % 2:
        verify(d > 0, state)
        return (a+3**(d-1))//2, d-1
    return a//2, d


def after(state, length):
    for _ in range(length):
        state = advance(state)
    return state


def terminal(state):
    elapsed = 0
    while state[1] or state[0] % 2 == 0:
        state = advance(state)
        elapsed += 1
    return elapsed, state[0]


def check_shifted():
    tests = 0
    for d in range(3, 9):
        for u in range(1, 3**d):
            if not u % 3:
                continue
            for j in range(3):
                initial = rep(u, d, j)
                t, y = terminal(initial)
                for h in range(d-j):
                    a, l = after(initial, h+j)
                    verify((2**h*a-u) % 3**l == 0, u, d, j, h, a, l)
                    t1, y1 = terminal((a, l))
                    verify((t1+h+j, y1) == (t, y), initial, h)
                    for k in range(min(3, l)):
                        m = l-k
                        a1, _ = rep(u, m, -h)
                        verify((a1-a) % 3**m == 0, a, a1, m)
                        c = (a1-a)//3**m
                        verify(0 < a1 < 2*3**m and
                               Fraction(a1, 3**m) ==
                               3**k*Fraction(a, 3**l)+c, a, l, a1, m)
                        tests += 1
    return tests


def check_cross():
    tests = 0
    d, r = 7, 3
    for u in range(1, 3**5):
        if not u % 3:
            continue
        for delta in range(3**(d-r)):
            v = u + delta*3**r
            for j, k in [(0, 0), (1, 2), (2, 0)]:
                x0, x1 = rep(u, d, j), rep(v, d, k)
                for h in range(d-r):
                    a, l = after(x0, j+h)
                    b, l1 = after(x1, k+h)
                    if l1 != l or l <= r:
                        continue
                    verify((b-a) % 3**r == 0, u, delta, j, k, h)
                    z = (b-a)//3**r
                    verify((2**h*z-delta) % 3**(l-r) == 0,
                           u, delta, h, a, b)
                    tests += 1
    return tests


def check_clock():
    tests = 0
    for d in range(2, 9):
        counts = Counter()
        inverse = Counter()
        q = 3**d
        for a in range(1, 2*q, 2):
            if a % 3:
                elapsed, y = terminal((a, d))
                counts[elapsed, y] += 1
        for b in range(1, 2*q, 2):
            if not b % 3:
                continue
            t, y = terminal((b, d-1))
            g = 1
            while (a := 2**g*b-q//3) < 2*q:
                if a > 0:
                    inverse[t+g, y] += 1
                g += 1
        verify(counts == inverse, d, counts-inverse, inverse-counts)
        tests += sum(counts.values())
    return tests


if __name__ == '__main__':
    print('shifted state tests', check_shifted())
    print('cross-family tests', check_cross())
    print('clock tests', check_clock())
