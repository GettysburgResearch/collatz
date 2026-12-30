"""Exact finite checks for Cuts and Extensions, using only standard Python."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations

from check_isolation import T, step


def reroute():
    checked = 0
    for a in range(5):
        for b in range(-8, 9):
            x, y = (a, b), (a+1, 3*b+1)
            for odd, h, d in ((0, 2, 2), (0, 2, 1), (1, 1, -1), (1, 0, -1)):
                bit = (x[1] + odd) % 2
                x, y = step(x, bit), step(y, bit)
                assert y[0] == x[0]+h
                assert y[1] == 3**h*x[1]+d
            checked += 1
    print("Rerouted forced last moves", checked)


def walk(rows, depth):
    # Keep the occurrences of a cut at shorter prefix lengths.
    cuts = defaultdict(Q)
    certificates = {}
    pairs = defaultdict(Q)
    missing = defaultdict(Q)
    keys = tuple(combinations(range(len(rows)), 2))
    for t in range(depth+1):
        prev, cuts = cuts, defaultdict(Q)
        pp, pairs = pairs, defaultdict(Q)
        missing = defaultdict(Q)
        for z in range(1 << t):
            state = list(rows)
            for j in range(t):
                state = [step(r, z >> j & 1) for r in state]
            if len(set(state)) == 2:
                cut = tuple(int(s != state[0]) for s in state)
                if cut not in certificates:
                    certificates[cut] = (t, z)
                i = cut.index(1)
                cuts[cut] += Q(abs(state[i][0]-state[0][0]), 1 << t)
            for i, j in keys:
                mass = Q(abs(state[i][0]-state[j][0]), 1 << t)
                pairs[i, j] += mass
                if len(set(state)) > 2:
                    missing[i, j] += mass
        for c in prev:
            assert cuts[c] >= prev[c]
        for i, j in keys:
            assert pairs[i, j] >= pp[i, j]
            assert pairs[i, j] == (missing[i, j] +
                sum(v for c, v in cuts.items() if c[i] != c[j]))
    print("Rows", rows, "date", depth, "certificates", len(certificates))
    for c, (t, z) in sorted(certificates.items()):
        for y in (17, 99, 317):
            states = [T(3**a*((1 << t)*y+z)+b, t) for a, b in rows]
            for i, j in keys:
                if c[i] == c[j]:
                    assert states[i] == states[j]
        print("".join(map(str, c)), "prefix", (t, z),
              "mass", cuts[c])
    return certificates


if __name__ == "__main__":
    reroute()
    # The middle arm can never be alone. The first bit forces a merger.
    assert (0, 1, 0) not in walk([(0, 0), (1, 1), (2, 4)], 10)
    walk([(0, i) for i in range(5)], 14)
    walk([(0, i) for i in (0, 1, 2, 31)], 14)
