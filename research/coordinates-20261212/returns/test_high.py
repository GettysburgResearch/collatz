"""Finite controls for the rank cuts and the transport in HIGH.md.

Rational words test only the rank argument. They do not satisfy the
unit-correction integrality hypothesis of HIGH. No file output.
"""

from itertools import product
from math import gcd, prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def f(y):
    z = 3 * y + 1
    return z // (z & -z)


def witness(s, y):
    # Drop the cycle requirement, but retain the exact affine condition.
    d = 8
    while d * s < y:
        x, v = divmod(y, d)
        if x % 2 == 1 and 3 * v + 1 < d:
            return True
        d *= 2
    return False


def transport():
    counts = [0, 0, 0]
    for s in range(1, 400, 2):
        targets = [set(), set(), set()]
        for y in range(8 * s + 1, 40 * s, 2):
            if not witness(s, y):
                continue
            j = int(y >= 16 * s) + int(y > 18 * s)
            z = [f(f(y)), f(y), y][j]
            assert z >= 9 * s + 2
            counts[j] += 1
            targets[j].add(z)
        for j in range(3):
            for k in range(j):
                assert targets[j].isdisjoint(targets[k])
    print("Tested inputs by transport region", *counts)


def rational_ranks():
    words = rows = cuts = 0
    for p in range(2, 9):
        for w in product(range(1, 5), repeat=p):
            A = sum(w)
            g = gcd(A, p)
            D = 2**A - 3**p
            if g < 2 or D <= 0 or any(w >= w[k:] + w[:k] for k in range(1, p)):
                continue
            P, B = p // g, A // g
            E = [0]
            for a in w:
                E.append(E[-1] + a)
            # The actual rational states are n_i/D.
            n = [sum(3 ** (p - i - 1) * 2**E[i] for i in range(p))]
            for a in w:
                value, rem = divmod(3 * n[-1] + D, 2**a)
                assert not rem and value % 2
                n.append(value)
            assert n.pop() == n[0] and len(set(n)) == p
            X = max(n)
            words += 1
            rows += P
            ids, outputs = [], []
            for r in range(P):
                ii = [r + k * P for k in range(g)]
                Z = {i: 2 ** (A + E[i] - (i // P) * B) for i in ii}
                ii.sort(key=lambda i: Z[i] * n[i])
                ids.append(ii)
                outputs.append([(3 * n[i] + D) * Z[i] for i in ii])
            for j in range(1, g):
                used = [i for ii in ids for i in ii[:j]]
                assert X * prod(3 * n[i] + D for i in used) >= (
                    (X + 1) * 2 ** (j * B) * prod(n[i] for i in used)
                )
                assert any(max(oo[:j]) > min(oo[j:]) for oo in outputs)
                cuts += 1
    print("Rational primitive words, rows, cuts", words, rows, cuts)


if __name__ == "__main__":
    transport()
    rational_ranks()
