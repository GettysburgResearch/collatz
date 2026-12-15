"""Checks for the finite operators and first arrivals in MIDDLE_SIGN.md."""
from collections import defaultdict
from fractions import Fraction


def next_odd(x):
    assert x > 0 and x % 2
    y = 3*x + 1
    return y // (y & -y)


def sign(x):
    value = 1 if x % 4 == 3 else -1
    assert (value == 1) == ((3*x+1) % 4 == 2)
    return value


def transfer(v, k):
    for _ in range(k):
        out = defaultdict(Fraction)
        for x, weight in v.items():
            out[next_odd(x)] += weight
        v = out
    return v


def check(n, high):
    init = {x: Fraction(1, x) for x in range(1, high+1, 2) if x >= n}
    middle = transfer(init, n)
    before = transfer({x: w*sign(x) for x, w in middle.items()}, n)
    after = transfer(before, 1)
    direct = defaultdict(Fraction)
    first = Fraction()
    for x, w in init.items():
        path = [x]
        for _ in range(2*n+1):
            path.append(next_odd(path[-1]))
        w *= sign(path[n])
        direct[path[-1]] += w
        direct[path[-2]] -= w
        if path[-1] == 1 and all(y != 1 for y in path[:-1]):
            first += w
    for y in set(direct) | set(before) | set(after):
        assert direct[y] == after[y] - before[y]
    assert first == direct[1] and sum(direct.values()) == 0
    return len(init)


def gap_table(G):
    # Geometric tails for the three residues are exact.
    for x in range(3):
        z = sum(Fraction(3, 2**g) for g in range(1, G+1)
                if (2**g*x-1) % 3 == 0)
        assert z/(1-Fraction(1, 2**G)) == x


if __name__ == "__main__":
    for i in range(1, 10):
        gap_table(2*i)
    print("signed trajectories", sum(check(n, 4096) for n in range(1, 17)))

