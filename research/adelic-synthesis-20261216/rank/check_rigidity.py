"""Finite checks for RIGIDITY §§2–4, using only exact arithmetic.

Run with python3 check_rigidity.py. These tests check algebraic identities
and small witnesses. They do not certify the asymptotic arguments.
"""
from itertools import combinations, product
from math import gcd


def require(ok, what):
    if not ok:
        raise AssertionError(what)


def dot(u, v):
    return sum(a * b for a, b in zip(u, v, strict=True))


def advance(v, c):
    return v[1:] + (dot(c, v),)


def rewind(v, c):
    # All test companions have first coefficient +1 or -1.
    require(abs(c[0]) == 1, "companion determinant")
    return ((v[-1] - dot(c[1:], v[:-1])) * c[0],) + v[:-1]


def power(v, c, t):
    step = advance if t >= 0 else rewind
    for _ in range(abs(t)):
        v = step(v, c)
    return v


def scalar_tests():
    values = changes = masks = 0
    for c in ((1,), (-1, 1), (1, -1, 2), (-1, 1, 0, 1)):
        d = len(c)
        # Preserve many true equalities, and introduce both signs of errors.
        x = list(range(1, d + 1))
        for t in range(88):
            x.append(dot(c, x[-d:]) + {11: 5, 29: -6, 65: 3}.get(t, 0))
        states = [tuple(x[t:t+d]) for t in range(len(x) - d + 1)]
        normalized = [power(v, c, -t) for t, v in enumerate(states)]
        for t, v in enumerate(states):
            require(power(normalized[t], c, t) == v, "companion inversion")
        dates = range(10, 58)
        steps = 0
        for h in range(10):
            diffs = [tuple(a - b for a, b in zip(states[t+h],
                                                 power(states[t], c, h)))
                     for t in dates]
            # (1,z,...,z^(d-1)) avoids all nonzero difference kernels
            # after at most (d-1)*len(dates) bad integer choices of z.
            for z in range((d-1)*len(dates) + 1):
                probe = tuple(z**j for j in range(d))
                if all(not any(v) or dot(probe, v) for v in diffs):
                    break
            else:
                raise AssertionError("no separating scalar functional")
            weights = [0] * (d + h)
            for j in range(d):
                basis = tuple(int(i == j) for i in range(d))
                weights[j] -= dot(probe, power(basis, c, h))
                weights[j+h] += probe[j]
            shifts = [i for i, a in enumerate(weights) if a]
            require(len(shifts) <= 2*d, "number of original reads")
            u = 0
            for t, v in zip(dates, diffs):
                f = dot(weights, x[t:t+len(weights)])
                changed = normalized[t+h] != normalized[t]
                require(f == dot(probe, v), "third-leg filter")
                require(bool(f) == changed, "support of scalarization")
                u += changed
                values += 1
            switches = sum(normalized[t+h] != normalized[t+h-1]
                           for t in dates) if h else 0
            require(abs(u - steps) <= switches, "successive U increments")
            changes += u
            steps = u
            # A single contraction on k represents f(i+j+k). Injectivity
            # for each offset controls the number of contaminated cells.
            bad = {(2, 3, 5), (0, 0, 0), (1, 1, 6), (3, 4, 11)}
            dirty = set()
            for i, j, k in product(range(6), repeat=3):
                f = sum(weights[b] * x[i+j+k+b] for b in shifts)
                original = dot(probe, states[i+j+k+h])
                original -= dot(probe, power(states[i+j+k], c, h))
                require(f == original, "scalarization on lag cube")
                if any((i, j, k+b) in bad for b in shifts):
                    dirty.add((i, j, k))
                masks += 1
            require(len(dirty) <= 2*d*len(bad), "erasure pullback bound")
    require(0 < changes < values, "nontrivial scalar supports")
    return values, changes, masks


def echelon_spaces(n, reverse=False):
    """All subspaces of F2^n once, with their reduced pivot vectors."""
    order = list(range(n))
    if reverse:
        order.reverse()
    for dim in range(n + 1):
        for piv in combinations(order, dim):
            free = [(p, j) for p in piv for j in order
                    if j not in piv and order.index(j) > order.index(p)]
            for bits in product((0, 1), repeat=len(free)):
                vectors = {p: {p} for p in piv}
                for bit, (p, j) in zip(bits, free):
                    if bit:
                        vectors[p].add(j)
                yield vectors


def triangular_tests():
    triples = pivots = progressions = 0
    for n, count in enumerate((0, 2, 5, 16, 67)):
        if n == 0:
            continue
        left = list(echelon_spaces(n))
        right = list(echelon_spaces(n, True))
        require(len(left) == len(right) == count, "binary Grassmann count")
        for u, v, w in product(left, left, right):
            if 3*n - len(u) - len(v) - len(w) >= n:
                continue
            common = set(u).intersection(v, w)
            require(common, "missing common pivot")
            for z in common:
                # Include every possible nonzero support site, especially
                # the off-diagonal a+b=2e entries.
                sites = [(a, b, e) for a, b, e in product(u[z], v[z], w[z])
                         if a+b <= 2*e]
                require(sites == [(z, z, z)], "pivot contraction")
                pivots += 1
            triples += 1
        # Both signs of the sparse test, including a nonzero population
        # below the diagonal and all sites on the equality plane.
        for sign, q in product((-1, 1), range(1, 8)):
            for a, b, e in product(range(n), repeat=3):
                i, j, k = 40+sign*q*a, 50+sign*q*b, 60-2*sign*q*e
                s = i+j+k
                require(s == 150 + sign*q*(a+b-2*e), "progression sum")
                value = int(sign*(s-150) <= 0)
                require(value == int(a+b <= 2*e), "triangular direction")
                progressions += 1
    return triples, pivots, progressions


def rational_rank(rows):
    """Integer row elimination, with primitive rows to limit size."""
    pivots = {}
    for row in rows:
        a = list(row)
        for i in sorted(pivots):
            if a[i]:
                p = pivots[i]
                a = [p[i]*u - a[i]*v for u, v in zip(a, p, strict=True)]
                g = gcd(*a)
                if g:
                    a = [u//g for u in a]
        if any(a):
            pivots[next(i for i, u in enumerate(a) if u)] = a
    return len(pivots)


def shift_tests():
    checked = 0
    primes = (2, 3, 5, 7, 11)
    for d in range(1, 6):
        bound = (d+1)*(d+2)//2
        size = bound + 2
        terms = 2*size + 1
        spectra = [
            [sum(p**t for p in primes[:d]) for t in range(terms)],
            [sum((t+1)**j * (-2)**t for j in range(d)) for t in range(terms)],
            [(1, 2)[t % 2] if d >= 2 else 1 for t in range(terms)],
        ]
        for case, y in enumerate(spectra):
            z = [(2*b-a)*(2*b-3*a-1) for a, b in zip(y, y[1:])]
            ry = rational_rank(y[t:t+size] for t in range(size))
            rz = rational_rank(z[t:t+size] for t in range(size))
            require(ry <= d and rz <= (ry+1)*(ry+2)//2,
                    "symmetric-square shift bound")
            if case == 0:
                # All individual and pair product frequencies are distinct.
                require(rz == bound-1, "many simultaneous frequencies")
            if case == 2 and d >= 2:
                require(rz == 0, "actual shortcut two-cycle")
            checked += 1
    return checked


if __name__ == "__main__":
    print("scalar dates, changes, cube cells:", scalar_tests())
    print("echelon triples, pivots, progression cells:", triangular_tests())
    print("rational shift tests:", shift_tests())
