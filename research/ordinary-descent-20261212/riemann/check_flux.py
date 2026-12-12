"""Finite exact tests for FLUX, UNCORRECTED, TRACE_PHASE.

All source intervals below are bounded. Spectra, limits, and claims
of asymptotic domination are not tested by these finite calculations.
"""
from collections import defaultdict
from fractions import Fraction as Q


def step(x):
    assert x > 0 and x % 2 == 1
    m = 3*x+1
    g = (m & -m).bit_length()-1
    y = m >> g
    assert y % 2 == 1 and 2**g*y == m
    return y, g, Q(m-1, m)


def phi(t):
    return t*t/(1+t)


def energy(values):
    return sum(phi(t) for t in values.values())


def push(values, corrected):
    incoming = defaultdict(Q)
    losses = defaultdict(Q)
    entering = defaultdict(Q)
    for x, mass in values.items():
        y, _, coeff = step(x)
        edge = mass*coeff if corrected else mass
        incoming[y] += edge
        losses[x] += phi(mass) - phi(edge)
        entering[y] += phi(edge)
    merges = {y: phi(v) - entering[y] for y, v in incoming.items()}
    assert min(losses.values()) >= 0 and min(merges.values()) >= 0
    assert energy(incoming)-energy(values) == sum(merges.values())-sum(losses.values())
    return incoming


def check_words_and_flux(N, depth):
    f = {x: Q(1, x) for x in range(1, N, 2)}
    r = f
    states = {x: (x, 0, Q(0), Q(1)) for x in f}
    checks = 0
    for n in range(1, depth+1):
        f = push(f, True)
        r = push(r, False)
        fw, rw = defaultdict(Q), defaultdict(Q)
        for x, (y, L, V, U) in states.items():
            V += Q(2**L, 3**n)
            y, g, coeff = step(y)
            U *= coeff
            L += g
            states[x] = (y, L, V, U)
            A = Q(3**n, 2**L)
            beta = A*V
            assert y == A*x + beta
            assert U == x/(x+V) == 1-beta/y
            assert U*y*2**L == 3**n*x
            assert (2**L*y-(V*3**n)) % 3**n == 0
            fw[y] += A/y
            rw[y] += A/(y-beta)
            checks += 1
        assert fw == f and rw == r
        assert all(f[y] <= r[y] for y in f)
    return checks


def check_cycle_arrival(length, depth):
    # A finite directed cycle with independent rational inflows
    # checks the time offsets also for periods greater than one.
    initial = [Q(1, 1+2*j) for j in range(length)]
    arrivals = [[Q((3*t+7*j)%13, 11+t+j) for j in range(length)]
                for t in range(depth)]
    y = initial
    checks = 0
    for n in range(1, depth+1):
        y = [y[j-1]+arrivals[n-1][j] for j in range(length)]
        for j, mass in enumerate(y):
            assert mass == initial[(j-n) % length] + sum(
                arrivals[t][(j-n+t+1) % length] for t in range(n))
            checks += 1
    return checks


if __name__ == '__main__':
    print("Actual words and energies", check_words_and_flux(255, 16))
    print("Cyclic arrivals", sum(check_cycle_arrival(l, 18) for l in range(1, 11)))

