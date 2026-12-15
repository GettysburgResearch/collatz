"""Exact finite terminal-weight checks for OVERLAP. No density inputs."""
from collections import defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import product


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def check_orbits():
    for x in range(1, 201):
        y, c, total = x, F(1), F(0)
        for _ in range(250):
            total += c/y
            if y % 2:
                c *= F(3*y, 3*y+1)
            y = step(y)
        assert total <= 8 and y <= 2


def pre(y, e):
    return F(2*y-e, 3**e)


@cache
def real(y, n):
    if not n:
        return F(1+(y < 10)) if y > 0 else F(0)
    return sum(real(pre(y, e), n-1)/3**e for e in [0, 1])


def check(N, n):
    # Propagate terminal trit weights on positive units from grade 0.
    h = [{x: F(x+5) for x in range(1, N+1) if x % 3}]
    s = sum(real(x, 0)*v for x, v in h[0].items())
    for _ in range(n):
        nxt = defaultdict(F)
        for x, v in h[-1].items():
            nxt[step(x)] += F(3**(x % 2), 2)*v
        h.append(nxt)

    mismatch = F(0)
    for t in range(1, n+1):
        agree = direct = F(0)
        seen = set()
        for y, v in h[t].items():
            wy = v*real(y, t)
            for w in product((0, 1), repeat=t):
                x = y
                for bit in w:
                    x = pre(x, bit)
                if x not in h[0]:
                    continue
                assert x not in seen
                seen.add(x)
                a = 3**sum(w)
                prob_r = real(x, 0)/a/real(y, t)
                prob_z = F(a, 2**t)*h[0][x]/v
                term = wy*prob_r*prob_z
                assert term*2**t == real(x, 0)*h[0][x]
                agree += term
                opposite = 1-w[0]
                other = h[t-1].get(pre(y, opposite), F(0))
                direct += term*F(3**opposite, 2)*other/v
        assert seen == set(h[0]) and agree*2**t == s
        rhs = F(0)
        for x, v in h[0].items():
            u = x
            for _ in range(t-1):
                u = step(u)
            a = F(3**(u % 2), 2)*h[t-1][u]/h[t][step(u)]
            rhs += real(x, 0)*v*(1-a)
        assert direct*2**t == rhs
        mismatch += direct/agree
    print("terminal height cap, dates, mean fresh-bit mismatch", N, n, float(mismatch/n))


if __name__ == "__main__":
    check_orbits()
    check(32, 9)
    check(71, 8)

