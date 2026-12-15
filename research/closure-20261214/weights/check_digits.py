"""Finite combinatorial checks for DIGITS.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_exit import benchmark, step


def direct(Y, u):
    ans = {}
    for x in range(1, Y):
        v, t, D, high = x, 0, 0, -1
        while 2 < v < Y and v != u:
            high = max(high, D)
            D += 22-35*(v % 2)
            t += 1
            v = step(v)
            assert t < Y
        if v == u and D > high:
            ans[x] = (t, D)
    return ans


def suffix_check(Y, u, d, h):
    arrivals = direct(Y, u)
    expected = Counter()
    actual = Counter()
    for x, (t, D) in arrivals.items():
        if t < d:
            continue
        v = x
        bits = []
        for j in range(d):
            bits.append(v % 2)
            v = step(v)
        expected[tuple(bits), x % 3**h] += 1
    for w in product((0, 1), repeat=d):
        q = sum(w)
        scores = [0]
        offset = F(0)
        for e in w:
            scores.append(scores[-1]+22-35*e)
            offset = (3**e*offset+e)/2
        for z, (t, D) in arrivals.items():
            if D+scores[-1] <= max(scores[:-1]):
                continue
            x = z
            for e in reversed(w):
                if e and x % 3 != 2:
                    break
                x = (2*x-1)//3 if e else 2*x
                if x >= Y:
                    break
            else:
                assert (t+d, D+scores[-1]) == arrivals[x]
                r = x % 3**h
                assert (z-offset-F(3**q*r, 2**d)).numerator % 3**(q+h) == 0
                actual[w, r] += 1
    assert actual == expected


def slopes(w):
    a = m = F(1)
    for e in w:
        a *= F(3**e, 2)
        m = max(a, m)
    return a, m


def survival(t, r):
    s = F(0)
    tails = [slopes(v)[1] for v in product((0, 1), repeat=r)]
    for w in product((0, 1), repeat=t):
        a, m = slopes(w)
        s += sum(min(1, m/(a*b)) for b in tails)/m
    assert s/2**(t+r) == benchmark(t+r)


if __name__ == '__main__':
    cases = 0
    for Y in (65, 257, 1024):
        for u in (3, 4, 5, 7, 13, 27, 53):
            for d in range(1, 5):
                suffix_check(Y, u, d, 3)
                cases += 1
    for r in range(6):
        for t in range(6):
            survival(t, r)
    print(cases, 'record cone checks and 36 survival identities passed')
