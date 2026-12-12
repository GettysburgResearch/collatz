"""Exhaust the finite part of every joint row in CLOCK and ROWS.

The (s,t) entry is stored after multiplication by 2^(s+t), so all
convolutions and every equality below are exact integer computations.
There is no tail error for entries up to MAX_S because all clock
increments are positive. This tests the finite identities only.
"""
from collections import Counter, defaultdict
from math import comb

MAX_S = 18
N = 10


def words(depth, bound):
    if depth == 0:
        yield ()
        return
    for first in range(1, bound-depth+2):
        for tail in words(depth-1, bound-first):
            yield (first,) + tail


def residue(w):
    z = 0
    m = 3**len(w)
    for e in reversed(w):
        z = (1 + 3*z) * pow(2, -e, m) % m
    return z


def direct(n):
    full, split = Counter(), Counter()
    cells = defaultdict(Counter)
    for w in words(n, MAX_S):
        cells[residue(w)][sum(w), w[0]] += 1
    assert sum(cell.total() for cell in cells.values()) == comb(MAX_S, n)
    for cell in cells.values():
        for (s, e), v in cell.items():
            for (t, f), u in cell.items():
                mass = 3**n * v * u
                full[s, t] += mass
                if e != f:
                    split[s, t] += mass
    for s in range(n, MAX_S+1):
        assert full[s, s] == 3**n * sum(
            sum(v for (j, _), v in cell.items() if j == s)**2
            for cell in cells.values())
    return full, split


def conv(a, b):
    out = Counter()
    for (i, j), x in a.items():
        for (s, t), y in b.items():
            if i+s <= MAX_S and j+t <= MAX_S:
                out[i+s, j+t] += x * y
    return out


def main():
    unit = Counter({(0, 0): 1})
    common = Counter({(e, e): 3 for e in range(1, MAX_S+1)})
    dual = Counter({(e, f): 1 for e in range(1, MAX_S+1)
                              for f in range(1, MAX_S+1)})
    full, split = [unit], [Counter()]
    diag, kernels, errors = [unit], [unit], [Counter()]
    negative = False
    for n in range(1, N+1):
        a, g = direct(n)
        assert a == conv(full[-1], common) + g
        err = g.copy()
        err.subtract(conv(split[-1], dual))
        negative |= any(x < 0 for x in err.values())
        errors.append(err)
        diag.append(conv(diag[-1], common))
        kernels.append(diag[-1] + conv(kernels[-1], dual))
        replay = diag[-1].copy()
        for j in range(1, n+1):
            # Counter.__add__ would silently discard negative entries.
            replay.update(conv(errors[j], kernels[n-j]))
        assert replay == a
        full.append(a)
        split.append(g)
    assert negative
    print("PASS", sum(comb(MAX_S, i) for i in range(1, N+1)),
          "words, depth through", N, "and both totals through", MAX_S)


if __name__ == "__main__":
    main()

