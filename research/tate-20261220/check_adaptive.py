"""Small deterministic examples of ADAPTIVE sections 2 and 4."""
from collections import Counter
from itertools import product


def sums(xs, p):
    return tuple(sum(c) % p for c in zip(*xs))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y)) % 3


def linear():
    # Each row of a 3-cell table indexed by first trits reads the form
    # (1,b,c), where b and c are the first and second labels of the row.
    V = list(product(range(3), repeat=3))
    rows = {(a, b, (-a-b) % 3): (1, a, b) for a, b in product(range(3), repeat=2)}
    transcripts = {x: (x[0], {r: dot(x, f) for r, f in rows.items() if x[0] in r})
                   for x in V}
    assert max(len(t[1]) for t in transcripts.values()) <= 3*3
    # Verify affine posterior fibers by the affine ternary operation.
    for t in transcripts.values():
        fib = {x for x in V if transcripts[x] == t}
        for a, b in product(fib, repeat=2):
            c = tuple((-u-v) % 3 for u, v in zip(a, b))
            assert c in fib
    rejected = Counter()
    for xs in product(V, repeat=3):
        z = sums(xs, 3)
        r = tuple(transcripts[x][0] for x in xs)
        reject = sum(r) % 3 != 0 or sum(transcripts[x][1][r] for x in xs) % 3 != 0
        rejected[z] += reject
    for z in V:
        rate_times_three = 3 if z[0] else 2 if any(z) else 0
        assert rejected[z]*3 == rate_times_three*len(V)**2
    print("three cells, 19683 decompositions, minimum nonzero rejection 2/3")


def colors():
    # Balanced two-color comparison is optional. Test a non-injective table.
    m = 9
    colors = (0, 1, 1, 2, 0, 0, 2, 1, 2)
    messages = [(colors[x], colors[-x % m]) for x in range(m)]
    rates = []
    for z in range(m):
        accepted = sum(messages[x][0] == messages[(z-x) % m][1] for x in range(m))
        assert accepted == sum(colors[x] == colors[(x-z) % m] for x in range(m))
        rates.append(accepted)
    assert rates[0] == m and max(rates[1:]) < m
    print("two-cell acceptance counts over 9:", *rates)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    linear()
    colors()
