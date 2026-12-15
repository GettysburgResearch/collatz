"""Exact finite checks for UNIFORM_SIGN. Negative cycles test the lap algebra only."""
from fractions import Fraction
from itertools import product


def step(x):
    return (x if x % 2 == 0 else 3*x+1)//2


def path(x, n):
    values, surplus = [x], [0]
    for _ in range(n):
        surplus.append(surplus[-1]+2*(values[-1] % 2)-1)
        values.append(step(values[-1]))
    return values, surplus


def periodic_cuts():
    checks = 0
    for v in (1, -1, -5, -17):
        cycle = [v]
        while step(cycle[-1]) != v:
            cycle.append(step(cycle[-1]))
        length = len(cycle)
        n = 240*length
        cuts = [j for j in range(n//20, n//10+1) if j % length == 0]
        assert len(cuts) == n//(20*length)+1
        for z in cycle:
            x = z << (n//3)
            sites, b = path(x, 2*n)
            assert sites[n] in cycle
            _, lap = path(sites[n], length)
            for w in cuts:
                assert sites[n+w] == sites[n]
                assert b[n+w]-b[w] == b[n]-b[w]+(w//length)*lap[-1]
                checks += 1
    return checks


def intercepts():
    checks = 0
    for depth in range(1, 14):
        s = 0
        for word in product(range(2), repeat=depth):
            c = 0
            for i, bit in enumerate(word):
                c = (1+2*bit)*c+(bit << i)
            s += c
            if 11*depth > 20*sum(word):
                assert 2**depth > 3**sum(word)
            checks += 1
        # Fair-bit mean of the real intercept is depth/4, at exponent one.
        assert Fraction(s, 4**depth) == Fraction(depth, 4)
    return checks


if __name__ == "__main__":
    print(periodic_cuts(), "periodic cuts and", intercepts(), "intercept checks")
