"""Finite checks for LIFT.md. No external libraries.

Check integer trajectories, paired carries and rank counts after quotienting
by explicit short row relations. Small gaps and boxes exercise the identities
only, with no simulation of the quantitative Subspace Theorem.
"""

from collections import Counter
from fractions import Fraction
from itertools import product


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def level(delta, lengths, width, gap):
    """Small-box construction with a gap chosen from the actual distances."""
    masses = Counter(sum(x * y for x, y in zip(delta, e))
                     for e in product(range(width), repeat=len(delta)))
    distances = sorted({u - v for u in masses for v in masses if u > v})
    ell = 1
    for d in distances:
        if d > ell * gap:
            break
        if d > ell:
            ell *= gap
    assert not any(ell < d <= ell * gap for d in distances)
    counts = Counter()
    start = min(masses)
    for u, mult in sorted(masses.items()):
        if u - start > ell:
            start = u
        counts[start] += mult
    offset = min(counts)
    for r in range(1, max(counts.values()) + 1):
        U = sorted(u - offset for u, mult in counts.items() if mult >= r)
        pairs = [[(u, v) for u in U for v in U if abs(u + d - v) <= 2*ell]
                 for d in delta]
        if (width * sum(L * len(P) for L, P in zip(lengths, pairs))
                >= (width - 1) * len(U) * sum(lengths)):
            for P in pairs:
                assert len({u for u, v in P}) == len(P) == len({v for u, v in P})
            assert all(v-u > ell * gap for u, v in zip(U, U[1:]))
            return U, pairs, ell
    raise AssertionError("Weighted level missing")


def realize(word):
    """Invert the odd equations modulo one more binary bit than the clock."""
    clock = C = 0
    for a in word:
        C = 3 * C + 2**clock
        clock += a
    modulus = 2**(clock + 1)
    x = ((2**clock - C) * pow(3, -len(word), modulus)) % modulus + modulus
    states = [x]
    for a in word:
        x, rem = divmod(3*x + 1, 2**a)
        assert not rem and x % 2 == 1
        states.append(x)
    return states


def subtract(x, y, a=1):
    z = x.copy()
    for i, v in y.items():
        z[i] = z.get(i, 0) - a*v
        if not z[i]:
            del z[i]
    return z


def greedy(basis, row):
    while row:
        i = min(row)
        if i not in basis:
            basis[i] = {j: Fraction(v, row[i]) for j, v in row.items()}
            return True
        row = subtract(row, basis[i], row[i])
    return False


def trial(blocks, width):
    X = realize(sum([a for a, b in blocks], []))
    Y = realize(sum([b for a, b in blocks], []))
    assert all(x != y for x, y in zip(X, Y))
    A, B, t = [0], [0], [0]
    for a, b in blocks:
        assert a[:-1] == b[:-1]
        A.append(A[-1] + sum(a))
        B.append(B[-1] + sum(b))
        t.append(t[-1] + len(a))
    s, n = len(blocks), t[-1]
    U, pairs, ell = level([a-b for a, b in zip(A[:-1], B[:-1])],
                          [len(a) for a, b in blocks], width, 6)
    W = {}
    for i in range(1, s+1):
        for j, (clock, states) in enumerate(((A, X), (B, Y))):
            for u in U:
                W[i, j, u] = 2**(u+clock[i]) * 3**(n-t[i]) * states[t[i]]

    def evaluate(row):
        return sum(W[u] * a for u, a in row.items())

    def rows(i):
        return [{(i, j, u): 1} for j in (0, 1) for u in U]

    constraints, differences = {}, [[] for _ in range(s + 1)]
    for i in range(1, s+1):
        for u, v in pairs[i-1]:
            a, b = u + A[i-1], v + B[i-1]
            c = max(a, b)
            assert abs(a-b) <= 2*ell
            rhs = 2**c * 3**(n-t[i-1]) * (X[t[i-1]] - Y[t[i-1]])

            def paired(j):
                return {(j, 0, u): 2**(c-a), (j, 1, v): -2**(c-b)}

            row = paired(i)
            assert evaluate(row) == rhs
            differences[i].append(row)
            if i > 1:
                relation = subtract(row, paired(i-1))
                assert not evaluate(relation)
                greedy(constraints, relation)

    for projected in ({}, constraints):
        low = projected.copy()
        q = [0] * (s + 1)
        for row in rows(s):
            greedy(low, row)
        for i in range(s, 1, -1):
            for row, prev in zip(rows(i), rows(i-1)):
                q[i] += greedy(low, subtract(row, prev))
        assert len(low) == len(W)
        high = projected.copy()
        saved = 0
        for i in range(1, s+1):
            for row in (rows(i-1) if i > 1 else []) + differences[i]:
                assert evaluate(row) % 3**(n-t[i-1]) == 0
                if greedy(high, row):
                    saved += n-t[i-1]
            assert len(high) - len(projected) >= sum(q[:i+1]) + len(differences[i])
        required = sum(q[i]*(n-t[i-1]) + len(pairs[i-1])*(t[i]-t[i-1])
                       for i in range(1, s+1))
        assert saved >= required
    return len(W), len(constraints)


if __name__ == "__main__":
    controls = [
        ([([1, 2, 8], [1, 2, 1]), ([4, 2], [4, 3])], 64),
        ([([1, 2, 2], [1, 2, 1]), ([4, 2], [4, 3])], 64),
        ([([3, 8], [3, 1]), ([2, 2, 1], [2, 2, 8]), ([3], [2])], 8),
        ([([1, 11], [1, 1]), ([2, 2], [2, 1]), ([3, 1], [3, 12])], 4),
        ([([1, 9], [1, 1]), ([1, 66], [1, 2]), ([2, 1], [2, 73])], 4),
    ]
    report = [trial(*c) for c in controls]
    assert all(rows > relations > 0 for rows, relations in report)
    print("Columns and quotient constraints", report)
