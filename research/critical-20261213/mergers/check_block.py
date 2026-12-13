"""Exhaustive small-cylinder checks for BLOCK. Integer arithmetic only."""

from collections import defaultdict
from fractions import Fraction


def direct(x, h, c, t):
    z = 3**h * x + c
    k = h
    for _ in range(t):
        b = z % 2
        k += b
        z = (3**b * z + b) // 2
    return z, k


def check_tree(H, t):
    # Store 2^j d in place of d. Retain one witness per affine formula.
    tree = {0: {(h, c): (h, c) for h in range(H + 1)
                for c in range(-(2**H), 2**H + 1)}}
    for j in range(t):
        new = {}
        mod = 2**j
        for x, labels in tree.items():
            seen = defaultdict(set)
            last = None
            for (k, a), (h, c) in sorted(labels.items()):
                z, rem = divmod(3**k * x + a, mod)
                assert rem == 0 and (z, k) == direct(x, h, c, j)
                assert (z + 3**k, k) == direct(x + mod, h, c, j)
                if last is not None:
                    l, q, w = last
                    s = k - l
                    assert z - 3**s * w == Fraction(a - 3**s * q, mod)
                last = k, a, z
                seen[k].add(a % mod)
            assert all(len(pool) == 1 for pool in seen.values())

            for r in (x, x + mod):
                child = {}
                for (k, a), witness in labels.items():
                    b = ((3**k * r + a) // mod) % 2
                    key = k + b, 3**b * a + mod * b
                    child[key] = witness
                assert len(child) <= len(labels)
                new[r] = child
        tree = new
    return tree


def check_lower(a, t):
    # Probability of no hit by a fair walk, scaled by 2^t.
    walk = {a: 2**a}
    for _ in range(t - a):
        new = defaultdict(int)
        for x, n in walk.items():
            if x > 1:
                new[x - 1] += n
            new[x + 1] += n
        walk = new
    failures = 0
    for x in range(2**t):
        block = {direct(x, 0, j, t) for j in range(2**a)}
        failures += len(block) > 1
        assert {direct(x, 0, j, a)[1] for j in range(2**a)} == set(range(a + 1))
    assert failures >= sum(walk.values())


if __name__ == "__main__":
    assert __debug__
    for h in (1, 2, 3):
        leaves = check_tree(h, 10)
        print("H", h, "total labels across 1024 classes", sum(map(len, leaves.values())))
    for a in range(1, 6):
        for t in range(a, 12):
            check_lower(a, t)
    print("Finite affine updates, adjacency and reflection checks passed.")
